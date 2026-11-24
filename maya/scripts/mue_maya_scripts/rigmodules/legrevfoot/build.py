from maya import cmds
from mue_maya_scripts.dependencies import cymel as cm
from . import controls as legrevfoot_controls
from . import settings as legrevfoot_settings
from .. import utils as rig_module_utils
from ... import control_shape
from ...validator import influence_skeleton as inf_sk_validator
from ...validator import leg_foot as leg_foot_validator
from ...constants import XYZ, PrimaryAxis, SecondaryAxis
from ...postprocess.auxnode import sdk_node
from ...rigutils import (
    naming,
    joint_chain,
    hierarchy,
    matrix,
    rig_skeleton,
    attribute,
)
from ...rigutils.sdk import main as sdk
from ...rigutils.sdk import settings as sdk_settings
from ...riggimmicks import (
    constraint,
    fkChain,
    switchStretchyLockIkTwoBone,
    switchIkFkTwoBone,
    pick_walk,
    auto_deform,
)


def main(
    infs,
    target_toe,
    target_heel,
    inf_parent,
    ball_rotate_axis: XYZ,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis,
):
    """
    infs はroot, mid, end, ball
    """
    root_inf = infs[0]
    inf_root = rig_skeleton.validate_root_built(
        root_inf
    )
    inf_sk_validator.validate_ssc(
        infs, inf_root
    )
    inf_sk_validator.validate(
        infs, inf_root
    )
    leg_foot_validator.validate(
        infs,
        reverse_foot=True,
    )
    targets = rig_skeleton.prepare_rig_joints(infs)
    target_parent = (
        rig_skeleton.get_or_create_rig_joint(inf_parent)
    )
    root_target = targets[0]
    mid_target = targets[1]
    end_target = targets[2]
    ball_target = targets[3]
    if naming.is_left(root_target.name()):
        module_name = "left_legRevFoot"
    elif naming.is_right(root_target.name()):
        module_name = "right_legRevFoot"
    else:
        module_name = "legRevFoot"
    # -------------------------------------------------------------------------
    # Setup group
    # -------------------------------------------------------------------------
    setup_grp = cm.O(
        cmds.createNode(
            "transform",
            name=module_name + "_setup_grp",
        )
    )
    cmds.matchTransform(
        setup_grp,
        target_parent,
    )
    root_rig = hierarchy.find_top_parent(
        target_parent
    )
    cmds.parent(setup_grp, root_rig)
    # -------------------------------------------------------------------------
    # Setup FK
    # -------------------------------------------------------------------------
    targets_fk = _duplicate_joint_chain(
        targets,
        "_fk",
    )
    fk_target_root = targets_fk[0]
    fk_target_mid = targets_fk[1]
    fk_target_end = targets_fk[2]
    fk_target_ball = targets_fk[3]
    cmds.parent(
        fk_target_root,
        setup_grp,
    )
    controls_fk = legrevfoot_controls.create_fk(
        *targets,
        target_toe,
        target_parent,
        ball_rotate_axis,
    )
    fk_ctrl_root = controls_fk[0]
    fk_ctrl_mid = controls_fk[1]
    fk_ctrl_end = controls_fk[2]
    fk_ctrl_ball = controls_fk[3]
    pick_walk.set_pick_walk_chain(
        controls_fk
    )
    fk_control_shape_name = "octagon"
    legrevfoot_controls.apply_curves_to_fk(
        *controls_fk,
        control_shape_name=fk_control_shape_name,
    )
    legrevfoot_controls.limit_transform_mid_fk(
        fk_ctrl_mid,
        primary_axis,
        secondary_axis,
    )
    legrevfoot_controls.lock_unused_attr_mid_fk(
        fk_ctrl_mid,
        secondary_axis,
    )
    # Root
    attr_out_cm = (
        fkChain.attr_out_scale_mat_target_parent(
            target_parent
        )
    )
    constraint.constrain_S(
        fk_ctrl_root,
        fk_target_root,
        target_parent,
    )
    fkChain.constrain_R(
        fk_ctrl_root,
        fk_target_root,
        attr_out_cm,
    )
    constraint.constrain_T(
        fk_ctrl_root,
        fk_target_root,
    )
    # Mid
    attr_out_cm = (
        fkChain.attr_out_scale_mat_target_parent(
            fk_target_root
        )
    )
    constraint.constrain_S(
        fk_ctrl_mid,
        fk_target_mid,
        fk_target_root,
    )
    fkChain.constrain_R(
        fk_ctrl_mid,
        fk_target_mid,
        attr_out_cm,
    )
    # End
    attr_out_cm = (
        fkChain.attr_out_scale_mat_target_parent(
            fk_target_mid
        )
    )
    fk_ctrl_end.sx.connectTo(fk_target_end.sx)
    fk_ctrl_end.sy.connectTo(fk_target_end.sy)
    fk_ctrl_end.sz.connectTo(fk_target_end.sz)
    fkChain.constrain_R(
        fk_ctrl_end,
        fk_target_end,
        attr_out_cm,
    )
    # Ball
    attr_out_cm = (
        constraint.attr_out_scale_mat_target_parent(
            fk_target_end
        )
    )
    constraint.constrain_R(
        ctrl=fk_ctrl_ball,
        target=fk_target_ball,
        attr_out_scale_mat_target_parent=attr_out_cm,
        maintain_offset=True,
        constrain_s=True,
        target_parent=fk_target_end,
    )
    shape_sources = (
        control_shape.get_or_create_shape_sources(
            fk_ctrl_root
        )
    )
    control_shape.connect_shape_scale(
        ctrl=fk_ctrl_mid,
        target=mid_target,
        shape_sources=shape_sources,
    )
    control_shape.connect_shape_scale(
        ctrl=fk_ctrl_ball,
        target=ball_target,
        shape_sources=shape_sources,
    )
    # -------------------------------------------------------------------------
    # Setup IK
    # -------------------------------------------------------------------------
    targets_ik = _duplicate_joint_chain(
        targets,
        "_ik",
    )
    ik_target_root = targets_ik[0]
    ik_target_mid = targets_ik[1]
    cmds.parent(
        ik_target_root,
        setup_grp,
    )
    controls_ik = legrevfoot_controls.create_ik(
        root_target,
        mid_target,
        end_target,
        target_parent,
        primary_axis,
        secondary_axis,
        module_name,
    )
    ctrl_ik_root = controls_ik[0]
    ctrl_ik_mid = controls_ik[1]
    ctrl_ik_eff = controls_ik[2]
    ctrl_ik_end = controls_ik[3]
    ctrl_ik_pv = controls_ik[4]
    ctrls_ik_foot_sdk = (
        legrevfoot_controls.create_ik_foot_sdk(
            ball_target,
            target_toe,
            target_heel,
            ctrl_ik_end,
            module_name=module_name,
        )
    )
    ctrl_ik_ball_sdk = ctrls_ik_foot_sdk[0]
    ctrl_ik_toe_sdk = ctrls_ik_foot_sdk[1]
    ctrl_ik_heel_sdk = ctrls_ik_foot_sdk[2]
    ctrl_sdk_driver = (
        legrevfoot_controls.create_sdk_driver_control(
            target_toe,
            ctrl_ik_end,
        )
    )
    ctrl_ik_ball = (
        legrevfoot_controls.create_ik_ball(
            ball_target
        )
    )
    pick_walk.set_pick_walk(
        [ctrl_ik_eff, ctrl_ik_pv],
        ctrl_ik_mid,
        True,
    )
    pick_walk.set_pick_walk_chain(
        controls_ik[:-1]
        + [ctrl_ik_ball, ctrl_sdk_driver]
    )
    ctrls_ik_all = (
        controls_ik
        + [ctrl_ik_ball, ctrl_sdk_driver]
    )
    ctrl_ik_root.addAttr(
        longName="moduleTarget",
        type="string",
        keyable=True,
    )
    for ctrl in ctrls_ik_all[1:]:
        cmds.addAttr(
            ctrl,
            longName="moduleTarget",
            proxy=(
                ctrl_ik_root.name()
                + ".moduleTarget"
            ),
        )
    ctrl_ik_root.plug("moduleTarget").set(
        ball_target
    )
    legrevfoot_controls.apply_curves_to_ik(
        *controls_ik,
        ball_target,
    )
    legrevfoot_controls.apply_curves_to_ik_foot_sdk(
        *ctrls_ik_foot_sdk
    )
    legrevfoot_controls.apply_curves_to_ik_sdk_driver(
        ctrl_sdk_driver,
        ctrl_ik_ball,
    )
    legrevfoot_controls.apply_curves_to_ik_ball(
        ctrl_ik_ball,
        ctrl_ik_toe_sdk,
    )
    legrevfoot_controls.lock_unused_attr_root_ik(
        ctrl_ik_root
    )
    legrevfoot_controls.lock_unused_attr_mid_ik(
        ctrl_ik_mid
    )
    legrevfoot_controls.lock_unused_attr_eff_ik(
        ctrl_ik_eff
    )
    legrevfoot_controls.lock_unused_attr_end_ik(
        ctrl_ik_end
    )
    legrevfoot_controls.lock_unused_attr_pole_vector(
        ctrl_ik_pv
    )
    # -------------------------------------------------------------------------
    # Base IK
    # -------------------------------------------------------------------------
    base_ik, base_root_rotate = setup_ik(
        *targets_ik,
        *controls_ik,
        *ctrls_ik_foot_sdk,
        ctrl_ik_ball,
        primary_axis,
        secondary_axis,
    )
    joint_chain.visualize_pole_vector(
        ik_target_root,
        ik_target_mid,
        ctrl_ik_pv,
    )
    # -------------------------------------------------------------------------
    # Reverse Foot SDK
    # -------------------------------------------------------------------------
    for ctrl_ik_foot_sdk in ctrls_ik_foot_sdk:
        ctrl_sdk_driver.editSDK.connectTo(
            ctrl_ik_foot_sdk.visibility
        )
    driver_type = (
        sdk_settings.DriverType.ADD_ATTR_DOUBLE
    )
    sdk_node_ball = sdk.initialize_sdk(
        ctrl_sdk_driver.ballRoll,
        ctrl_ik_ball_sdk,
        driver_type,
        driven_attr_is_rotate=True,
    )[0]
    sdk_node_toe = sdk.initialize_sdk(
        ctrl_sdk_driver.toeRoll,
        ctrl_ik_toe_sdk,
        driver_type,
        driven_attr_is_rotate=True,
    )[0]
    sdk_node_heel = sdk.initialize_sdk(
        ctrl_sdk_driver.heelRoll,
        ctrl_ik_heel_sdk,
        driver_type,
        driven_attr_is_rotate=True,
    )[0]
    key_value_positive = (0, 60, 0)
    key_value_negative = (0, -60, 0)
    sdk.set_key_value(
        sdk_node_ball,
        index=0,
        key_t=-1,
        key_value=key_value_positive,
    )
    sdk.set_key_value(
        sdk_node_ball,
        index=1,
        key_t=0,
        key_value=(0, 0, 0),
    )
    sdk.set_key_value(
        sdk_node_ball,
        index=2,
        key_t=1,
        key_value=key_value_negative,
    )
    sdk.set_key_value(
        sdk_node_toe,
        index=0,
        key_t=-1,
        key_value=key_value_positive,
    )
    sdk.set_key_value(
        sdk_node_toe,
        index=1,
        key_t=0,
        key_value=(0, 0, 0),
    )
    sdk.set_key_value(
        sdk_node_heel,
        index=0,
        key_t=0,
        key_value=(0, 0, 0),
    )
    sdk.set_key_value(
        sdk_node_heel,
        index=1,
        key_t=1,
        key_value=key_value_negative,
    )
    control_shape.connect_shape_scale(
        ctrl=ctrl_ik_mid,
        target=mid_target,
        shape_sources=shape_sources,
    )
    control_shape.connect_shape_scale(
        ctrl=ctrl_ik_ball,
        target=ball_target.name(),
        shape_sources=shape_sources,
    )
    if secondary_axis in (
        SecondaryAxis.POSITIVE_Y,
        SecondaryAxis.NEGATIVE_Y,
    ):
        driver_axis = XYZ.Z
    elif secondary_axis in (
        SecondaryAxis.POSITIVE_Z,
        SecondaryAxis.NEGATIVE_Z,
    ):
        driver_axis = XYZ.Y
    # -------------------------------------------------------------------------
    # Edit SDK
    # -------------------------------------------------------------------------
    ctrl_ik_root.addAttr(
        longName="editSDK",
        type="bool",
        keyable=False,
        channelBox=True,
    )
    fk_ctrl_root.addAttr(
        longName="editSDK",
        proxy=ctrl_ik_root.editSDK,
        keyable=False,
        channelBox=True,
    )
    # -------------------------------------------------------------------------
    # IK / FK Switch
    # -------------------------------------------------------------------------
    for target, inf in zip(targets, infs):
        attribute.connect_transform_SRT(
            target,
            inf,
        )
    switchIkFkTwoBone.build(
        controls_ik + [ctrl_ik_ball],
        controls_fk,
        targets_ik,
        targets_fk,
        targets,
    )
    # -------------------------------------------------------------------------
    # Auto Deform
    # -------------------------------------------------------------------------
    # SDKのドライバーに補正前の回転を使用する。
    auto_deform_driver = _create_auto_deform_driver(
        target_root=root_target,
        fk_target_root=fk_target_root,
        base_root_rotate=base_root_rotate,
        switch_attr=fk_ctrl_root.fk,
        parent=setup_grp,
    )
    sdk_ctrl, offset_attr = auto_deform.build_with_offset(
        target=root_target,
        driver_axis=driver_axis,
        driver_node=auto_deform_driver,
        base_ik_translate=(
            base_ik.translateRoot.source()
        ),
    )
    # -------------------------------------------------------------------------
    # Corrected IK
    # -------------------------------------------------------------------------
    _create_corrected_ik(
        base_ik=base_ik,
        offset_attr=offset_attr,
        target_root=ik_target_root,
        target_mid=ik_target_mid,
        ctrl_ik_root=ctrl_ik_root,
        ctrl_ik_mid=ctrl_ik_mid,
        ctrl_ik_eff=ctrl_ik_eff,
        ctrl_ik_pv=ctrl_ik_pv,
    )
    ctrl_ik_root.editSDK.connectTo(
        sdk_ctrl.v
    )
    control_shape.apply_to_control(
        sdk_ctrl,
        "cube",
        scale=control_shape.get_scale(
            ctrl_ik_root,
            "cuboid_tall",
        ),
        sdk=True,
    )
    rig_module_utils.lock_and_hide_setup_SRT_attrs(
        setup_grp
    )
    rig_module_utils.lock_and_hide_setup_visibility_attr(
        setup_grp
    )
    # -------------------------------------------------------------------------
    # Finalize
    # -------------------------------------------------------------------------
    settings = legrevfoot_settings.Settings()
    parent_module_target = (
        hierarchy.find_parent_with_attr(
            root_target.name(),
            "rigModule",
        )
    )
    parent_control = settings.get_parent_control(
        cm.O(parent_module_target)
    )
    settings.set_data(
        module_target=ball_target,
        rig_module="legRevFoot",
        module_name=module_name,
        fk_controls=[
            ctrl.name()
            for ctrl in controls_fk
        ],
        ik_controls=[
            ctrl_ik_root.name(),
            ctrl_ik_mid.name(),
            ctrl_ik_end.name(),
        ],
        pv_control=ctrl_ik_pv.name(),
        eff_control=ctrl_ik_eff.name(),
        ball_sdk_control=ctrl_ik_ball_sdk.name(),
        sdk_driver_control=ctrl_sdk_driver.name(),
        ball_control=ctrl_ik_ball.name(),
        ball_rotate_axis=ball_rotate_axis,
        parent_control=parent_control,
        target=[
            jnt.name()
            for jnt in targets
        ],
        parent_target=target_parent.name(),
        end_control=fk_ctrl_ball.name(),
        fk_control_shape_name=fk_control_shape_name,
        primary_axis=primary_axis,
        secondary_axis=secondary_axis,
    )
    child_targets = (
        hierarchy.find_children_with_attr(
            ball_target.name(),
            "rigModule",
        )
    )
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(
        child_targets,
        fk_ctrl_ball.name(),
    )
