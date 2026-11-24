from maya import cmds

from ...dependencies import cymel as cm

from . import controls as legfoot_controls
from . import settings as legfoot_settings
from .. import utils as rig_module_utils
from ... import control, control_shape
from ...validator import influence_skeleton as inf_sk_validator
from ...validator import leg_foot as leg_foot_validator
from ...constants import XYZ, PrimaryAxis, SecondaryAxis
from ...rigutils import naming, joint_chain, hierarchy, rig_skeleton, attribute
from ...riggimmicks import (
        switchIkFkTwoBone,
        switchStretchyLockIkTwoBone,
        constraint,
        fkChain,
        pick_walk,
        auto_deform
    )


def main(
    infs,
    inf_parent,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis
):
    """
    infs はroot, mid, end, ball
    """
    root_inf = infs[0]

    inf_root = rig_skeleton.validate_root_built(root_inf)
    inf_sk_validator.validate_ssc(infs, inf_root)
    inf_sk_validator.validate(infs, inf_root)
    leg_foot_validator.validate(infs, reverse_foot=False)

    targets = rig_skeleton.prepare_rig_joints(infs)
    parent_target = rig_skeleton.get_or_create_rig_joint(inf_parent)

    root_target = targets[0]
    mid_target = targets[1]
    end_target = targets[2]
    ball_target = targets[3]

    if naming.is_left(root_target.name()):
        module_name = "left_legFoot"
    elif naming.is_right(root_target.name()):
        module_name = "right_legFoot"
    else:
        module_name = "legFoot"

    #--------------------------------------------------------------------------
    # Setup group
    #--------------------------------------------------------------------------
    setup_grp = cm.O(
        cmds.createNode("transform", name=module_name + "_setup_grp")
    )
    cmds.matchTransform(setup_grp, parent_target)

    root_rig = hierarchy.find_top_parent(parent_target)
    cmds.parent(setup_grp, root_rig)
    # ----------------------------------------------------------------
    # Setup fk
    # ----------------------------------------------------------------
    targets_fk = _duplicate_joint_chain(targets[:-1], "_fk")
    fk_target_root = targets_fk[0]
    fk_target_mid = targets_fk[1]
    fk_target_end = targets_fk[2]
    cmds.parent(fk_target_root, setup_grp)

    controls_fk = legfoot_controls.create_fk(
        root_target, mid_target, end_target, parent_target
    )
    fk_ctrl_root = controls_fk[0]
    fk_ctrl_mid = controls_fk[1]
    fk_ctrl_end = controls_fk[2]

    pick_walk.set_pick_walk_chain(controls_fk)

    fk_control_shape_name = "octagon"
    legfoot_controls.apply_curves_to_fk(
        *controls_fk, control_shape_name=fk_control_shape_name
    )
    legfoot_controls.limit_transform_mid_fk(
        fk_ctrl_mid, primary_axis, secondary_axis
    )
    legfoot_controls.lock_unused_attr_mid_fk(
        fk_ctrl_mid, secondary_axis
    )

    # Root
    attr_out_cm = fkChain.attr_out_scale_mat_target_parent(parent_target)
    constraint.constrain_S(fk_ctrl_root, fk_target_root, parent_target)
    fkChain.constrain_R(fk_ctrl_root, fk_target_root, attr_out_cm)
    constraint.constrain_T(fk_ctrl_root, fk_target_root)


    # Mid
    attr_out_cm = fkChain.attr_out_scale_mat_target_parent(fk_target_root)
    constraint.constrain_S(fk_ctrl_mid, fk_target_mid, fk_target_root)
    fkChain.constrain_R(fk_ctrl_mid, fk_target_mid, attr_out_cm)

    # End
    attr_out_cm = fkChain.attr_out_scale_mat_target_parent(fk_target_mid)
    fk_ctrl_end.sx.connectTo(fk_target_end.sx)
    fk_ctrl_end.sy.connectTo(fk_target_end.sy)
    fk_ctrl_end.sz.connectTo(fk_target_end.sz)
    fkChain.constrain_R(fk_ctrl_end, fk_target_end, attr_out_cm)

    shape_sources = control_shape.get_or_create_shape_sources(fk_ctrl_root)
    control_shape.connect_shape_scale(
        ctrl=fk_ctrl_mid,
        target=mid_target,
        shape_sources=shape_sources,
    )
    control_shape.connect_shape_scale(
        ctrl=fk_ctrl_end,
        target=end_target,
        shape_sources=shape_sources,
    )

    # ----------------------------------------------------------------
    # Setup ik
    # ----------------------------------------------------------------
    targets_ik = _duplicate_joint_chain(targets[:-1], "_ik")
    ik_target_root = targets_ik[0]
    ik_target_mid = targets_ik[1]
    ik_target_end = targets_ik[2]
    cmds.parent(ik_target_root, setup_grp)

    # Create ik controls.
    controls_ik = legfoot_controls.create_ik(
        root_target,
        mid_target,
        end_target,
        parent_target,
        primary_axis,
        secondary_axis,
        module_name
    )
    ik_ctrl_root = controls_ik[0]
    ctrl_ik_mid = controls_ik[1]
    ctrl_ik_eff = controls_ik[2]
    ctrl_ik_end = controls_ik[3]
    ctrl_ik_pv = controls_ik[4]

    pick_walk.set_pick_walk(
        [ctrl_ik_eff, ctrl_ik_pv], ctrl_ik_mid, True
    )
    pick_walk.set_pick_walk_chain(controls_ik[:-1])

    ctrls_ik_all = controls_ik

    ik_ctrl_root.addAttr(
        longName="moduleTarget", type="string", keyable=True
    )
    for ctrl in ctrls_ik_all[1:] + controls_fk:
        cmds.addAttr(
            ctrl,
            longName="moduleTarget",
            proxy=ik_ctrl_root.name() + ".moduleTarget"
        )
    ik_ctrl_root.plug("moduleTarget").set(ball_target)

    legfoot_controls.apply_curves_to_ik(
        *controls_ik, ball_target
    )

    legfoot_controls.lock_unused_attr_root_ik(ik_ctrl_root)
    legfoot_controls.lock_unused_attr_mid_ik(ctrl_ik_mid)
    legfoot_controls.lock_unused_attr_eff_ik(ctrl_ik_eff)
    legfoot_controls.lock_unused_attr_end_ik(ctrl_ik_end)
    legfoot_controls.lock_unused_attr_pole_vector(ctrl_ik_pv)

    # Setup ik.
    setup_ik(
        root_ik_jnt=ik_target_root,
        mid_ik_jnt=ik_target_mid,
        end_ik_jnt=ik_target_end,
        ctrl_root_ik=ik_ctrl_root,
        ctrl_mid_ik=ctrl_ik_mid,
        ctrl_ik_eff=ctrl_ik_eff,
        ctrl_ik_end=ctrl_ik_end,
        ctrl_ik_pv=ctrl_ik_pv,
        primary_axis=primary_axis,
        secondary_axis=secondary_axis
    )
    joint_chain.visualize_pole_vector(
        ik_target_root, ik_target_mid, ctrl_ik_pv
    )

    control_shape.connect_shape_scale(
        ctrl=ctrl_ik_mid,
        target=mid_target,
        shape_sources=shape_sources,
    )

    # -------------------------------------------------------------------------
    # Ball
    # -------------------------------------------------------------------------
    ctrl_ball = legfoot_controls.create_ball(ball_target, end_target)
    legfoot_controls.apply_curves_to_ball(ctrl_ball, ctrl_ik_end)

    constrain_S_ball(ctrl_ball, ball_target, end_target)
    scale_mat_plug = constraint.attr_out_scale_mat_target_parent(end_target)
    constraint.constrain_R(ctrl_ball, ball_target, scale_mat_plug)
    constraint.constrain_T(ctrl_ball, ball_target)

    control_shape.connect_shape_scale(
        ctrl=ctrl_ball,
        target=ball_target.name(),
        shape_sources=shape_sources,
    )

    switchIkFkTwoBone.build(
        controls_ik, controls_fk, targets_ik, targets_fk, targets
    )

    if secondary_axis ==  SecondaryAxis.POSITIVE_Y or secondary_axis == SecondaryAxis.NEGATIVE_Y:
        driver_axis = XYZ.Z
    elif secondary_axis ==  SecondaryAxis.POSITIVE_Z or secondary_axis == SecondaryAxis.NEGATIVE_Z:
        driver_axis = XYZ.Y

    ik_ctrl_root.addAttr(
        longName="editSDK",
        type="bool",
        keyable=False,
        channelBox=True,
    )

    fk_ctrl_root.addAttr(
        longName="editSDK",
        proxy=ik_ctrl_root.editSDK,
        keyable=False,
        channelBox=True
    )

    sdk_ctrl = auto_deform.build(
        target=root_target.name(),
        driver_axis=driver_axis,
    )
    ik_ctrl_root.editSDK.connectTo(sdk_ctrl.v)

    control_shape.apply_to_control(
        sdk_ctrl,
        "cube",
        scale=control_shape.get_scale(ik_ctrl_root, "cuboid_tall"),
        sdk=True,
    )


    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)
    rig_module_utils.lock_and_hide_setup_visibility_attr(setup_grp)
    for target, inf in zip(targets, infs):
        attribute.connect_transform_SRT(target, inf)

    # -------------------------------------------------------------------------
    # Finalize
    # -------------------------------------------------------------------------
    settings = legfoot_settings.Settings()
    parent_module_target = hierarchy.find_parent_with_attr(
        root_target.name(), "rigModule"
    )
    parent_control = settings.get_parent_control(cm.O(parent_module_target))

    settings.set_data(
        module_target=ball_target,
        rig_module="legFoot",
        module_name=module_name,
        fk_controls=[ctrl.name() for ctrl in controls_fk],
        ik_controls=[
            ik_ctrl_root.name(),
            ctrl_ik_mid.name(),
            ctrl_ik_end.name()
        ],
        pv_control=ctrl_ik_pv.name(),
        eff_control=ctrl_ik_eff.name(),
        ball_control=ctrl_ball.name(),
        parent_control=parent_control,
        target=[jnt.name() for jnt in targets],
        parent_target=parent_target.name(),
        end_control=fk_ctrl_end.name(),
        fk_control_shape_name=fk_control_shape_name,
        primary_axis=primary_axis,
        secondary_axis=secondary_axis
    )

    child_targets = hierarchy.find_children_with_attr(
        ball_target.name(), "rigModule"
    )
    if not child_targets:
        return

    rig_module_utils.update_child_rig_parent_controls(
        child_targets, fk_ctrl_end.name()
    )


