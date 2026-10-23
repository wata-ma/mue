import math

from maya import cmds
import maya.api.OpenMaya as om

from ...dependencies import cymel as cm

from ... import utils
from ...constants import XYZ, PrimaryAxis, SecondaryAxis
from ...rigutils import joint_chain
from ...rigutils.sdk import main as sdk


def fk_to_ik(ctrl_fk):
    module_target = cm.O(ctrl_fk.plug("moduleTarget").get())

    targets = _get_nodes(module_target, "target")
    fk_ctrls = _get_nodes(module_target, "fkControl")
    ik_ctrls = _get_nodes(module_target, "ikControl")

    target_root, target_mid, target_end, target_ball = targets

    ctrl_ik_root, ctrl_ik_mid, ctrl_ik_foot = ik_ctrls

    ctrl_ik_pv = cm.O(module_target.pvControl.get())
    ctrl_ik_eff = cm.O(module_target.effControl.get())

    ctrl_sdk_ball = cm.O(module_target.ballSdkControl.get())
    ctrl_sdk_driver = cm.O(module_target.sdkDriverControl.get())
    ctrl_ik_ball = cm.O(module_target.ballControl.get())

    if not ctrl_ik_root.plug("fk").get():
        raise ValueError("fk_to_ik() requires FK mode.")

    # -------------------------------------------------------------------------
    # Store FK pose
    # -------------------------------------------------------------------------
    root_fk_world = cm.Matrix(target_root.worldMatrix.get())
    end_fk_world = cm.Matrix(target_end.worldMatrix.get())

    root_fk_scale = cm.Vector(target_root.s.get())
    mid_fk_scale = cm.Vector(target_mid.s.get())
    end_fk_scale = cm.Vector(target_end.s.get())
    ball_fk_scale = cm.Vector(target_ball.s.get())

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
    # Ball Roll
    # -------------------------------------------------------------------------
    ctrl_sdk_driver.plug("toeRoll").set(0.0)
    ctrl_sdk_driver.plug("heelRoll").set(0.0)

    sdk_node = cm.O(
        sdk.get_sdk_nodes(
            ctrl_sdk_ball,
            driven_attr_r=True,
        )[0]
    )

    ball_rotate_axis = XYZ(
        int(module_target.plug("ballRotateAxis").get())
    )

    _extend_key_range(
        sdk_node,
        fk_ctrls[-1],
        ball_rotate_axis,
    )

    ball_roll = sdk.calc_input_t_from_out_rot(
        sdk_node,
        fk_ctrls[-1],
    )

    ctrl_sdk_driver.plug("ballRoll").set(
        ball_roll
    )

    # -------------------------------------------------------------------------
    # Prepare IK
    # -------------------------------------------------------------------------
    ctrl_ik_pv.plug("lock").set(False)
    ctrl_ik_eff.plug("stretch").set(True)

    # stretch = 1 の状態をbaselineとして使う
    ctrl_ik_root.plug("stretchUp").set(1.0)
    ctrl_ik_mid.plug("stretchLow").set(1.0)

    # IKへ切り替える前に、おおよその位置へ移動
    cmds.xform(
        ctrl_ik_eff.name(),
        worldSpace=True,
        translation=end_fk_world.asT(),
    )

    # 以降はIK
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
    # Initial End Transform
    #
    # stretchUp / stretchLow = 1 の状態で、
    # ballRoll を含めた foot rotation / effector position を確定する。
    #
    # この状態の root / mid scale を stretch のbaselineとして使う。
    # -------------------------------------------------------------------------
    _match_end_transform(
        ctrl_ik_eff,
        ctrl_ik_foot,
        target_end,
        end_fk_world,
    )

    # -------------------------------------------------------------------------
    # Stretch / Scale
    # -------------------------------------------------------------------------
    _match_stretch_and_scale(
        target_root,
        target_mid,
        root_fk_scale,
        mid_fk_scale,
        end_fk_scale,
        fk_ctrls,
        ctrl_ik_root,
        ctrl_ik_mid,
        ctrl_ik_foot,
    )

    _match_ball_scale(
        ctrl_ik_ball,
        ball_fk_scale,
        end_fk_scale,
    )

    # -------------------------------------------------------------------------
    # Final End Transform
    #
    # stretchUp / stretchLow を変更するとchainの長さが変わるので、
    # 最後にもう一度 position / rotation を収束させる。
    # -------------------------------------------------------------------------
    _match_end_transform(
        ctrl_ik_eff,
        ctrl_ik_foot,
        target_end,
        end_fk_world,
    )