# =============================================================================
# Auto Deform
# =============================================================================


def _create_auto_deform_driver(
    target_root,
    fk_target_root,
    base_root_rotate,
    switch_attr,
    parent,
):
    """
    Auto DeformのSDKドライバーを作成する。
    IK:
        補正前のIK Solverの回転。
    FK:
        FK Root Jointの回転。
    最終的なRoot Jointの回転を使用すると、
    IK Solverとの間でサイクルが発生するため、
    補正前の回転を独立したノードに保持する。
    """
    choice = cm.O(
        cmds.createNode(
            "mue_choiceTransform",
            name=(
                target_root.name()
                + "_baseRotateChoice"
            ),
        )
    )
    switch_attr.connectTo(
        choice.selector
    )
    base_root_rotate.connectTo(
        choice.rotate[0]
    )
    fk_target_root.r.connectTo(
        choice.rotate[1]
    )
    driver = cm.O(
        cmds.createNode(
            "transform",
            name=(
                target_root.name()
                + "_autoDeformDriver"
            ),
            parent=parent.name(),
        )
    )
    choice.outRotate.connectTo(
        driver.r
    )
    return driver


def _create_corrected_ik(
    base_ik,
    offset_attr,
    target_root,
    target_mid,
    ctrl_ik_root,
    ctrl_ik_mid,
    ctrl_ik_eff,
    ctrl_ik_pv,
):
    """
    Auto Deformによる位置補正を考慮した
    IK Solverを作成する。
    補正前のIK SolverはSDKドライバーとして残し、
    補正後のIK Solverの出力をIK Jointに接続する。
    """
    # -------------------------------------------------------------------------
    # Corrected Root Position
    # -------------------------------------------------------------------------
    base_translate = base_ik.translateRoot.source()
    add_vector = cm.O(
        cmds.createNode(
            "math_AddVector",
            name=target_root.name() + "_addAutoDeform",
        )
    )
    base_translate.connectTo(add_vector.input1)
    offset_attr.connectTo(add_vector.input2)
    corrected_root_translate = add_vector.output
    # -------------------------------------------------------------------------
    # Corrected IK Solver
    # -------------------------------------------------------------------------
    corrected_ik = cm.O(
        cmds.createNode(
            "mue_ikTwoBone",
            name=target_root.name() + "_correctedIK",
        )
    )
    corrected_ik.primaryAxis.set(
        base_ik.primaryAxis.get()
    )
    corrected_ik.secondaryAxis.set(
        base_ik.secondaryAxis.get()
    )
    corrected_root_translate.connectTo(
        corrected_ik.translateRoot
    )
    # EffectorとPole VectorはBase IKと共有する。
    for attr in (
        "translateEff",
        "translatePv",
    ):
        base_ik.plug(attr).source().connectTo(
            corrected_ik.plug(attr)
        )
    # -------------------------------------------------------------------------
    # Corrected Stretch / PV Lock
    # -------------------------------------------------------------------------
    _connect_corrected_stretch(
        base_ik=base_ik,
        corrected_ik=corrected_ik,
        corrected_root_translate=corrected_root_translate,
        target_root=target_root,
        target_mid=target_mid,
        ctrl_ik_root=ctrl_ik_root,
        ctrl_ik_mid=ctrl_ik_mid,
        ctrl_ik_eff=ctrl_ik_eff,
        ctrl_ik_pv=ctrl_ik_pv,
    )
    # -------------------------------------------------------------------------
    # Root Translation
    # -------------------------------------------------------------------------
    for axis in "XYZ":
        add_vector.plug("output" + axis).connectTo(
            target_root.plug("translate" + axis),
            force=True,
        )
    # -------------------------------------------------------------------------
    # Root / Mid Rotation
    # -------------------------------------------------------------------------
    for rotate_attr, target in (
        (corrected_ik.rotateRoot, target_root),
        (corrected_ik.rotateMid, target_mid),
    ):
        mm = multiply_ik_rot_mat_and_target_jo_inv_mat(
            rotate_attr,
            target,
        )
        dm = cm.O(
            cmds.createNode("decomposeMatrix")
        )
        mm.matrixSum.connectTo(dm.inputMatrix)
        for axis in "XYZ":
            dm.plug("outputRotate" + axis).connectTo(
                target.plug("rotate" + axis),
                force=True,
            )
    return corrected_ik