def _duplicate_joint_chain(joint_chain, suffix):
    rig_joint_chain = []
    for hook_joint in joint_chain:
        rig_joint = hook_joint.name() + suffix

        _duplicate_transform(hook_joint, rig_joint)
        rig_joint_chain.append(cm.O(rig_joint))
    rig_joint_chain_top = rig_joint_chain[0]
    for i, rig_joint in enumerate(rig_joint_chain[2:]):
        cmds.parent(rig_joint, rig_joint_chain[i + 1])
    cmds.parent(rig_joint_chain[1], rig_joint_chain_top)
    return rig_joint_chain


def setup_fk(fk_jnt_ls, ctrls_fk, ctrl_parent):
    fkChain.build(ctrls_fk, fk_jnt_ls, ctrl_parent)

    
def constrain_S_ball(ctrl, target, target_parent):
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl.s.connectTo(md.input1)

    mm = cm.O(cmds.createNode("multMatrix"))
    target_jo_mat = cm.E(target.jointOrient.get()).asM()
    mm.matrixIn[0].set(target_jo_mat)
    target_parent_scale_mat = cm.O(cmds.createNode("composeMatrix"))
    target_parent.s.connectTo(target_parent_scale_mat.inputScale)
    target_parent_scale_mat.outputMatrix.connectTo(mm.matrixIn[1])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.outputScale.connectTo(md.input2)

    md.outputX.connectTo(target.sx)
    md.outputY.connectTo(target.sy)
    md.outputZ.connectTo(target.sz)


