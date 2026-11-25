import math

from maya import cmds
import maya.api.OpenMaya as om

from ...dependencies import cymel as cm

from ... import control, utils
from ...constants import XYZ, PrimaryAxis, SecondaryAxis
from ...rigutils import joint_chain
from ...rigutils.sdk import main as sdk


# =============================================================================
# IK / FK Switch
# =============================================================================
def fk_to_ik(ctrl_fk):
    module_target = cm.O(ctrl_fk.plug("moduleTarget").get())

    targets = _get_nodes(module_target, "target")
    fk_ctrls = _get_nodes(module_target, "fkControl")
    ik_ctrls = _get_nodes(module_target, "ikControl")

    target_root, target_mid, target_end, _ = targets
    ctrl_ik_root, ctrl_ik_mid, ctrl_ik_foot = ik_ctrls

    ctrl_ik_pv = cm.O(module_target.pvControl.get())
    ctrl_ik_eff = cm.O(module_target.effControl.get())
    ctrl_ik_ball = cm.O(module_target.ballControl.get())

    if not ctrl_ik_root.plug("fk").get():
        raise ValueError("fk_to_ik() requires FK mode.")

    # Store the final FK pose with auto_deform in its current state.
    # Do not disable auto_deform: its offset depends on the base IK/FK rotation.
    fk_worlds = [
        cm.Matrix(target.worldMatrix.get())
        for target in targets
    ]
    fk_scales = [
        cm.Vector(target.s.get())
        for target in targets
    ]
    end_fk_world = fk_worlds[2]

    # Initial guess: the uncorrected FK root control position.
    root_pos = fk_ctrls[0].getT(ws=True)

    primary_axis = PrimaryAxis(
        int(module_target.primaryAxis.get())
    )
    secondary_axis = SecondaryAxis(
        int(module_target.secondaryAxis.get())
    )

    # Determine the bend plane from the final FK pose.
    pv_pos = joint_chain.calculate_pole_vector_position(
        target_root,
        target_mid,
        target_end,
        primary_axis,
        secondary_axis,
    )

    # Match ball roll
    _match_ball_roll(
        module_target,
        fk_ctrls[-1],
    )

    # Prepare IK controls and switch to IK
    _prepare_ik(
        ctrl_ik_root,
        ctrl_ik_mid,
        ctrl_ik_eff,
        ctrl_ik_pv,
        root_pos,
        pv_pos,
        end_fk_world.asT(),
    )

    # Initial end transform
    _match_end_transform(
        ctrl_ik_eff,
        ctrl_ik_foot,
        target_end,
        end_fk_world,
    )

    # Match scale
    _match_scale(
        fk_ctrls,
        ik_ctrls,
        ctrl_ik_ball,
        fk_scales,
    )

    # Solve the coupled root offset, stretch and end transform.
    converged = _match_stretch_and_end_transform(
        targets,
        ik_ctrls,
        ctrl_ik_eff,
        fk_scales,
        fk_worlds,
    )

    if not converged:
        _warn_match_error("FK to IK", targets, fk_worlds, fk_scales)