def _connect_corrected_stretch(
    base_ik,
    corrected_ik,
    corrected_root_translate,
    target_root,
    target_mid,
    ctrl_ik_root,
    ctrl_ik_mid,
    ctrl_ik_eff,
    ctrl_ik_pv,
):
    """
    補正前と補正後のStretch・PV Lock計算を分離する。
    Base IK:
        補正前のRoot Positionから計算したボーン長。
    Corrected IK:
        補正後のRoot Positionから計算したボーン長。
    """
    # -------------------------------------------------------------------------
    # Base Stretch / PV Lock
    # -------------------------------------------------------------------------
    base_scale_up = target_root.sx.source()
    base_scale_low = target_mid.sx.source()
    base_len_up = base_ik.lengthUp.source().node()
    base_len_low = base_ik.lengthLow.source().node()
    default_up_length = base_len_up.input2.get()
    default_low_length = base_len_low.input2.get()
    default_full_length = (
        default_up_length + default_low_length
    )
    # Base IKのボーン長を最終的なJoint Scaleから分離する。
    # Corrected StretchからBase IKへのサイクルを防ぐ。
    base_scale_up.connectTo(
        base_len_up.input1,
        force=True,
    )
    base_scale_low.connectTo(
        base_len_low.input1,
        force=True,
    )
    # -------------------------------------------------------------------------
    # IK Positions
    # -------------------------------------------------------------------------
    eff_translate = base_ik.translateEff.source()
    pv_translate = base_ik.translatePv.source()
    # -------------------------------------------------------------------------
    # Corrected Distances
    # -------------------------------------------------------------------------
    # Root -> Effector
    dist_root_to_eff = _create_distance_between(
        corrected_root_translate,
        eff_translate,
        name=target_root.name() + "_correctedRootToEff",
    )
    # Root -> Pole Vector
    dist_root_to_pv = _create_distance_between(
        corrected_root_translate,
        pv_translate,
        name=target_root.name() + "_correctedRootToPv",
    )
    # Pole Vector -> Effector
    dist_pv_to_eff = _create_distance_between(
        pv_translate,
        eff_translate,
        name=target_root.name() + "_pvToEff",
    )
    # -------------------------------------------------------------------------
    # Corrected Auto Stretch
    # -------------------------------------------------------------------------
    stretch_up, stretch_low = (
        switchStretchyLockIkTwoBone.compute_stretchy_value(
            ctrl_ik_eff.stretch,
            ctrl_ik_root.stretchUp,
            ctrl_ik_mid.stretchLow,
            dist_root_to_eff,
            default_full_length,
        )
    )
    # -------------------------------------------------------------------------
    # Corrected PV Lock
    # -------------------------------------------------------------------------
    corrected_scale_up, corrected_scale_low = (
        switchStretchyLockIkTwoBone.compute_lock_value(
            stretch_up,
            stretch_low,
            ctrl_ik_pv.plug("lock"),
            dist_root_to_pv,
            dist_pv_to_eff,
            default_up_length,
            default_low_length,
        )
    )
    # -------------------------------------------------------------------------
    # Corrected Bone Length
    # -------------------------------------------------------------------------
    len_up = cm.O(
        cmds.createNode(
            "math_Multiply",
            name=target_root.name() + "_correctedLength",
        )
    )
    corrected_scale_up.connectTo(len_up.input1)
    len_up.input2.set(default_up_length)
    len_up.output.connectTo(corrected_ik.lengthUp)
    len_low = cm.O(
        cmds.createNode(
            "math_Multiply",
            name=target_mid.name() + "_correctedLength",
        )
    )
    corrected_scale_low.connectTo(len_low.input1)
    len_low.input2.set(default_low_length)
    len_low.output.connectTo(corrected_ik.lengthLow)
    # -------------------------------------------------------------------------
    # Final Joint Scale
    # -------------------------------------------------------------------------
    corrected_scale_up.connectTo(
        target_root.sx,
        force=True,
    )
    corrected_scale_low.connectTo(
        target_mid.sx,
        force=True,
    )