def setup_ik(
    root_ik_jnt,
    mid_ik_jnt,
    end_ik_jnt,
    ctrl_root_ik: control.Control,
    ctrl_mid_ik: control.Control,
    ctrl_ik_eff: control.Control,
    ctrl_ik_end: control.Control,
    ctrl_ik_pv: control.Control,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis
):

    constrain_target_ik_T_root(ctrl_root_ik, root_ik_jnt)
    dm_root = ctrl_root_ik.decompose_matrix_sum()
    dm_eff = ctrl_ik_eff.decompose_matrix_sum()
    dm_pv = ctrl_ik_pv.decompose_matrix_sum()

    constrain_targets_ik_R_root_mid(dm_root, dm_eff, dm_pv, root_ik_jnt, mid_ik_jnt, end_ik_jnt, primary_axis, secondary_axis)    # plugin がロードされていなければエラー
    constrain_target_ik_SR_end(ctrl_ik_end, [root_ik_jnt, mid_ik_jnt, end_ik_jnt])
    # constrain_S_ik_leg
    ctrl_root_ik.sy.connectTo(root_ik_jnt.sy)
    ctrl_root_ik.sz.connectTo(root_ik_jnt.sz)

    md_mid = cm.O(cmds.createNode("multiplyDivide"))
    ctrl_root_ik.sy.connectTo(md_mid.input1Y)
    ctrl_root_ik.sz.connectTo(md_mid.input1Z)
    ctrl_mid_ik.sy.connectTo(md_mid.input2Y)
    ctrl_mid_ik.sz.connectTo(md_mid.input2Z)
    md_mid.outputX.set(1)
    md_mid.outputY.connectTo(mid_ik_jnt.sy)
    md_mid.outputZ.connectTo(mid_ik_jnt.sz)

    switchStretchyLockIkTwoBone.build(
        root_ik_jnt, mid_ik_jnt, end_ik_jnt,
        ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_pv)