def ik_to_fk(ctrl_ik):
    module_target = cm.O(ctrl_ik.plug("moduleTarget").get())

    targets = _get_nodes(module_target, "target")
    fk_ctrls = _get_nodes(module_target, "fkControl")
    ik_ctrls = _get_nodes(module_target, "ikControl")

    target_root, target_mid, target_end, target_ball = targets
    ctrl_fk_root, ctrl_fk_mid, ctrl_fk_foot, ctrl_fk_ball = fk_ctrls

    ctrl_ik_root = ik_ctrls[0]

    if ctrl_fk_root.plug("fk").get():
        raise ValueError("ik_to_fk() requires IK mode.")

    # Store the final corrected IK pose, not the Base IK rotation.
    ik_worlds = [
        cm.Matrix(target.worldMatrix.get())
        for target in targets
    ]
    root_world = ik_worlds[0]
    end_world = ik_worlds[2]

    ik_scales = [
        cm.Vector(target.s.get())
        for target in targets
    ]
    root_scale, mid_scale, end_scale, ball_scale = ik_scales

    mid_rotate = cm.Vector(target_mid.r.get())
    mid_rotate_order = target_mid.ro.get()

    sdk_node = _get_ball_sdk_node(module_target)
    sdk_rotation = sdk_node.outRotate.get()

    # Root: initial guess from the uncorrected IK control.
    ctrl_fk_root.setT(
        ctrl_ik_root.getT(ws=True),
        ws=True,
    )
    ctrl_fk_root.setQ(
        root_world.asQ(),
        ws=True,
    )
    ctrl_fk_root.s.set(root_scale)

    # Mid
    _set_mid_rotation(
        ctrl_fk_mid,
        mid_rotate,
        mid_rotate_order,
    )

    ctrl_fk_mid.s.set([
        mid_scale.x / root_scale.x,
        mid_scale.y / root_scale.y,
        mid_scale.z / root_scale.z,
    ])

    # Foot
    ctrl_fk_foot.setQ(
        end_world.asQ(),
        ws=True,
    )
    ctrl_fk_foot.plug("uniformScale").set(end_scale.x)

    # Ball
    _set_ball_rotation(
        ctrl_fk_ball,
        sdk_rotation,
    )

    offset_x = _get_joint_orient_offset_x(
        ctrl_fk_ball.offset,
        target_ball,
    )

    remapped_scale = remap_scale(
        ball_scale,
        offset_x,
    )

    ctrl_fk_ball.s.set([
        remapped_scale[0] / end_scale.x,
        remapped_scale[1] / end_scale.y,
        remapped_scale[2] / end_scale.z,
    ])

    # Switch to FK with auto_deform unchanged.
    ctrl_fk_root.plug("fk").set(True)

    # The SDK now evaluates using the FK rotation. Correct the root position
    # against the saved final IK pose rather than reusing the IK base offset.
    # FK controls below the root are parented to the final target joints.
    # Match the foot world rotation again after the switch.
    for _ in range(5):
        _match_root_position(
            ctrl_fk_root,
            target_root,
            root_world,
        )
        ctrl_fk_foot.setQ(
            end_world.asQ(),
            ws=True,
        )
        if _is_match_converged(targets, ik_scales, ik_worlds):
            break
    else:
        _warn_match_error("IK to FK", targets, ik_worlds, ik_scales)


# =============================================================================
# FK to IK
# =============================================================================
def _prepare_ik(
    ctrl_root,
    ctrl_mid,
    ctrl_eff,
    ctrl_pv,
    root_pos,
    pv_pos,
    end_pos,
):
    """Initialize IK controls and switch to IK mode."""

    ctrl_pv.plug("lock").set(False)
    ctrl_eff.plug("stretch").set(True)

    ctrl_root.plug("stretchUp").set(1.0)
    ctrl_mid.plug("stretchLow").set(1.0)

    # Initialize effector position before switching.
    ctrl_eff.setT(end_pos, ws=True)

    ctrl_root.plug("fk").set(False)

    ctrl_root.setT(root_pos, ws=True)
    ctrl_pv.setT(pv_pos, ws=True)


def _match_ball_roll(module_target, ctrl_fk_ball):
    """Match the FK ball rotation using the reverse foot SDK."""

    ctrl_sdk_driver = cm.O(
        module_target.sdkDriverControl.get()
    )

    ctrl_sdk_driver.toeRoll.set(0.0)
    ctrl_sdk_driver.heelRoll.set(0.0)

    sdk_node = _get_ball_sdk_node(module_target)

    _extend_key_range(
        sdk_node,
        ctrl_fk_ball,
    )
    print("=== Ball Roll SDK ===")
    print("FK Rotation:", cmds.getAttr(ctrl_fk_ball.ry.name()))

    indices = cmds.getAttr(
        f"{sdk_node}.keys",
        multiIndices=True,
    ) or []

    for i in indices:
        key = f"{sdk_node}.keys[{i}]"

        print(
            "Index:", i,
            "Key T:", cmds.getAttr(f"{key}.keyT"),
            "Key R:", cmds.getAttr(f"{key}.keyRotate")[0],
        )
    ball_roll = sdk.calc_input_t_from_out_rot(
        sdk_node,
        ctrl_fk_ball,
    )

    ctrl_sdk_driver.ballRoll.set(ball_roll)