def _create_distance_between(
    point1,
    point2,
    name,
):
    """
    2つの位置Plug間の距離を計算する。
    両方の位置は同一座標系であること。
    """
    distance = cm.O(
        cmds.createNode(
            "distanceBetween",
            name=name,
            skipSelect=True,
        )
    )
    point1.connectTo(distance.point1)
    point2.connectTo(distance.point2)
    return distance
# =============================================================================
# Joint Chain
# =============================================================================


def _duplicate_joint_chain(
    joint_chain,
    suffix,
):
    rig_joint_chain = []
    for hook_joint in joint_chain:
        rig_joint = (
            hook_joint.name() + suffix
        )
        _duplicate_transform(
            hook_joint,
            rig_joint,
        )
        rig_joint_chain.append(
            cm.O(rig_joint)
        )
    rig_joint_chain_top = rig_joint_chain[0]
    for i, rig_joint in enumerate(
        rig_joint_chain[2:]
    ):
        cmds.parent(
            rig_joint,
            rig_joint_chain[i + 1],
        )
    cmds.parent(
        rig_joint_chain[1],
        rig_joint_chain_top,
    )
    return rig_joint_chain


def setup_fk(
    fk_jnt_ls,
    ctrls_fk,
    ctrl_parent,
):
    fkChain.build(
        ctrls_fk,
        fk_jnt_ls,
        ctrl_parent,
    )


