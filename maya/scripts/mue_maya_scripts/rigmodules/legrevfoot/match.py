import math

from maya import cmds
import maya.api.OpenMaya as om

from ...dependencies import cymel as cm

from ... import utils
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

    auto_deform = target_root.autoDeformEnabled
    enabled = auto_deform.get()

    auto_deform.set(False)

    ctrl_ik_root, ctrl_ik_mid, ctrl_ik_foot = ik_ctrls

    ctrl_ik_pv = cm.O(module_target.pvControl.get())
    ctrl_ik_eff = cm.O(module_target.effControl.get())
    ctrl_ik_ball = cm.O(module_target.ballControl.get())

    if not ctrl_ik_root.plug("fk").get():
        raise ValueError("fk_to_ik() requires FK mode.")

    # Store FK pose
    end_fk_world = cm.Matrix(target_end.worldMatrix.get())
    fk_scales = [
        cm.Vector(target.s.get())
        for target in targets
    ]

    root_pos = fk_ctrls[0].getT(ws=True)

    primary_axis = PrimaryAxis(
        int(module_target.primaryAxis.get())
    )
    secondary_axis = SecondaryAxis(
        int(module_target.secondaryAxis.get())
    )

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

    # Match stretch and end transform
    _match_stretch_and_end_transform(
        targets,
        ik_ctrls,
        ctrl_ik_eff,
        fk_scales,
        end_fk_world,
    )
    auto_deform.set(enabled)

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

    # Store IK pose
    root_world = cm.Matrix(target_root.worldMatrix.get())
    end_world = cm.Matrix(target_end.worldMatrix.get())

    root_scale, mid_scale, end_scale, ball_scale = [
        cm.Vector(target.s.get())
        for target in targets
    ]

    mid_rotate = cm.Vector(target_mid.r.get())
    mid_rotate_order = target_mid.ro.get()

    ctrl_sdk_ball = cm.O(module_target.ballSdkControl.get())

    sdk_node = cm.O(
        sdk.get_sdk_nodes(
            ctrl_sdk_ball,
            driven_attr_r=True,
        )[0]
    )

    sdk_rotation = sdk_node.outRotate.get()

    # Root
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

    # Switch to FK
    ctrl_fk_root.plug("fk").set(True)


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

    ctrl_sdk_ball = cm.O(module_target.ballSdkControl.get())
    ctrl_sdk_driver = cm.O(module_target.sdkDriverControl.get())

    ctrl_sdk_driver.plug("toeRoll").set(0.0)
    ctrl_sdk_driver.plug("heelRoll").set(0.0)

    sdk_node = cm.O(
        sdk.get_sdk_nodes(
            ctrl_sdk_ball,
            driven_attr_r=True,
        )[0]
    )

    ball_rotate_axis = XYZ(
        int(module_target.ballRotateAxis.get())
    )

    _extend_key_range(
        sdk_node,
        ctrl_fk_ball,
        ball_rotate_axis,
    )

    ball_roll = sdk.calc_input_t_from_out_rot(
        sdk_node,
        ctrl_fk_ball,
    )

    ctrl_sdk_driver.plug("ballRoll").set(ball_roll)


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
    end_fk_world,
    max_iterations=20,
):
    """
    Match stretch and end transform iteratively.

    The auto stretch multiplier depends on the effector
    position, while the end transform depends on the
    resulting limb lengths.
    """
    target_end = targets[2]
    ctrl_ik_foot = ik_ctrls[2]

    for _ in range(max_iterations):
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
            end_fk_world,
        ):
            return True
    return False


def _match_stretch(
    targets,
    ik_ctrls,
    fk_scales,
):
    """Correct manual stretch using the current IK scale."""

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
# 収束
# =============================================================================
def _is_match_converged(
    targets,
    fk_scales,
    end_fk_world,
    scale_tolerance=1e-6,
    position_tolerance=1e-5,
    rotation_tolerance=1e-6,
):
    """Check whether stretch and end transform have converged."""

    # Stretch
    for target, fk_scale in zip(
        targets[:2],
        fk_scales[:2],
    ):
        scale_error = abs(
            target.sx.get() - fk_scale.x
        )

        if scale_error >= scale_tolerance:
            return False

    end_world = targets[2].worldMatrix.get()

    # Position
    position_error = (
        end_world.asT() - end_fk_world.asT()
    ).length()

    if position_error >= position_tolerance:
        return False

    # Rotation
    rotation_error = _get_rotation_error(
        end_world.asQ(),
        end_fk_world.asQ(),
    )

    return rotation_error < rotation_tolerance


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
def _extend_key_range(
    sdk_node,
    ball_fk_ctrl,
    axis: XYZ,
):
    # cmds.getAttr returns rotation values in degrees.
    ball_fk_rotation = list(
        cmds.getAttr(ball_fk_ctrl.r)[0]
    )

    indices = cmds.getAttr(
        sdk_node.name() + ".keys",
        multiIndices=True,
    ) or []

    key_t_values = []
    sdk_key_rotations = []

    for index in indices:
        key_t = cmds.getAttr(
            f"{sdk_node}.keys[{index}].keyT"
        )

        key_rotation = list(
            cmds.getAttr(
                f"{sdk_node}.keys[{index}].keyRotate"
            )[0]
        )

        key_t_values.append(key_t)
        sdk_key_rotations.append(key_rotation)

    # SDK rotation and FK ball rotation have opposite signs.
    fk_key_rotations = [
        [-value for value in rotation]
        for rotation in sdk_key_rotations
    ]

    replaced_fk_rotations = utils.replace_out_of_range_value(
        ball_fk_rotation,
        fk_key_rotations,
        axis.value,
    )

    for index, key_t, fk_rotation in zip(
        indices,
        key_t_values,
        replaced_fk_rotations,
    ):
        sdk_rotation = [
            -value for value in fk_rotation
        ]

        sdk.set_key_value(
            sdk_node,
            index,
            key_t,
            sdk_rotation,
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