def _match_stretch_and_scale(
    target_root,
    target_mid,
    root_fk_scale,
    mid_fk_scale,
    end_fk_scale,
    fk_ctrls,
    ctrl_ik_root,
    ctrl_ik_mid,
    ctrl_ik_foot,
):
    # -------------------------------------------------------------------------
    # Auto Stretch baseline
    # -------------------------------------------------------------------------
    # この時点では
    #
    #   stretchUp  = 1
    #   stretchLow = 1
    #
    # かつ ballRoll / foot rotation / effector position が
    # FK姿勢へmatch済み。
    #
    # その状態でIK solverが生成しているscaleXを取得する。
    root_ik_scale = cm.Vector(
        target_root.s.get()
    )

    mid_ik_scale = cm.Vector(
        target_mid.s.get()
    )

    # -------------------------------------------------------------------------
    # Stretch
    # -------------------------------------------------------------------------

    
    _match_scale(
        target_root,
        target_mid,
        root_fk_scale,
        mid_fk_scale,
        end_fk_scale,
        fk_ctrls,
        ctrl_ik_root,
        ctrl_ik_mid,
        ctrl_ik_foot
    )
    # -------------------------------------------------------------------------
    # Root / Mid Scale YZ
    # -------------------------------------------------------------------------
    ctrl_ik_root.sy.set(
        fk_ctrls[0].sy.get()
    )
    ctrl_ik_root.sz.set(
        fk_ctrls[0].sz.get()
    )

    ctrl_ik_mid.sy.set(
        fk_ctrls[1].sy.get()
    )
    ctrl_ik_mid.sz.set(
        fk_ctrls[1].sz.get()
    )


def _match_end_transform(
    ctrl_ik_eff,
    ctrl_ik_end,
    target_end,
    target_end_fk_world,
    max_iterations=5,
):
    for _ in range(max_iterations):
        _match_effector_position(
            ctrl_ik_eff,
            ctrl_ik_end,
            target_end,
            target_end_fk_world,
        )

        _match_end_rotation(
            ctrl_ik_end,
            target_end,
            target_end_fk_world,
        )

    # rotation を変更すると position もわずかに変わるため、
    # 最後に position をもう一度合わせる
    _match_effector_position(
        ctrl_ik_eff,
        ctrl_ik_end,
        target_end,
        target_end_fk_world,
    )


def ik_to_fk(ctrl_ik):
    module_target = cm.O(ctrl_ik.plug("moduleTarget").get())

    targets = _get_nodes(module_target, "target")
    fk_ctrls = _get_nodes(module_target, "fkControl")

    target_root, target_mid, target_end, target_ball = targets
    ctrl_fk_root, ctrl_fk_mid, ctrl_fk_foot, ctrl_fk_ball = fk_ctrls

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
    ball_scale = cm.Vector(target_ball.s.get())

    mid_rotate = cm.Vector(target_mid.r.get())
    mid_rotate_order = target_mid.ro.get()

    ctrl_sdk_ball = cm.O(
        module_target.plug("ballSdkControl").get()
    )

    sdk_node = sdk.get_sdk_nodes(
        ctrl_sdk_ball,
        driven_attr_r=True,
    )[0]

    sdk_rotation = cm.O(sdk_node).outRotate.get()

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
    ctrl_fk_foot.setQ(
        end_world_mat.asQ(),
        ws=True,
    )

    ctrl_fk_foot.plug("uniformScale").set(
        end_scale.x
    )

    # -------------------------------------------------------------------------
    # Ball
    # -------------------------------------------------------------------------
    _set_ball_rotation(
        ctrl_fk_ball,
        sdk_rotation,
    )

    offset_x = _get_joint_orient_offset_x(
        ctrl_fk_ball.offset,
        target_ball,
    )

    remaped_scale = remap_scale(
        target_ball.s.get(),
        offset_x,
    )

    ctrl_fk_ball_scale = [
        remaped_scale[0] / end_scale.x,
        remaped_scale[1] / end_scale.y,
        remaped_scale[2] / end_scale.z,
    ]

    ctrl_fk_ball.s.set(ctrl_fk_ball_scale)

    # -------------------------------------------------------------------------
    # Switch to FK
    # -------------------------------------------------------------------------
    ctrl_fk_root.plug("fk").set(1)