def _match_scale(
    fk_ctrls,
    ik_ctrls,
    ctrl_ik_ball,
    fk_scales,
):
    """Match scale channels other than limb stretch."""

    _, _, ctrl_ik_foot = ik_ctrls
    _, _, end_scale, ball_scale = fk_scales

    # Root / Mid scale YZ
    for ctrl_fk, ctrl_ik in zip(
        fk_ctrls[:2],
        ik_ctrls[:2],
    ):
        ctrl_ik.sy.set(ctrl_fk.sy.get())
        ctrl_ik.sz.set(ctrl_fk.sz.get())

    # Foot scale
    ctrl_ik_foot.plug("uniformScale").set(end_scale.x)

    # Ball scale
    ctrl_ik_ball.s.set([
        ball_scale.x / end_scale.x,
        ball_scale.y / end_scale.y,
        ball_scale.z / end_scale.z,
    ])


# =============================================================================
# Iterative Matching
# =============================================================================
def _match_stretch_and_end_transform(
    targets,
    ik_ctrls,
    ctrl_ik_eff,
    fk_scales,
    fk_worlds,
    max_iterations=50,
):
    """
    Match the corrected root, stretch and end transform iteratively.

    The SDK offset depends on the Base IK rotation. That rotation depends
    on the uncorrected root, effector, pole vector and base limb lengths.
    Adjust controls against the final target pose without feeding the final
    rotation back into the SDK graph.
    """
    target_root, _, target_end, _ = targets
    ctrl_ik_root, _, ctrl_ik_foot = ik_ctrls
    root_fk_world = fk_worlds[0]
    end_fk_world = fk_worlds[2]

    for _ in range(max_iterations):
        _match_root_position(
            ctrl_ik_root,
            target_root,
            root_fk_world,
        )

        _match_stretch(
            targets,
            ik_ctrls,
            fk_scales,
        )

        _match_end_transform(
            ctrl_ik_eff,
            ctrl_ik_foot,
            target_end,
            end_fk_world,
        )

        if _is_match_converged(
            targets,
            fk_scales,
            fk_worlds,
        ):
            return True

    return False


def _match_root_position(
    ctrl_root,
    target_root,
    desired_root_world,
    tolerance=1e-5,
):
    """Correct the control translation using the final root position error."""

    current_pos = target_root.worldMatrix.get().asT()
    desired_pos = desired_root_world.asT()
    delta = desired_pos - current_pos

    if delta.length() <= tolerance:
        return

    ctrl_root.setT(
        cm.Vector(ctrl_root.getT(ws=True)) + delta,
        ws=True,
    )


def _match_stretch(
    targets,
    ik_ctrls,
    fk_scales,
):
    """Correct manual stretch using the current corrected IK scale."""

    attr_names = ("stretchUp", "stretchLow")
    stretch_values = []

    for target, ctrl, fk_scale, attr_name in zip(
        targets[:2],
        ik_ctrls[:2],
        fk_scales[:2],
        attr_names,
    ):
        plug = ctrl.plug(attr_name)
        current_scale = target.sx.get()

        if abs(current_scale) < 1e-8:
            raise ValueError(
                f"{target.name()}.sx is zero."
            )

        value = (
            plug.get()
            * fk_scale.x
            / current_scale
        )

        stretch_values.append((plug, value))

    # Calculate both values before updating the rig.
    for plug, value in stretch_values:
        plug.set(value)