def constrain_S_fk_ball(
    ctrl_ball,
    target_ik_ball,
    target_ik_parent,
):
    md = cm.O(
        cmds.createNode("multiplyDivide")
    )
    ctrl_ball.s.connectTo(md.input1)
    mm = cm.O(
        cmds.createNode("multMatrix")
    )
    target_jo_mat = cm.E(
        target_ik_ball.jointOrient.get()
    ).asM()
    mm.matrixIn[0].set(
        target_jo_mat
    )
    target_parent_scale_mat = cm.O(
        cmds.createNode("composeMatrix")
    )
    target_ik_parent.s.connectTo(
        target_parent_scale_mat.inputScale
    )
    target_parent_scale_mat.outputMatrix.connectTo(
        mm.matrixIn[1]
    )
    dm = cm.O(
        cmds.createNode("decomposeMatrix")
    )
    mm.matrixSum.connectTo(
        dm.inputMatrix
    )
    dm.outputScale.connectTo(
        md.input2
    )
    md.outputX.connectTo(target_ik_ball.sx)
    md.outputY.connectTo(target_ik_ball.sy)
    md.outputZ.connectTo(target_ik_ball.sz)
# =============================================================================
# Setup IK
# =============================================================================


def setup_ik(
    root_ik_jnt,
    mid_ik_jnt,
    end_ik_jnt,
    target_ball,
    ctrl_root_ik,
    ctrl_mid_ik,
    ctrl_ik_eff,
    ctrl_ik_end,
    ctrl_ik_pv,
    ctrl_sdk_ball,
    ctrl_sdk_toe,
    ctrl_sdk_heel,
    ctrl_ik_ball,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis,
):
    dm_root = (
        ctrl_root_ik.decompose_matrix_sum()
    )
    dm_pv = (
        ctrl_ik_pv.decompose_matrix_sum()
    )
    eff_name = (
        end_ik_jnt.name().replace(
            "foot", "leg"
        )
        + "_eff"
    )
    eff = create_effector(
        eff_name,
        end_ik_jnt,
        ctrl_sdk_ball,
    )
    attr_mm_sum = matrix_sum_ctrls_eff_foot(
        eff,
        ctrl_sdk_ball,
        ctrl_sdk_toe,
        ctrl_sdk_heel,
        ctrl_ik_end,
        ctrl_ik_eff,
    )
    cmds.addAttr(
        eff,
        ln="matrixSum",
        dt="matrix",
        keyable=False,
    )
    attr_mm_sum.connectTo(
        eff.matrixSum
    )
    # 補正前のIK Solverと回転Plugを保持する。
    base_ik, base_root_rotate = (
        constrain_R_ik_leg_ball(
            dm_root,
            dm_pv,
            root_ik_jnt,
            mid_ik_jnt,
            end_ik_jnt,
            target_ball,
            eff,
            ctrl_sdk_toe,
            ctrl_sdk_heel,
            ctrl_ik_end,
            ctrl_ik_eff,
            primary_axis,
            secondary_axis,
        )
    )
    constrain_S_ik_leg_ball(
        ctrl_ik_ball,
        target_ball,
        end_ik_jnt,
    )
    constraint.constrain_T(
        ctrl_root_ik,
        root_ik_jnt,
    )
    # constrain_S_ik_leg
    ctrl_root_ik.sy.connectTo(
        root_ik_jnt.sy
    )
    ctrl_root_ik.sz.connectTo(
        root_ik_jnt.sz
    )
    md_mid = cm.O(
        cmds.createNode("multiplyDivide")
    )
    ctrl_root_ik.sy.connectTo(
        md_mid.input1Y
    )
    ctrl_root_ik.sz.connectTo(
        md_mid.input1Z
    )
    ctrl_mid_ik.sy.connectTo(
        md_mid.input2Y
    )
    ctrl_mid_ik.sz.connectTo(
        md_mid.input2Z
    )
    md_mid.outputX.set(1)
    md_mid.outputY.connectTo(mid_ik_jnt.sy)
    md_mid.outputZ.connectTo(mid_ik_jnt.sz)
    ctrl_ik_end.sx.connectTo(end_ik_jnt.sx)
    ctrl_ik_end.sy.connectTo(end_ik_jnt.sy)
    ctrl_ik_end.sz.connectTo(end_ik_jnt.sz)
    switchStretchyLockIkTwoBone.build(
        root_ik_jnt,
        mid_ik_jnt,
        end_ik_jnt,
        ctrl_root_ik,
        ctrl_mid_ik,
        ctrl_ik_eff,
        ctrl_ik_pv,
        eff,
    )
    return base_ik, base_root_rotate