def remap_scale(scale, offset_x):
    """X軸周りの90度単位のオフセットに応じてScaleを補正する。"""

    angle = round(offset_x / 90) % 4

    if angle % 2:
        return (scale[0], scale[2], scale[1])

    return tuple(scale)


def _get_joint_orient_offset_x(ctrl, target):
    """jointOrientからX軸周りの初期回転オフセットを取得する。"""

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


def _match_scale(
    target_root,
    target_mid,
    root_fk_scale,
    mid_fk_scale,
    end_fk_scale,
    fk_ctrls,
    ctrl_ik_root,
    ctrl_ik_mid,
    ctrl_ik_foot,
):
    # foot がスケールすると、root, mid rot に値が入る
    ctrl_ik_foot.plug("uniformScale").set(
        end_fk_scale.x
    )
        
    # stretchUp / stretchLow = 1 の状態でのIK scale
    root_ik_scale = cm.Vector(target_root.s.get())
    mid_ik_scale = cm.Vector(target_mid.s.get())

    stretch_up = (
        root_fk_scale.x
        / root_ik_scale.x
    )

    stretch_low = (
        mid_fk_scale.x
        / mid_ik_scale.x
    )

    ctrl_ik_root.plug("stretchUp").set(
        stretch_up
    )

    ctrl_ik_mid.plug("stretchLow").set(
        stretch_low
    )

    ctrl_ik_root.sy.set(
        fk_ctrls[0].sy.get()
    )
    ctrl_ik_root.sz.set(
        fk_ctrls[0].sz.get()
    )

    ctrl_ik_mid.sy.set(
        fk_ctrls[1].sy.get()
    )
    ctrl_ik_mid.sz.set(
        fk_ctrls[1].sz.get()
    )


def _match_ball_scale(
    ctrl_ik_ball,
    ball_fk_scale,
    end_fk_scale,
):
    ctrl_ik_ball.s.set(
        [
            ball_fk_scale.x / end_fk_scale.x,
            ball_fk_scale.y / end_fk_scale.y,
            ball_fk_scale.z / end_fk_scale.z,
        ]
    )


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


def _set_mid_rotation(
    ctrl_fk_mid,
    target_rotation,
    rotate_order,
):
    unlocked_axes = []

    for i, axis in enumerate("xyz"):
        plug = ctrl_fk_mid.plug("r" + axis)

        if not plug.isLocked():
            unlocked_axes.append(
                (i, axis)
            )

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

    ctrl_fk_mid.plug(
        "r" + axis
    ).set(angle)


def _set_ball_rotation(
    ctrl_fk_ball,
    sdk_rotation,
):
    for i, axis in enumerate("xyz"):
        plug = ctrl_fk_ball.plug("r" + axis)

        if plug.isLocked():
            continue
        value = -sdk_rotation[i]

        plug.set(
            value
        )

def _extend_key_range(
    sdk_node,
    ball_fk_ctrl,
    axis: XYZ,
):
    # FK control: degrees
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

        # cmds.getAttr なので degrees
        key_rotation = list(
            cmds.getAttr(
                f"{sdk_node}.keys[{index}].keyRotate"
            )[0]
        )

        key_t_values.append(key_t)
        sdk_key_rotations.append(key_rotation)

    # SDK rotation は FK ball rotation と符号が逆。
    # FK側の値に変換してから範囲を拡張する。
    fk_key_rotations = [
        [-value for value in rotation]
        for rotation in sdk_key_rotations
    ]

    replaced_fk_rotations = (
        utils.replace_out_of_range_value(
            ball_fk_rotation,
            fk_key_rotations,
            axis.value,
        )
    )

    # FK側 → SDK側へ戻す
    for index, key_t, fk_rotation in zip(
        indices,
        key_t_values,
        replaced_fk_rotations,
    ):
        sdk_rotation = [
            -value
            for value in fk_rotation
        ]

        sdk.set_key_value(
            sdk_node,
            index,
            key_t,
            sdk_rotation,
        )


def _normalize_degrees(value):
    return (
        (value + 180.0)
        % 360.0
        - 180.0
    )