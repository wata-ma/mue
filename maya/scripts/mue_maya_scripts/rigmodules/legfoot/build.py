from maya import cmds

from mue_maya_scripts.dependencies import cymel as cm

from . import controls as legfoot_controls
from . import settings as legfoot_settings
from .. import utils as rig_module_utils
from ... import control, control_shape
from ...validator import influence_skeleton as inf_sk_validator
from ...validator import leg_foot as leg_foot_validator
from ...constants import PrimaryAxis, SecondaryAxis
from ...rigutils import naming, joint_chain, hierarchy, rig_skeleton, attribute
from ...riggimmicks import (
        switchIkFkTwoBone,
        switchStretchyLockIkTwoBone,
        constraint,
        fkChain,
        pick_walk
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
    inf_root = rig_skeleton.validate_root_built(infs[0])
    inf_sk_validator.validate_ssc(infs, inf_root)
    inf_sk_validator.validate(infs, inf_root)
    leg_foot_validator.validate(infs, reverse_foot=False)
    targets = rig_skeleton.prepare_rig_joints(infs)
    parent_target = rig_skeleton.get_or_create_rig_joint(inf_parent)

    if naming.is_left(targets[0].name()):
        module_name = "left_legFoot"
    elif naming.is_right(targets[0].name()):
        module_name = "right_legFoot"
    else:
        module_name = "legFoot"
    #--------------------------------------------------------------------------
    # Setup group
    #--------------------------------------------------------------------------
    setup_grp = cm.O(cmds.createNode("transform", name=module_name + "_setup_grp"))
    cmds.matchTransform(setup_grp, parent_target)
    root_rig = hierarchy.find_top_parent(parent_target)
    cmds.parent(setup_grp, root_rig)
    #--------------------------------------------------------------------------
    # Identity node
    #--------------------------------------------------------------------------
    identity_node = cm.O(cmds.createNode("transform", name=module_name + "_identity"))
    identity_node.t.lock()
    identity_node.r.lock()
    identity_node.s.lock()
    cmds.parent(identity_node, setup_grp)
    # ----------------------------------------------------------------
    # Setup fk
    # ----------------------------------------------------------------
    targets_fk = _duplicate_joint_chain(targets[:-1], "_fk")
    cmds.parent(targets_fk[0], setup_grp)

    controls_fk = legfoot_controls.create_fk(*targets[:-1], parent_target)
    pick_walk.set_pick_walk_chain(controls_fk)
    fk_control_shape_name = "octagon"
    legfoot_controls.apply_curves_to_fk(*controls_fk, control_shape_name=fk_control_shape_name)
    legfoot_controls.limit_transform_mid_fk(controls_fk[1], primary_axis, secondary_axis)
    legfoot_controls.lock_unused_attr_mid_fk(controls_fk[1], secondary_axis)
    # Root
    attr_out_cm = fkChain.attr_out_scale_mat_target_parent(parent_target)
    constraint.constrain_S(controls_fk[0], targets_fk[0], parent_target)
    fkChain.constrain_R(controls_fk[0], targets_fk[0], attr_out_cm)
    constraint.constrain_T(controls_fk[0], targets_fk[0])
    # Mid
    attr_out_cm = fkChain.attr_out_scale_mat_target_parent(targets_fk[0])
    constraint.constrain_S(controls_fk[1], targets_fk[1], targets_fk[0])
    fkChain.constrain_R(controls_fk[1], targets_fk[1], attr_out_cm)
    # End
    attr_out_cm = fkChain.attr_out_scale_mat_target_parent(targets_fk[1])
    controls_fk[2].sx.connectTo(targets_fk[2].sx)
    controls_fk[2].sy.connectTo(targets_fk[2].sy)
    controls_fk[2].sz.connectTo(targets_fk[2].sz)
    fkChain.constrain_R(controls_fk[2], targets_fk[2], attr_out_cm)

    shape_sources = control_shape.get_or_create_shape_sources(
        controls_fk[0]
    )
    control_shape.connect_shape_scale(
        ctrl=controls_fk[1],
        scale_source=targets[0],
        shape_sources=shape_sources,
    )
    control_shape.connect_shape_scale(
        ctrl=controls_fk[2],
        scale_source=targets[1],
        shape_sources=shape_sources,
    )
    # ----------------------------------------------------------------
    # Setup ik
    # ----------------------------------------------------------------
    targets_ik = _duplicate_joint_chain(targets[:-1], "_ik")
    cmds.parent(targets_ik[0], setup_grp)

    # Create ik controls.
    controls_ik = legfoot_controls.create_ik(*targets[:-1], parent_target, primary_axis, secondary_axis, module_name)
    pick_walk.set_pick_walk([controls_ik[2], controls_ik[-1]], controls_ik[1], True)
    pick_walk.set_pick_walk_chain(controls_ik[:-1])

    ctrls_ik_all = controls_ik
    ctrl_ik_root = ctrls_ik_all[0]
    ctrl_ik_root.addAttr(longName="moduleTarget", type="string", keyable=True)
    for ctrl in ctrls_ik_all[1:] + controls_fk:
        cmds.addAttr(ctrl, longName="moduleTarget", proxy=ctrl_ik_root.name() + ".moduleTarget")
    ctrl_ik_root.plug("moduleTarget").set(targets[-1])

    legfoot_controls.apply_curves_to_ik(*controls_ik, targets[-1])

    legfoot_controls.lock_unused_attr_root_ik(controls_ik[0])
    legfoot_controls.lock_unused_attr_mid_ik(controls_ik[1])
    legfoot_controls.lock_unused_attr_eff_ik(controls_ik[2])
    legfoot_controls.lock_unused_attr_end_ik(controls_ik[3])
    legfoot_controls.lock_unused_attr_pole_vector(controls_ik[4])

    # Setup ik.
    target_ik_root = targets_ik[0]
    target_ik_mid = targets_ik[1]
    target_ik_end = targets_ik[2]
    setup_ik(
        root_ik_jnt=target_ik_root,
        mid_ik_jnt=target_ik_mid,
        end_ik_jnt=target_ik_end,
        ctrl_root_ik=controls_ik[0],
        ctrl_mid_ik=controls_ik[1],
        ctrl_ik_eff=controls_ik[2],
        ctrl_ik_end=controls_ik[3],
        ctrl_ik_pv=controls_ik[4],
        identity_node=identity_node,
        primary_axis=primary_axis,
        secondary_axis=secondary_axis
    )
    joint_chain.visualize_pole_vector(targets_ik[0], targets_ik[1], controls_ik[-1])
    control_shape.connect_shape_scale(
        ctrl=controls_ik[1],
        scale_source=targets[0],
        shape_sources=shape_sources,
    )

    # -------------------------------------------------------------------------
    # Ball
    # -------------------------------------------------------------------------
    target_ball = targets[-1]
    ctrl_ball = legfoot_controls.create_ball(target_ball, targets[-2])
    legfoot_controls.apply_curves_to_ball(ctrl_ball, controls_ik[-2])

    constrain_S_ball(ctrl_ball, target_ball, targets[-2])
    scale_mat_plug = constraint.attr_out_scale_mat_target_parent(targets[-2])
    constraint.constrain_R(ctrl_ball, target_ball, scale_mat_plug)
    constraint.constrain_T(ctrl_ball, target_ball)
    control_shape.connect_shape_scale(
        ctrl=ctrl_ball,
        scale_source=targets[2].name(),
        shape_sources=shape_sources,
    )
    # -------------------------------------------------------------------------
    # Finalize
    # -------------------------------------------------------------------------
    for target, inf in zip(targets, infs):
        attribute.connect_transform_SRT(target, inf)

    switchIkFkTwoBone.build(controls_ik, controls_fk, targets_ik, targets_fk, targets)
    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)
    rig_module_utils.lock_and_hide_setup_visibility_attr(setup_grp)
    settings = legfoot_settings.Settings()
    parent_module_target = hierarchy.find_parent_with_attr(targets[0].name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    ctrl_ik_root, ctrl_ik_mid, ctrl_ik_end = controls_ik[0].name(), controls_ik[1].name(), controls_ik[3].name()
    ctrl_ik_eff = controls_ik[2].name()
    ctrl_ik_pv = controls_ik[-1].name()
    settings.set_data(
        module_target=targets[-1],
        rig_module="legFoot",
        module_name=module_name,
        fk_controls=[ctrl.name() for ctrl in controls_fk],
        ik_controls=[ctrl_ik_root, ctrl_ik_mid, ctrl_ik_end],
        pv_control=ctrl_ik_pv,
        eff_control=ctrl_ik_eff,
        ball_control=ctrl_ball.name(),
        parent_control=parent_control,
        target=[jnt.name() for jnt in targets],
        parent_target=parent_target.name(),
        end_control=controls_fk[-1].name(),
        fk_control_shape_name=fk_control_shape_name,
        primary_axis=primary_axis,
        secondary_axis=secondary_axis
    )

    child_targets = hierarchy.find_children_with_attr(targets[-1].name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, controls_fk[-1].name())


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
    identity_node: control.Control,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis
):

    constrain_target_ik_T_root(ctrl_root_ik, root_ik_jnt)
    dm_root = ctrl_root_ik.decompose_matrix_sum()
    dm_eff = ctrl_ik_eff.decompose_matrix_sum()
    dm_pv = ctrl_ik_pv.decompose_matrix_sum()

    constrain_targets_ik_R_root_mid(dm_root, dm_eff, dm_pv, root_ik_jnt, mid_ik_jnt, end_ik_jnt, primary_axis, secondary_axis)    # plugin がロードされていなければエラー
    constrain_target_ik_SR_end(ctrl_ik_end, ctrl_ik_eff, [root_ik_jnt, mid_ik_jnt, end_ik_jnt])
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
        ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_pv, identity_node)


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


def constrain_target_ik_SR_end(ctrl_end_ik, ctrl_eff_ik, target_limb_ik):
    mm = cm.O(cmds.createNode("multMatrix"))
    ctrl_end_ik.matrixSum.connectTo(mm.matrixIn[0])

    target_end_ik = target_limb_ik[2]
    
    cm_ = cm.O(cmds.createNode("composeMatrix"))
    target_limb_ik[1].s.connectTo(cm_.inputScale)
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


# sub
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