def _match_end_transform(
    ctrl_ik_eff,
    ctrl_ik_end,
    target_end,
    end_fk_world,
    max_iterations=5,
):
    """Match the end position and rotation."""

    for _ in range(max_iterations):
        _match_effector_position(
            ctrl_ik_eff,
            ctrl_ik_end,
            target_end,
            end_fk_world,
        )

        _match_end_rotation(
            ctrl_ik_end,
            target_end,
            end_fk_world,
        )

    # Rotation matching may affect the end position.
    _match_effector_position(
        ctrl_ik_eff,
        ctrl_ik_end,
        target_end,
        end_fk_world,
    )


def _match_effector_position(
    ctrl_ik_eff,
    ctrl_ik_end,
    target_end,
    end_fk_world,
):
    target_ik_world = target_end.worldMatrix.get()
    ctrl_ik_world_inv = ctrl_ik_end.worldInverseMatrix.get()

    offset = target_ik_world * ctrl_ik_world_inv
    eff_world = offset.inverse() * end_fk_world

    cmds.xform(
        ctrl_ik_eff.name(),
        worldSpace=True,
        translation=eff_world.asT(),
    )


def _match_end_rotation(
    ctrl_ik_end,
    target_end,
    end_fk_world,
):
    target_ik_q = target_end.worldMatrix.get().asQ()
    ctrl_ik_q = ctrl_ik_end.worldMatrix.get().asQ()

    rotation_offset = target_ik_q * ctrl_ik_q.inverse()

    desired_ctrl_q = (
        rotation_offset.inverse()
        * end_fk_world.asQ()
    )

    ctrl_ik_end.setQ(
        desired_ctrl_q,
        ws=True,
    )


# =============================================================================
# Convergence
# =============================================================================
def _is_match_converged(
    targets,
    desired_scales,
    desired_worlds,
    scale_tolerance=1e-6,
    position_tolerance=1e-5,
    rotation_tolerance=1e-6,
):
    """Check final root/mid/end positions, limb stretch and end rotation."""

    for target, desired_scale in zip(
        targets[:2],
        desired_scales[:2],
    ):
        scale_error = abs(target.sx.get() - desired_scale.x)

        if scale_error >= scale_tolerance:
            return False

    for target, desired_world in zip(
        targets[:3],
        desired_worlds[:3],
    ):
        current_world = target.worldMatrix.get()
        position_error = (
            current_world.asT() - desired_world.asT()
        ).length()

        if position_error >= position_tolerance:
            return False

    end_world = targets[2].worldMatrix.get()
    rotation_error = _get_rotation_error(
        end_world.asQ(),
        desired_worlds[2].asQ(),
    )

    return rotation_error < rotation_tolerance


def _warn_match_error(mode, targets, desired_worlds, desired_scales):
    """Report residual errors when the iterative match does not converge."""
    errors = []

    for label, target, desired_world, desired_scale in zip(
        ("root", "mid", "end", "ball"),
        targets,
        desired_worlds,
        desired_scales,
    ):
        current_world = target.worldMatrix.get()
        position_error = (
            current_world.asT() - desired_world.asT()
        ).length()
        rotation_error = _get_rotation_error(
            current_world.asQ(),
            desired_world.asQ(),
        )
        scale_error = abs(target.sx.get() - desired_scale.x)

        errors.append(
            f"{label}: position={position_error:.8g}, "
            f"rotation={rotation_error:.8g}, "
            f"scaleX={scale_error:.8g}"
        )

    cmds.warning(
        f"{mode} match did not converge: " + "; ".join(errors)
    )


def _get_rotation_error(q1, q2):
    """Return the sign-independent quaternion rotation error."""

    dot = abs(
        q1.x * q2.x
        + q1.y * q2.y
        + q1.z * q2.z
        + q1.w * q2.w
    )

    return 1.0 - min(dot, 1.0)


