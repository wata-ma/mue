from dataclasses import dataclass, fields

from maya import cmds


import cymel.main as cm

from . import controls as mue_legfoot_ctrls
from ... import control
from .. import utils as rig_module_utils
from ...validator import leg_foot as leg_foot_validator
from ...constants import PrimaryAxis, SecondaryAxis
from ...rigutils import naming, joint_chain, hierarchy, rig_skeleton
from ...riggimmicks import fkChain as mue_fk_chain
from ...riggimmicks import constraint as mue_constraint
from ...riggimmicks import switchStretchyLockIkTwoBone as mue_switch_stretchy_lock
from ...riggimmicks import switchIkFkTwoBone as mue_switch_ik_fk
from ...riggimmicks import constraint as mue_constraint


def main(
    infs,
    inf_parent,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis):
    """
    targets はroot, mid, end, ball
    """
    leg_foot_validator.validate(infs, reverse_foot=False)
    targets = rig_skeleton.prepare_rig_joints(infs)
    target_parent = rig_skeleton.get_or_create_rig_joint(inf_parent)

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
    cmds.matchTransform(setup_grp, target_parent)
    rig_root = hierarchy.find_top_parent(target_parent)
    cmds.parent(setup_grp, rig_root)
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

    ctrls_fk = mue_legfoot_ctrls.create_fk(*targets[:-1], target_parent)
    fk_control_shape_name = "octagon"
    mue_legfoot_ctrls.apply_curves_to_fk(*ctrls_fk, control_shape_name=fk_control_shape_name)
    mue_legfoot_ctrls.limit_transform_mid_fk(ctrls_fk[1], secondary_axis)
    mue_legfoot_ctrls.lock_unused_attr_mid_fk(ctrls_fk[1], secondary_axis)
    # Root
    attr_out_cm = mue_fk_chain.attr_out_scale_mat_target_parent(target_parent)
    mue_constraint.constrain_S(ctrls_fk[0], targets_fk[0], target_parent)
    mue_fk_chain.constrain_R(ctrls_fk[0], targets_fk[0], attr_out_cm)
    # Mid
    attr_out_cm = mue_fk_chain.attr_out_scale_mat_target_parent(targets_fk[0])
    mue_constraint.constrain_S(ctrls_fk[1], targets_fk[1], targets_fk[0])
    mue_fk_chain.constrain_R(ctrls_fk[1], targets_fk[1], attr_out_cm)
    # End
    attr_out_cm = mue_fk_chain.attr_out_scale_mat_target_parent(targets_fk[1])
    ctrls_fk[2].sx.connectTo(targets_fk[2].sx)
    ctrls_fk[2].sy.connectTo(targets_fk[2].sy)
    ctrls_fk[2].sz.connectTo(targets_fk[2].sz)
    mue_fk_chain.constrain_R(ctrls_fk[2], targets_fk[2], attr_out_cm)

    # ----------------------------------------------------------------
    # Setup ik
    # ----------------------------------------------------------------
    targets_ik = _duplicate_joint_chain(targets[:-1], "_ik")
    cmds.parent(targets_ik[0], setup_grp)

    # Create ik controls.
    ctrls_ik = mue_legfoot_ctrls.create_ik(*targets[:-1], target_parent, primary_axis, secondary_axis, module_name)


    ctrls_ik_all = ctrls_ik
    ctrl_ik_root = ctrls_ik_all[0]
    ctrl_ik_root.addAttr(longName="moduleTarget", type="string", keyable=True)
    for ctrl in ctrls_ik_all[1:] + ctrls_fk:
        cmds.addAttr(ctrl, longName="moduleTarget", proxy=ctrl_ik_root.name() + ".moduleTarget")
    ctrl_ik_root.plug("moduleTarget").set(targets[-1])

    mue_legfoot_ctrls.apply_curves_to_ik(*ctrls_ik, targets[-1])

    mue_legfoot_ctrls.lock_unused_attr_root_ik(ctrls_ik[0])
    mue_legfoot_ctrls.lock_unused_attr_mid_ik(ctrls_ik[1])
    mue_legfoot_ctrls.lock_unused_attr_eff_ik(ctrls_ik[2])
    mue_legfoot_ctrls.lock_unused_attr_end_ik(ctrls_ik[3])
    mue_legfoot_ctrls.lock_unused_attr_pole_vector(ctrls_ik[4])

    # Setup ik.
    target_ik_root = targets_ik[0]
    target_ik_mid = targets_ik[1]
    target_ik_end = targets_ik[2]
    setup_ik(
        root_ik_jnt=target_ik_root,
        mid_ik_jnt=target_ik_mid,
        end_ik_jnt=target_ik_end,
        ctrl_root_ik=ctrls_ik[0],
        ctrl_mid_ik=ctrls_ik[1],
        ctrl_ik_eff=ctrls_ik[2],
        ctrl_ik_end=ctrls_ik[3],
        ctrl_ik_pv=ctrls_ik[4],
        identity_node=identity_node,
        primary_axis=primary_axis,
        secondary_axis=secondary_axis
    )
    joint_chain.visualize_pole_vector(targets_ik[0], targets_ik[1], ctrls_ik[-1])

    # -------------------------------------------------------------------------
    # Ball
    # -------------------------------------------------------------------------
    target_ball = targets[-1]
    ctrl_ball = mue_legfoot_ctrls.create_ball(target_ball, targets[-2])
    mue_legfoot_ctrls.apply_curves_to_ball(ctrl_ball, ctrls_ik[-2])

    mue_constraint.constrain_S(ctrl_ball, target_ball, targets[-2])
    scale_mat_plug = mue_constraint.attr_out_scale_mat_target_parent(targets[-2])
    mue_constraint.constrain_R(ctrl_ball, target_ball, scale_mat_plug)
    mue_constraint.constrain_T(ctrl_ball, target_ball)
    
    # -------------------------------------------------------------------------
    # Finalize
    # -------------------------------------------------------------------------
    mue_switch_ik_fk.build(ctrls_ik, ctrls_fk, targets_ik, targets_fk, targets)
    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)
    rig_module_utils.lock_and_hide_setup_visibility_attr(setup_grp)
    settings = LegFootSettings()
    parent_module_target = hierarchy.find_parent_with_attr(targets[0].name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    ctrl_ik_root, ctrl_ik_mid, ctrl_ik_end = ctrls_ik[0].name(), ctrls_ik[1].name(), ctrls_ik[3].name()
    ctrl_ik_eff = ctrls_ik[2].name()
    ctrl_ik_pv = ctrls_ik[-1].name()
    settings.build_data(
        targets[-1],
        "legFoot",
        module_name,
        [ctrl.name() for ctrl in ctrls_fk],
        [ctrl_ik_root, ctrl_ik_mid, ctrl_ik_end],
        ctrl_ik_pv,
        ctrl_ik_eff,
        ctrl_ball.name(),
        parent_control,
        [jnt.name() for jnt in targets],
        target_parent.name(),
        ctrls_fk[-1].name(),
        fk_control_shape_name,
        primary_axis,
        secondary_axis
    )

    child_targets = hierarchy.find_children_with_attr(targets[-1].name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, ctrls_fk[-1].name())


@dataclass
class LegFootSettings:

    # メンバ変数にリグデータを持たせるのは、
    # インスタンス化するたびに引数を入れなきゃいけない。
    # build rig, export 2回も同じ入力作業をしなきゃならない。
    # build_data で値をアトリビュートにセットしたら、
    # その後はいつでもインスタンス化して get_data できる。

    rig_module: str = "rigModule"
    module_name: str = "moduleName"
    fk_controls: str = "fkControl"
    ik_controls: str = "ikControl"
    pv_control: str = "pvControl"
    eff_control: str = "effControl"
    ball_control: str = "ballControl"
    parent_control: str = "parentControl"
    target: str = "target"
    parent_target: str = "parentTarget"
    end_control: str = "endControl"
    fk_control_shape_name: str = "fkControlShapeName"
    primary_axis: str = "primaryAxis"
    secondary_axis: str = "secondaryAxis"
        

    def build_data(
        self,
        end_target,
        
        rig_module,
        module_name,
        fk_controls: list,
        ik_controls: list,
        pv_control,
        eff_control,
        ball_control,
        parent_control,
        controlled_target: list,
        parent_target,
        end_control,
        fk_control_shape_name,
        primary_axis: PrimaryAxis,
        secondary_axis: SecondaryAxis):

        fk_controls =  ",".join(fk_controls)
        ik_controls =  ",".join(ik_controls)
        controlled_target = ",".join(controlled_target)
        primary_axis = primary_axis.value
        secondary_axis = secondary_axis.value
        
        arg_values = list(locals().values())[2:]
        for field, arg_value in zip(fields(self), arg_values):
            long_name = getattr(self, field.name)
            end_target.addAttr(long_name, type="string")
            end_target.plug(long_name).set(arg_value)


    def get_fk_control_shape_name(self, target) -> str:
        return target.plug(self.fk_control_shape_name).get()


    def get_fk_controls(self, target) -> str:
        return target.plug(self.fk_controls).get()
    
    def get_parent_control(self, parent_target):
        return parent_target.plug(self.end_control).get()


    def get_data(self, target):
        data = {}
        for field in fields(self):
            long_name = getattr(self, field.name)
            value = target.plug(long_name).get()
            if "," in value:
                value = value.split(",")
            data[long_name] = value
        return data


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
    mue_fk_chain.build(ctrls_fk, fk_jnt_ls, ctrl_parent)

    
def constrain_S_fk_ball(ctrl_ball, target_ik_ball, target_ik_parent):
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl_ball.s.connectTo(md.input1)

    mm = cm.O(cmds.createNode("multMatrix"))
    target_jo_mat = cm.E(target_ik_ball.jointOrient.get()).asM()
    mm.matrixIn[0].set(target_jo_mat)
    target_parent_scale_mat = cm.O(cmds.createNode("composeMatrix"))
    target_ik_parent.s.connectTo(target_parent_scale_mat.inputScale)
    target_parent_scale_mat.outputMatrix.connectTo(mm.matrixIn[1])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.outputScale.connectTo(md.input2)

    md.outputX.connectTo(target_ik_ball.sx)
    md.outputY.connectTo(target_ik_ball.sy)
    md.outputZ.connectTo(target_ik_ball.sz)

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
        secondary_axis: SecondaryAxis):

    constrain_target_ik_T_root(ctrl_root_ik, root_ik_jnt)
    dm_root = ctrl_root_ik.decompose_matrix_sum()
    dm_eff = ctrl_ik_eff.decompose_matrix_sum()
    dm_pv = ctrl_ik_pv.decompose_matrix_sum()

    constrain_targets_ik_R_root_mid(dm_root, dm_eff, dm_pv, root_ik_jnt, mid_ik_jnt, end_ik_jnt, primary_axis, secondary_axis)    # plugin がロードされていなければエラー
    constrain_target_ik_R_end(ctrl_ik_end, ctrl_ik_eff, [root_ik_jnt, mid_ik_jnt, end_ik_jnt])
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

    ctrl_ik_end.sx.connectTo(end_ik_jnt.sx)
    ctrl_ik_end.sy.connectTo(end_ik_jnt.sy)
    ctrl_ik_end.sz.connectTo(end_ik_jnt.sz)

    mue_switch_stretchy_lock.build(
        root_ik_jnt, mid_ik_jnt, end_ik_jnt,
        ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_pv, identity_node)
    
    # TODO: Ball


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
    cmds.addAttr(dm_t, ln='MUE_Module_Arm', at='message', hidden=True)


