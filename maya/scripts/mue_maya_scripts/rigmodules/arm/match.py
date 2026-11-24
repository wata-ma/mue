import math

from maya import cmds
import maya.api.OpenMaya as om

from ...dependencies import cymel as cm

from ...constants import PrimaryAxis, SecondaryAxis
from ...rigutils import joint_chain


# =============================================================================
# IK / FK Switch
# =============================================================================
def fk_to_ik(ctrl_fk):
    module_target = cm.O(ctrl_fk.plug("moduleTarget").get())

    targets = _get_nodes(module_target, "target")[:3]
    fk_ctrls = _get_nodes(module_target, "fkControl")
    ik_ctrls = _get_nodes(module_target, "ikControl")

    target_root, target_mid, target_end = targets

    auto_deform = target_root.autoDeformEnabled
    enabled = auto_deform.get()

    auto_deform.set(False)

    ctrl_ik_root, ctrl_ik_mid, ctrl_ik_end = ik_ctrls

    ctrl_ik_pv = cm.O(module_target.pvControl.get())
    ctrl_ik_eff = cm.O(module_target.effControl.get())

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
        ctrl_ik_end,
        target_end,
        end_fk_world,
    )

    # Match scale
    _match_scale(
        fk_ctrls,
        ik_ctrls,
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

    targets = _get_nodes(module_target, "target")[:3]
    fk_ctrls = _get_nodes(module_target, "fkControl")
    ik_ctrls = _get_nodes(module_target, "ikControl")

    target_root, target_mid, target_end = targets
    ctrl_fk_root, ctrl_fk_mid, ctrl_fk_end = fk_ctrls

    ctrl_ik_root = ik_ctrls[0]

    if ctrl_fk_root.plug("fk").get():
        raise ValueError("ik_to_fk() requires IK mode.")

    # Store IK pose
    root_world = cm.Matrix(target_root.worldMatrix.get())
    end_world = cm.Matrix(target_end.worldMatrix.get())

    root_scale, mid_scale, end_scale = [
        cm.Vector(target.s.get())
        for target in targets
    ]

    mid_rotate = cm.Vector(target_mid.r.get())
    mid_rotate_order = target_mid.ro.get()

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

    # End
    ctrl_fk_end.setQ(
        end_world.asQ(),
        ws=True,
    )

    ctrl_fk_end.s.set(end_scale)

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


def _match_scale(
    fk_ctrls,
    ik_ctrls,
    fk_scales,
):
    """Match scale channels other than limb stretch."""

    ctrl_ik_end = ik_ctrls[2]

    # Root / Mid scale YZ
    for ctrl_fk, ctrl_ik in zip(
        fk_ctrls[:2],
        ik_ctrls[:2],
    ):
        ctrl_ik.sy.set(ctrl_fk.sy.get())
        ctrl_ik.sz.set(ctrl_fk.sz.get())

    # End scale
    ctrl_ik_end.s.set(fk_scales[2])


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
    ctrl_ik_end = ik_ctrls[2]

    for _ in range(max_iterations):
        _match_stretch(
            targets,
            ik_ctrls,
            fk_scales,
        )

        _match_end_transform(
            ctrl_ik_eff,
            ctrl_ik_end,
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

    rotation_offset = (
        target_ik_q
        * ctrl_ik_q.inverse()
    )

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


# =============================================================================
# Utilities
# =============================================================================
def _get_nodes(module_target, attr_name):
    node_names = module_target.plug(attr_name).get().split(",")

    return [
        cm.O(node_name)
        for node_name in node_names
    ]