# =============================================================================
# IK to FK
# =============================================================================
def _set_mid_rotation(
    ctrl_fk_mid,
    target_rotation,
    rotate_order,
):
    unlocked_axes = [
        (i, axis)
        for i, axis in enumerate("xyz")
        if not ctrl_fk_mid.plug("r" + axis).isLocked()
    ]

    axis_index, axis = unlocked_axes[0]

    euler = om.MEulerRotation(
        target_rotation.x,
        target_rotation.y,
        target_rotation.z,
        rotate_order,
    )

    quat = euler.asQuaternion()

    quat_xyz = (
        quat.x,
        quat.y,
        quat.z,
    )

    angle = 2.0 * math.atan2(
        quat_xyz[axis_index],
        quat.w,
    )

    angle = (
        (angle + math.pi)
        % (2.0 * math.pi)
        - math.pi
    )

    ctrl_fk_mid.plug("r" + axis).set(angle)


def _set_ball_rotation(
    ctrl_fk_ball,
    sdk_rotation,
):
    for i, axis in enumerate("xyz"):
        plug = ctrl_fk_ball.plug("r" + axis)

        if plug.isLocked():
            continue

        plug.set(-sdk_rotation[i])


# =============================================================================
# SDK
# =============================================================================
def _get_ball_sdk_node(module_target):
    """Ball Rollに使用するSDKノードを取得する。"""

    ctrl = control.Control(module_target.ballSdkControl.get())

    sdk_nodes = sdk.get_sdk_nodes(
        ctrl.dst,
        driven_attr_r=True,
    ) or []

    if len(sdk_nodes) != 1:
        raise ValueError(
            f"Expected one Ball Roll SDK node: {ctrl.dst}"
        )

    return cm.O(sdk_nodes[0])


def _normalize_angle(angle):
    """Normalize an angle to [-180, 180)."""
    return (angle + 180.0) % 360.0 - 180.0


def _extend_key_range(sdk_node, ball_fk_ctrl):
    """Extend the SDK rotation range along the Y axis."""

    desired_ry = _normalize_angle(
        -cmds.getAttr(ball_fk_ctrl.ry.name())
    )

    indices = cmds.getAttr(
        f"{sdk_node}.keys",
        multiIndices=True,
    ) or []

    keys = []

    for index in indices:
        key = f"{sdk_node}.keys[{index}]"

        if not cmds.getAttr(f"{key}.keyExists"):
            continue

        rotation = list(
            cmds.getAttr(f"{key}.keyRotate")[0]
        )

        rotation[1] = _normalize_angle(rotation[1])

        keys.append({
            "index": index,
            "t": cmds.getAttr(f"{key}.keyT"),
            "rotation": rotation,
        })

    if len(keys) < 2:
        raise ValueError("Insufficient Ball Roll SDK keys.")

    min_key = min(
        keys,
        key=lambda key: key["rotation"][1],
    )

    max_key = max(
        keys,
        key=lambda key: key["rotation"][1],
    )

    if desired_ry < min_key["rotation"][1]:
        key = min_key
    elif desired_ry > max_key["rotation"][1]:
        key = max_key
    else:
        return

    key["rotation"][1] = desired_ry

    sdk.set_key_value(
        sdk_node,
        index=key["index"],
        key_t=key["t"],
        key_value=key["rotation"],
    )


# =============================================================================
# Utilities
# =============================================================================
def remap_scale(scale, offset_x):
    """Remap scale according to the X-axis orientation offset."""

    angle = round(offset_x / 90) % 4

    if angle % 2:
        return (scale[0], scale[2], scale[1])

    return tuple(scale)


def _get_joint_orient_offset_x(ctrl, target):
    """Get the relative joint orientation around the X-axis."""

    ctrl_mat = cm.E(ctrl.jointOrient.get()).asM()
    target_mat = cm.E(target.jointOrient.get()).asM()

    relative_mat = ctrl_mat * target_mat.inverse()

    return relative_mat.asD()[0]


def _get_nodes(module_target, attr_name):
    node_names = module_target.plug(attr_name).get().split(",")

    return [
        cm.O(node_name)
        for node_name in node_names
    ]
