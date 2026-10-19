import math

import maya.cmds as cmds
import maya.api.OpenMaya as om

from mue_maya_scripts.dependencies import cymel as cm

from ... rigutils import joint_chain
from ...constants import PrimaryAxis, SecondaryAxis


def fk_to_ik(ctrl_fk):
    module_target = cm.O(ctrl_fk.plug("moduleTarget").get())

    targets = _get_nodes(module_target, "target")
    target_root = targets[0]
    target_mid = targets[1]
    target_end = targets[2]

    fk_controls = _get_nodes(module_target, "fkControl")
    ik_controls = _get_nodes(module_target, "ikControl")

    ctrl_ik_root = ik_controls[0]
    ctrl_ik_mid = ik_controls[1]
    ctrl_ik_end = ik_controls[-1]

    ctrl_ik_pv = cm.O(module_target.pvControl.get())
    ctrl_ik_eff = cm.O(module_target.effControl.get())

    if not ctrl_ik_root.plug("fk").get():
        raise ValueError("fk_to_ik() requires FK mode.")

    # -------------------------------------------------------------------------
    # Store FK pose
    # -------------------------------------------------------------------------
    root_fk_world = cm.Matrix(target_root.worldMatrix.get())
    end_fk_world = cm.Matrix(target_end.worldMatrix.get())

    root_fk_scale = cm.Vector(target_root.s.get())
    mid_fk_scale = cm.Vector(target_mid.s.get())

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

    # -------------------------------------------------------------------------
    # Prepare IK
    # -------------------------------------------------------------------------
    ctrl_ik_pv.plug("lock").set(False)
    ctrl_ik_eff.plug("stretch").set(True)

    ctrl_ik_root.plug("stretchUp").set(1.0)
    ctrl_ik_mid.plug("stretchLow").set(1.0)

    # IKへ切り替える前に、おおよその位置へ移動しておく
    cmds.xform(
        ctrl_ik_eff.name(),
        worldSpace=True,
        translation=end_fk_world.asT(),
    )

    # 以降はずっとIK
    ctrl_ik_root.plug("fk").set(0)

    # -------------------------------------------------------------------------
    # Root / Pole Vector
    # -------------------------------------------------------------------------
    cmds.xform(
        ctrl_ik_root.name(),
        worldSpace=True,
        translation=root_fk_world.asT(),
    )

    cmds.xform(
        ctrl_ik_pv.name(),
        worldSpace=True,
        translation=(pv_pos.x, pv_pos.y, pv_pos.z),
    )

    # -------------------------------------------------------------------------
    # Initial end position
    # -------------------------------------------------------------------------
    _match_effector_position(
        ctrl_ik_eff,
        ctrl_ik_end,
        target_end,
        end_fk_world,
    )

    # -------------------------------------------------------------------------
    # Scale
    # -------------------------------------------------------------------------
    _match_scale(
        target_root,
        target_mid,
        root_fk_scale,
        mid_fk_scale,
        fk_controls,
        ctrl_ik_root,
        ctrl_ik_mid,
        ctrl_ik_end,
    )

    # scaleX が変わると chain の状態も変わるため、position を再補正する
    _match_effector_position(
        ctrl_ik_eff,
        ctrl_ik_end,
        target_end,
        end_fk_world,
    )

    # -------------------------------------------------------------------------
    # Rotation
    # 必ず scale / position が確定したあと
    # -------------------------------------------------------------------------
    _match_end_rotation(
        ctrl_ik_end,
        target_end,
        end_fk_world,
    )


def _get_nodes(module_target, attr_name):
    node_names = module_target.plug(attr_name).get().split(",")
    return [cm.O(node_name) for node_name in node_names]


def _match_scale(
    target_root,
    target_mid,
    root_fk_scale,
    mid_fk_scale,
    fk_ctrls,
    ctrl_ik_root,
    ctrl_ik_mid,
    ctrl_ik_end,
):
    # stretchUp / stretchLow = 1 の状態でのIK scale
    root_ik_scale = cm.Vector(target_root.s.get())
    mid_ik_scale = cm.Vector(target_mid.s.get())

    stretch_up = root_fk_scale.x / root_ik_scale.x
    stretch_low = mid_fk_scale.x / mid_ik_scale.x

    ctrl_ik_root.plug("stretchUp").set(stretch_up)
    ctrl_ik_mid.plug("stretchLow").set(stretch_low)

    ctrl_ik_root.sy.set(fk_ctrls[0].sy.get())
    ctrl_ik_root.sz.set(fk_ctrls[0].sz.get())

    ctrl_ik_mid.sy.set(fk_ctrls[1].sy.get())
    ctrl_ik_mid.sz.set(fk_ctrls[1].sz.get())

    ctrl_ik_end.s.set(fk_ctrls[2].s.get())