def constrain_S_ik_leg_ball(
    ctrl,
    target,
    target_parent,
):
    md = cm.O(
        cmds.createNode("multiplyDivide")
    )
    ctrl.s.connectTo(md.input1)
    mm = cm.O(
        cmds.createNode("multMatrix")
    )
    target_jo_mat = cm.E(
        target.jointOrient.get()
    ).asM()
    mm.matrixIn[0].set(
        target_jo_mat
    )
    target_parent_scale_mat = cm.O(
        cmds.createNode("composeMatrix")
    )
    target_parent.s.connectTo(
        target_parent_scale_mat.inputScale
    )
    target_parent_scale_mat.outputMatrix.connectTo(
        mm.matrixIn[1]
    )
    dm = cm.O(
        cmds.createNode("decomposeMatrix")
    )
    mm.matrixSum.connectTo(
        dm.inputMatrix
    )
    dm.outputScale.connectTo(
        md.input2
    )
    md.outputX.connectTo(target.sx)
    md.outputY.connectTo(target.sy)
    md.outputZ.connectTo(target.sz)


def constrain_R_ik_leg_ball(
    ctrl_root_matrix_sum_decomposed,
    ctrl_pv_matrix_sum_decomposed,
    target_root,
    target_mid,
    target_end,
    target_ball,
    effector,
    ctrl_toe,
    ctrl_heel,
    ctrl_end,
    ctrl_eff,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis,
):
    # -------------------------------------------------------------------------
    # Base IK Solver
    # -------------------------------------------------------------------------
    ik_ = ik_two_bone(
        effector.matrixSum,
        ctrl_root_matrix_sum_decomposed,
        ctrl_pv_matrix_sum_decomposed,
        target_root,
        target_mid,
        target_end,
        primary_axis,
        secondary_axis,
    )
    # Root Rotation
    mm_root = (
        multiply_ik_rot_mat_and_target_jo_inv_mat(
            ik_.rotateRoot,
            target_root,
        )
    )
    dm_root = cm.O(
        cmds.createNode("decomposeMatrix")
    )
    mm_root.matrixSum.connectTo(
        dm_root.inputMatrix
    )
    dm_root.orx.connectTo(target_root.rx)
    dm_root.ory.connectTo(target_root.ry)
    dm_root.orz.connectTo(target_root.rz)
    # Mid Rotation
    mm_mid = (
        multiply_ik_rot_mat_and_target_jo_inv_mat(
            ik_.rotateMid,
            target_mid,
        )
    )
    dm_mid = cm.O(
        cmds.createNode("decomposeMatrix")
    )
    mm_mid.matrixSum.connectTo(
        dm_mid.inputMatrix
    )
    dm_mid.orx.connectTo(target_mid.rx)
    dm_mid.ory.connectTo(target_mid.ry)
    dm_mid.orz.connectTo(target_mid.rz)
    # -------------------------------------------------------------------------
    # Reverse Foot
    # -------------------------------------------------------------------------
    constrain_R_ik_end(
        effector.matrixSum,
        target_root,
        target_mid,
        target_end,
    )
    constrain_R_ik_ball(
        ctrl_toe,
        ctrl_heel,
        ctrl_end,
        ctrl_eff,
        target_root,
        target_mid,
        target_end,
        target_ball,
    )
    # Joint Orientを除いた補正前の回転を
    # Auto DeformのSDKドライバーに使用する。
    return ik_, dm_root.outputRotate