# setup ik
def ik_two_bone(
    ctrl_root_matrix_sum_decomposed,
    ctrl_eff_matrix_sum_decomposed,
    ctrl_pv_matrix_sum_decomposed,
    target_root,
    target_mid,
    target_end,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis
    ):
    # TODO: name
    ik = cm.O(cmds.createNode("mue_ikTwoBone"))
    ik.primaryAxis.set(primary_axis.value)
    ik.secondaryAxis.set(secondary_axis.value)
    ctrl_root_matrix_sum_decomposed.ot.connectTo(ik.translateRoot)
    ctrl_eff_matrix_sum_decomposed.ot.connectTo(ik.translateEff)
    ctrl_pv_matrix_sum_decomposed.ot.connectTo(ik.translatePv)
    # len
    
    # TODO: name
    len_up = cm.O(cmds.createNode("math_Multiply", name="len_up"))
    target_root.sx.connectTo(len_up.input1)
    
    # up len init
    target_mid_mat_world = target_mid.worldMatrix.get()
    target_root_mat_world_inv = target_root.worldInverseMatrix.get()
    local_mat = target_mid_mat_world * target_root_mat_world_inv
    len_up_init = abs(local_mat.asT().length())
    len_up.input2.set(len_up_init)
    len_up.output.connectTo(ik.lengthUp)
    
    # TODO: name
    len_low = cm.O(cmds.createNode("math_Multiply", name="len_low"))
    target_mid.sx.connectTo(len_low.input1)
    
    # low len init
    target_end_mat_world = target_end.worldMatrix.get()
    target_mid_mat_world_inv = target_mid.worldInverseMatrix.get()
    local_mat = target_end_mat_world * target_mid_mat_world_inv
    len_low_init = abs(local_mat.asT().length())
    len_low.input2.set(len_low_init)
    len_low.output.connectTo(ik.lengthLow)
    
    return ik


def constrain_targets_ik_R_root_mid(
    ctrl_root_matrix_sum_decomposed,
    ctrl_eff_matrix_sum_decomposed,
    ctrl_pv_matrix_sum_decomposed,
    target_root,
    target_mid,
    target_end,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis
    ):
    # TODO: up vector をベクターで渡す。今はint を渡している。
    ik_ = ik_two_bone(
        ctrl_root_matrix_sum_decomposed,
        ctrl_eff_matrix_sum_decomposed,
        ctrl_pv_matrix_sum_decomposed,
        target_root,
        target_mid,
        target_end,
        primary_axis,
        secondary_axis)

    mm_root = multiply_ik_rot_mat_and_target_jo_inv_mat(ik_.rotateRoot, target_root)
    dm_root = cm.O(cmds.createNode("decomposeMatrix"))
    mm_root.matrixSum.connectTo(dm_root.inputMatrix)
    dm_root.orx.connectTo(target_root.rx)
    dm_root.ory.connectTo(target_root.ry)
    dm_root.orz.connectTo(target_root.rz)

    mm_mid = multiply_ik_rot_mat_and_target_jo_inv_mat(ik_.rotateMid, target_mid)
    dm_mid = cm.O(cmds.createNode("decomposeMatrix"))
    mm_mid.matrixSum.connectTo(dm_mid.inputMatrix)
    dm_mid.orx.connectTo(target_mid.rx)
    dm_mid.ory.connectTo(target_mid.ry)
    dm_mid.orz.connectTo(target_mid.rz)