def constrain_target_ik_R_end(ctrl_end_ik, ctrl_eff_ik, target_limb_ik):
    # TODO: まだend_ik_ctrl の構成決まっていない。
    mm = cm.O(cmds.createNode("multMatrix", name=ctrl_end_ik.name() + "_constrainR_mm"))
    ctrl_end_ik.matrixSum.connectTo(mm.matrixIn[0])
    ctrl_eff_ik.matrixSum.connectTo(mm.matrixIn[1])
    target_limb_ik[0].inverseMatrix.connectTo(mm.matrixIn[2])
    target_limb_ik[1].inverseMatrix.connectTo(mm.matrixIn[3])
    target_end_ik = target_limb_ik[2]
    
    cm_ = cm.O(cmds.createNode("composeMatrix"))
    target_limb_ik[1].s.connectTo(cm_.inputScale)
    cm_.outputMatrix.connectTo(mm.matrixIn[4])
    
    target_jo_inv = cm.E(target_end_ik.jointOrient.get()).asM().inverse()
    mm.matrixIn[5].set(target_jo_inv)
    dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl_end_ik.name() + "_constrainR_dm"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target_end_ik.rx)
    dm.ory.connectTo(target_end_ik.ry)
    dm.orz.connectTo(target_end_ik.rz)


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