# =============================================================================
# Reverse Foot
# =============================================================================


def constrain_R_ik_end(
    attr_matrix_sum_ctrls_eff_foot,
    target_root,
    target_mid,
    target_end,
):
    # eff -> target end rot
    mm = cm.O(
        cmds.createNode("multMatrix")
    )
    attr_matrix_sum_ctrls_eff_foot.connectTo(
        mm.matrixIn[0]
    )
    target_root.inverseMatrix.connectTo(
        mm.matrixIn[1]
    )
    target_mid.inverseMatrix.connectTo(
        mm.matrixIn[2]
    )
    cm_ = cm.O(
        cmds.createNode("composeMatrix")
    )
    target_mid.s.connectTo(
        cm_.inputScale
    )
    cm_.outputMatrix.connectTo(
        mm.matrixIn[3]
    )
    target_jo_inv = cm.E(
        target_end.jointOrient.get()
    ).asM().inverse()
    mm.matrixIn[4].set(
        target_jo_inv
    )
    dm = cm.O(
        cmds.createNode("decomposeMatrix")
    )
    mm.matrixSum.connectTo(
        dm.inputMatrix
    )
    dm.orx.connectTo(target_end.rx)
    dm.ory.connectTo(target_end.ry)
    dm.orz.connectTo(target_end.rz)


def constrain_R_ik_ball(
    ctrl_toe,
    ctrl_heel,
    ctrl_end,
    ctrl_eff,
    target_root,
    target_mid,
    target_end,
    target_ball,
):
    # ctrl toe -> target ball
    mm = cm.O(
        cmds.createNode("multMatrix")
    )
    ctrl_toe.matrixSum.connectTo(
        mm.matrixIn[0]
    )
    ctrl_heel.matrixSum.connectTo(
        mm.matrixIn[1]
    )
    ctrl_end.matrixSum.connectTo(
        mm.matrixIn[2]
    )
    ctrl_eff.matrixSum.connectTo(
        mm.matrixIn[3]
    )
    target_root.inverseMatrix.connectTo(
        mm.matrixIn[4]
    )
    target_mid.inverseMatrix.connectTo(
        mm.matrixIn[5]
    )
    target_end.inverseMatrix.connectTo(
        mm.matrixIn[6]
    )
    target_jo_mat_inv = cm.E(
        target_ball.jointOrient.get()
    ).asM().inverse()
    mm.matrixIn[7].set(
        target_jo_mat_inv
    )
    mm_offset = cm.O(
        cmds.createNode("multMatrix")
    )
    offset_mat = matrix.offset_matrix(
        driven=target_ball,
        driver=ctrl_toe,
    )
    mm_offset.matrixIn[0].set(
        offset_mat
    )
    mm.matrixSum.connectTo(
        mm_offset.matrixIn[1]
    )
    dm = cm.O(
        cmds.createNode("decomposeMatrix")
    )
    mm_offset.matrixSum.connectTo(
        dm.inputMatrix
    )
    dm.outputRotateX.connectTo(target_ball.rx)
    dm.outputRotateY.connectTo(target_ball.ry)
    dm.outputRotateZ.connectTo(target_ball.rz)