def constrain_target_ik_T_root(ctrl_root_ik, target_root_ik):
    mm_t = cm.O(cmds.createNode("multMatrix", name=ctrl_root_ik.name() + "_constrainT_mm"))
    ctrl_root_ik.matrixSum.connectTo(mm_t.matrixIn[0])
    dm_t = cm.O(cmds.createNode("decomposeMatrix", name=ctrl_root_ik.name() + "_constrainT_dm"))
    mm_t.matrixSum.connectTo(dm_t.inputMatrix)
    dm_t.otx.connectTo(target_root_ik.tx)
    dm_t.oty.connectTo(target_root_ik.ty)
    dm_t.otz.connectTo(target_root_ik.tz)


def constrain_target_ik_SR_end(ctrl_end_ik, target_limb_ik):
    target_mid_ik = target_limb_ik[1]
    target_end_ik = target_limb_ik[2]

    mm = cm.O(cmds.createNode("multMatrix"))
    ctrl_end_ik.matrixSum.connectTo(mm.matrixIn[0])

    cm_ = cm.O(cmds.createNode("composeMatrix"))
    target_mid_ik.s.connectTo(cm_.inputScale)
    cm_.outputMatrix.connectTo(mm.matrixIn[1])

    target_jo_inv = cm.E(target_end_ik.jointOrient.get()).asM().inverse()
    mm.matrixIn[2].set(target_jo_inv)

    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)

    dm.orx.connectTo(target_end_ik.rx)
    dm.ory.connectTo(target_end_ik.ry)
    dm.orz.connectTo(target_end_ik.rz)
    dm.osx.connectTo(target_end_ik.sx)
    dm.osy.connectTo(target_end_ik.sy)
    dm.osz.connectTo(target_end_ik.sz)


def _duplicate_transform(transform: str, name: str):
    """transform のシェイプを除く子階層を無視して複製"""
    if cmds.objExists(name):
        return
    # transformがシェイプを持っていてもduplicatedNodesには含まれない
    duplicatedNodes = cmds.duplicate(transform, name=name, renameChildren=True)
    if len(duplicatedNodes) == 1:
        return
    cmds.delete(duplicatedNodes[1:])


def visualize_pole_vector(
    line_shape: str,
    root_jnt: str,
    mid_jnt: str,
    pv_ctrl: str,
    ctrl_space: str,
    line_shape_tip_index = 1):

    line_shape_tip = line_shape + f".controlPoints[{line_shape_tip_index}]"

    cmds.setAttr(line_shape + ".template", 1)
    cm = cmds.createNode("composeMatrix")
    mm = cmds.createNode("multMatrix")
    dm = cmds.createNode("decomposeMatrix")

    cmds.connectAttr(mid_jnt + ".translate", cm + ".inputTranslate")
    cmds.connectAttr(cm + ".outputMatrix", mm + ".matrixIn[0]")
    cmds.connectAttr(root_jnt + ".matrix", mm + ".matrixIn[1]")
    cmds.connectAttr(ctrl_space + ".inverseMatrix", mm + ".matrixIn[2]")
    cmds.connectAttr(pv_ctrl + ".inverseMatrix", mm + ".matrixIn[3]")
    cmds.connectAttr(mm + ".matrixSum", dm + ".inputMatrix")
    cmds.connectAttr(dm + ".outputTranslateX", line_shape_tip + ".xValue")
    cmds.connectAttr(dm + ".outputTranslateY", line_shape_tip + ".yValue")
    cmds.connectAttr(dm + ".outputTranslateZ", line_shape_tip + ".zValue")


def ctrl_parent_mat_scale_inv(ctrl_parent):
    compose_scale_mat = cm.O(cmds.createNode("composeMatrix", name=ctrl_parent.name() + "_composeScaleMatrix_cm"))
    ctrl_parent.scale.connectTo(compose_scale_mat.inputScale)
    inv_scale_mat = cm.O(cmds.createNode("inverseMatrix", name=ctrl_parent.name() + "_inverseScaleMatrix_im"))
    compose_scale_mat.outputMatrix.connectTo(inv_scale_mat.inputMatrix)
    return inv_scale_mat


def get_joint_orient_inverse_matrix(target):
    return cm.E(target.jointOrient.get()).asM().inverse()


def multiply_ik_rot_mat_and_target_jo_inv_mat(ik_rot_attr, target):
    # TODO: name
    cm_root = cm.O(cmds.createNode("composeMatrix"))
    ik_rot_attr.connectTo(cm_root.inputRotate)
    # TODO: name
    mm_root = cm.O(cmds.createNode("multMatrix"))
    cm_root.outputMatrix.connectTo(mm_root.matrixIn[0])
    mm_root.matrixIn[1].set(get_joint_orient_inverse_matrix(target))
    return mm_root