def _match_effector_position(
    ctrl_ik_eff,
    ctrl_ik_end,
    target_end,
    target_end_fk_world,
):
    target_end_ik_world = target_end.worldMatrix.get()
    ctrl_end_ik_world_inv = ctrl_ik_end.worldInverseMatrix.get()

    offset = (
        target_end_ik_world
        * ctrl_end_ik_world_inv
    )

    eff_world = (
        offset.inverse()
        * target_end_fk_world
    )

    cmds.xform(
        ctrl_ik_eff.name(),
        worldSpace=True,
        translation=eff_world.asT(),
    )


def _match_end_rotation(
    ctrl_ik_end,
    target_end,
    target_end_fk_world,
):
    """
    target_end と ctrl_ik_end の現在の回転offsetを使って、
    FK時の target_end の回転を再現する。

    Matrix全体のoffsetではなく Quaternion のoffsetだけを使うことで、
    root/mid の non-uniform scale の影響を回転計算から除外する。
    """
    target_ik_q = target_end.worldMatrix.get().asQ()
    ctrl_ik_q = ctrl_ik_end.worldMatrix.get().asQ()

    rotation_offset = (
        target_ik_q
        * ctrl_ik_q.inverse()
    )

    desired_ctrl_q = (
        rotation_offset.inverse()
        * target_end_fk_world.asQ()
    )

    ctrl_ik_end.setQ(
        desired_ctrl_q,
        ws=True,
    )


def ik_to_fk(ctrl_ik):
    module_target = cm.O(ctrl_ik.plug("moduleTarget").get())

    targets = _get_nodes(module_target, "target")
    target_root = targets[0]
    target_mid = targets[1]
    target_end = targets[2]

    fk_controls = _get_nodes(module_target, "fkControl")

    ctrl_fk_root = fk_controls[0]
    ctrl_fk_mid = fk_controls[1]
    ctrl_fk_end = fk_controls[-1]

    if ctrl_fk_root.plug("fk").get():
        raise ValueError("ik_to_fk() requires IK mode.")

    # -------------------------------------------------------------------------
    # Store IK pose
    # -------------------------------------------------------------------------
    root_world_mat = cm.Matrix(target_root.worldMatrix.get())
    end_world_mat = cm.Matrix(target_end.worldMatrix.get())

    root_scale = cm.Vector(target_root.s.get())
    mid_scale = cm.Vector(target_mid.s.get())
    end_scale = cm.Vector(target_end.s.get())

    mid_rotate = cm.Vector(target_mid.r.get())
    mid_rotate_order = target_mid.ro.get()

    # -------------------------------------------------------------------------
    # Root
    # -------------------------------------------------------------------------
    ctrl_fk_root.setT(
        root_world_mat.asT(),
        ws=True,
    )

    ctrl_fk_root.setQ(
        root_world_mat.asQ(),
        ws=True,
    )

    ctrl_fk_root.s.set(root_scale)

    # -------------------------------------------------------------------------
    # Mid
    # -------------------------------------------------------------------------
    _set_mid_rotation(
        ctrl_fk_mid,
        mid_rotate,
        mid_rotate_order,
    )

    ctrl_fk_mid.s.set(
        [
            mid_scale.x / root_scale.x,
            mid_scale.y / root_scale.y,
            mid_scale.z / root_scale.z,
        ]
    )

    # -------------------------------------------------------------------------
    # End
    # -------------------------------------------------------------------------
    ctrl_fk_end.setQ(
        end_world_mat.asQ(),
        ws=True,
    )

    ctrl_fk_end.s.set(end_scale)

    # -------------------------------------------------------------------------
    # Switch to FK
    # -------------------------------------------------------------------------
    ctrl_fk_root.plug("fk").set(1)


def _set_mid_rotation(
    ctrl_fk_mid,
    target_rotation,
    rotate_order,
):
    unlocked_axes = []

    for i, axis in enumerate("xyz"):
        plug = ctrl_fk_mid.plug("r" + axis)

        if not plug.isLocked():
            unlocked_axes.append((i, axis))

    axis_index, axis = unlocked_axes[0]

    # target.rotate の Euler を Quaternion に変換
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

    # Quaternion から bend 軸周りの twist を抽出
    angle = 2.0 * math.atan2(
        quat_xyz[axis_index],
        quat.w,
    )

    # -pi ～ pi に正規化
    angle = (
        (angle + math.pi)
        % (2.0 * math.pi)
        - math.pi
    )

    ctrl_fk_mid.plug(
        "r" + axis
    ).set(angle)