def _duplicate_transform(
    transform: str,
    name: str,
):
    """transformのシェイプを除く子階層を無視して複製"""
    if cmds.objExists(name):
        return
    duplicatedNodes = cmds.duplicate(
        transform,
        name=name,
        renameChildren=True,
    )
    if len(duplicatedNodes) == 1:
        return
    cmds.delete(
        duplicatedNodes[1:]
    )


def create_effector(
    name,
    target_end,
    ctrl_ball,
):
    """
    target_end:
        位置合わせのためのTransform。
    ctrl_ball:
        Effectorの親。
    """
    eff = cm.nt.Transform(
        cmds.spaceLocator(
            name=name
        )[0]
    )
    cmds.matchTransform(
        eff,
        target_end,
    )
    cmds.parent(
        eff,
        ctrl_ball,
    )
    eff.t.lock()
    eff.r.lock()
    eff.s.lock()
    eff.rotatePivot.lock()
    eff.scalePivot.lock()
    eff.rotatePivotTranslate.lock()
    eff.scalePivotTranslate.lock()
    return eff


def matrix_sum_ctrls_eff_foot(
    effector,
    ctrl_ball,
    ctrl_toe,
    ctrl_heel,
    ctrl_end,
    ctrl_eff,
) -> cm.Plug:
    """
    effector.matrix
    * ctrl_ball
    * ctrl_toe
    * ctrl_heel
    * ctrl_end
    * ctrl_eff
    """
    ctrls_foot = [
        ctrl_ball,
        ctrl_toe,
        ctrl_heel,
    ]
    ctrls = (
        ctrls_foot
        + [ctrl_end, ctrl_eff]
    )
    mm = cm.O(
        cmds.createNode("multMatrix")
    )
    mm.matrixIn[0].set(
        effector.matrix.get()
    )
    for i, ctrl in enumerate(
        ctrls,
        start=1,
    ):
        cmds.connectAttr(
            ctrl.matrixSum.name(),
            mm.name() + f".matrixIn[{i}]",
        )
    return mm.matrixSum
# =============================================================================
# IK Solver
# =============================================================================


def ik_two_bone(
    attr_matrix_sum_ctrls_eff_foot,
    ctrl_root_matrix_sum_decomposed,
    ctrl_pv_matrix_sum_decomposed,
    target_root,
    target_mid,
    target_end,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis,
):
    ik = cm.O(
        cmds.createNode(
            "mue_ikTwoBone",
            name=target_root.name() + "_baseIK",
        )
    )
    ik.primaryAxis.set(
        primary_axis.value
    )
    ik.secondaryAxis.set(
        secondary_axis.value
    )
    ctrl_root_matrix_sum_decomposed.ot.connectTo(
        ik.translateRoot
    )
    dm = cm.O(
        cmds.createNode("decomposeMatrix")
    )
    attr_matrix_sum_ctrls_eff_foot.connectTo(
        dm.inputMatrix
    )
    dm.ot.connectTo(
        ik.translateEff
    )
    ctrl_pv_matrix_sum_decomposed.ot.connectTo(
        ik.translatePv
    )
    # Upper Length
    len_up = cm.O(
        cmds.createNode(
            "math_Multiply",
            name="len_up",
        )
    )
    target_root.sx.connectTo(
        len_up.input1
    )
    len_up.input2.set(
        abs(target_mid.tx.get())
    )
    len_up.output.connectTo(
        ik.lengthUp
    )
    # Lower Length
    len_low = cm.O(
        cmds.createNode(
            "math_Multiply",
            name="len_low",
        )
    )
    target_mid.sx.connectTo(
        len_low.input1
    )
    len_low.input2.set(
        abs(target_end.tx.get())
    )
    len_low.output.connectTo(
        ik.lengthLow
    )
    return ik


def multiply_ik_rot_mat_and_target_jo_inv_mat(
    ik_rot_attr,
    target,
):
    cm_root = cm.O(
        cmds.createNode("composeMatrix")
    )
    ik_rot_attr.connectTo(
        cm_root.inputRotate
    )
    mm_root = cm.O(
        cmds.createNode("multMatrix")
    )
    cm_root.outputMatrix.connectTo(
        mm_root.matrixIn[0]
    )
    mm_root.matrixIn[1].set(
        get_joint_orient_inverse_matrix(
            target
        )
    )
    return mm_root


def get_joint_orient_inverse_matrix(target):
    return cm.E(
        target.jointOrient.get()
    ).asM().inverse()
