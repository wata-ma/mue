from enum import Enum

from maya import cmds

import cymel.main as cm

from mue_maya_scripts.utils import joint_chain

import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.rigmodules.control_shape as mue_ctrl_shape_module
import mue_maya_scripts.riggimmicks.fkChain as mue_fk_chain
import mue_maya_scripts.riggimmicks.switchStretchyLockIkTwoBone as mue_switch_stretchy_lock
import mue_maya_scripts.riggimmicks.switchIkFkTwoBone as mue_switch_ik_fk


# TODO: foot ik scale
# TODO: コントロールの階層に一貫性がない
# TODO: lowerleg_l_ik_ctrl だけsetup 階層下で、lowerleg_l_ik と同じ階層
class PrimaryAxis(Enum):
    POSITIVE_X = 0
    NEGATIVE_X = 1

class SecondaryAxis(Enum):
    POSITIVE_Y = 0
    NEGATIVE_Y = 1
    POSITIVE_Z = 2
    NEGATIVE_Z = 3


def main(targets, target_toe, target_heel, ctrl_parent, primary_axis: PrimaryAxis, secondary_axis: SecondaryAxis):
    """
    targets はroot, mid, end, ball
    """
    end_parts_name = "foot"
    limb_value = "leg"
    grp_setup_name = targets[2].name().replace(end_parts_name, limb_value) + "_setup_grp"
    grp_setup = cm.O(cmds.createNode("transform", name=grp_setup_name))
    cmds.matchTransform(grp_setup, ctrl_parent)

    # ----------------------------------------------------------------
    # Setup fk
    # ----------------------------------------------------------------
    targets_fk = _duplicate_joint_chain(targets, "_fk")
    ctrls_fk = create_controls_fk(*targets, ctrl_parent)
    cmds.parent(targets_fk[0], grp_setup)
    setup_fk(targets_fk, ctrls_fk, ctrl_parent)
    for ctrl in ctrls_fk:
        mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl, "fk", "legfoot")
    
    # ----------------------------------------------------------------
    # Setup ik
    # ----------------------------------------------------------------
    targets_ik = _duplicate_joint_chain(targets, "_ik")
    target_pv = cm.O(cmds.createNode("transform"))
    target_pv_pos = joint_chain.calculate_pole_vector_position(targets[0], targets[1], targets[2])
    cmds.xform(
        target_pv,
        ws=True,
        t=(target_pv_pos.x, target_pv_pos.y, target_pv_pos.z)
    )
    ctrls_ik = create_controls_ik(*targets[0:3], target_pv, ctrl_parent)
    cmds.delete(target_pv)

    ctrls_ik_foot = create_controls_ik_foot(targets[-1], target_toe, target_heel, ctrls_ik[-2])
    cmds.parent(targets_ik[0], grp_setup)

    setup_ik(*targets_ik, *ctrls_ik,  *ctrls_ik_foot, primary_axis, secondary_axis)
    
    mue_switch_ik_fk.build(ctrls_ik, ctrls_fk, targets_ik, targets_fk, targets)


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


def create_controls_fk(target_root, target_mid, target_end, target_ball, target_parent):
    ctrl_root_fk_name = target_root.name() + "_fk_ctrl"
    ctrl_mid_fk_name = target_mid.name() + "_fk_ctrl"
    ctrl_end_fk_name = target_end.name() + "_fk_ctrl"
    ctrl_ball_fk_name = target_ball.name() + "_fk_ctrl"

    fk_ctrl_name_ls = [ctrl_root_fk_name, ctrl_mid_fk_name, ctrl_end_fk_name, ctrl_ball_fk_name]
    target_limb = [target_root, target_mid, target_end, target_ball]
    return mue_ctrl.create_controller_chain(fk_ctrl_name_ls, target_limb, target_parent)    # TODO: apply_shape


def setup_fk(fk_jnt_ls, ctrls_fk, ctrl_parent):
    mue_fk_chain.build(ctrls_fk, fk_jnt_ls, ctrl_parent)


def create_controls_ik(target_root, target_mid, target_end, target_pv, target_parent):
    """
    return [ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_end, ctrl_ik_pv]
    """
    ctrl_root_ik_name = target_root.name() + "_ik_ctrl"
    ctrl_mid_ik_name = target_mid.name() + "_ik_ctrl"

    limb_value = "leg"
    parts_end = "foot"
    ctrl_end_ik_eff_name = target_end.name().replace(parts_end, limb_value) + "_eff_ik_ctrl"    # pos
    ctrl_end_ik_name = target_end.name() + "_ik_ctrl"    # scale and rot
    ctrl_pv_ik_name = target_end.name().replace(parts_end, limb_value) + "_pv_ik_ctrl"    # pos

    ctrl_root_ik, ctrl_mid_ik = mue_ctrl.create_controller_chain((ctrl_root_ik_name, ctrl_mid_ik_name), (target_root, target_mid), target_parent)    # TODO: apply_shape
    # TODO: ctrl_eff はワールド軸か？
    # TODO: ctrl_chain だがbuild_controller_chain を実行していない。limb_end のコントローラは特殊だから、
    #       別関数、またはクラスで定義するか？
    #       なぜctrl_chain じゃなくて個別で作っているか説明できる？
    ctrl_ik_eff = mue_ctrl.Control.createNode(ctrl_end_ik_eff_name, target_end, target_parent)
    ctrl_ik_end = mue_ctrl.Control.createNode(ctrl_end_ik_name, target_end, ctrl_ik_eff)
    # TODO: ctrl_pv の位置を決める関数
    ctrl_ik_pv = mue_ctrl.Control.createNode(ctrl_pv_ik_name, target_pv, target_parent)
    
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_root_ik, "ik", "legfoot")
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_mid_ik, "ik", "legfoot")
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_ik_end, "ik", "legfoot")
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_ik_eff, "effector", "legfoot")
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_ik_pv, "polevector", "legfoot")

    return [ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_end, ctrl_ik_pv]


def create_controls_ik_foot(target_ball, target_toe, target_heel, ctrl_foot):
    """
    multMatrix で使用するから順番重要

    子階層から順に

    return [ctrl_ball, ctrl_toe, ctrl_heel]
    
    """
    # reverse foot のコントロール階層は、separated なので、
    # control chain で作れない。
    # TODO: inverseScale
    ctrl_heel_name = target_heel.name() + "_ik_ctrl"
    ctrl_heel = mue_ctrl.Control.createNode(ctrl_heel_name, target_heel, ctrl_foot)
    ctrl_toe_name = target_toe.name() + "_ik_ctrl"
    ctrl_toe = mue_ctrl.Control.createNode(ctrl_toe_name, target_toe, ctrl_heel)
    ctrl_ball_name = target_ball.name() + "_ik_ctrl"
    ctrl_ball = mue_ctrl.Control.createNode(ctrl_ball_name, target_ball, ctrl_toe)
    
    return ctrl_ball, ctrl_toe, ctrl_heel


def setup_ik(root_ik_jnt, mid_ik_jnt, end_ik_jnt, target_ball,
             ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_end, ctrl_ik_pv, ctrl_ball, ctrl_toe, ctrl_heel,
             primary_axis: PrimaryAxis,
             secondary_axis: SecondaryAxis):
    dm_root = ctrl_root_ik.decompose_matrix_sum()
    dm_pv = ctrl_ik_pv.decompose_matrix_sum()
    

    constrain_R_ik_leg_ball(
        dm_root, dm_pv,
        root_ik_jnt, mid_ik_jnt, end_ik_jnt, target_ball,
        ctrl_ball, ctrl_toe, ctrl_heel, ctrl_ik_end, ctrl_ik_eff,
        primary_axis,
        secondary_axis)
    
    constrain_T_ik_root(ctrl_root_ik, root_ik_jnt)

    # constrain_S_ik_leg
    mue_switch_stretchy_lock.build(
        root_ik_jnt, mid_ik_jnt, end_ik_jnt,
        ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_pv)


def constrain_R_ik_leg_ball(
    ctrl_root_matrix_sum_decomposed,
    ctrl_pv_matrix_sum_decomposed,
    target_root,
    target_mid,
    target_end,
    target_ball,
    ctrl_ball,
    ctrl_toe,
    ctrl_heel,
    ctrl_end,
    ctrl_eff,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis
    ):

    eff_name = target_end.name().replace("foot", "leg") + "_eff"

    eff = create_effector(eff_name, target_end, ctrl_ball)
    attr_mm_sum = matrix_sum_ctrls_eff_foot(eff, ctrl_ball, ctrl_toe, ctrl_heel, ctrl_end, ctrl_eff)
    
    # cons_R(root, mid)
    ik_ = ik_two_bone(attr_mm_sum, ctrl_root_matrix_sum_decomposed, ctrl_pv_matrix_sum_decomposed, target_root, target_mid, target_end, primary_axis, secondary_axis)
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

    # cons_R(end, ball)
    # reverse foot
    # 関数名reverse foot だと分かるように
    constrain_R_ik_end(attr_mm_sum, target_root, target_mid, target_end)
    constrain_R_ik_ball(ctrl_toe, ctrl_heel, ctrl_end, ctrl_eff, target_root, target_mid, target_end, target_ball)


def constrain_R_ik_end(attr_matrix_sum_ctrls_eff_foot, target_root, target_mid, target_end):
    # eff -> target end rot
    mm = cm.O(cmds.createNode("multMatrix"))
    attr_matrix_sum_ctrls_eff_foot.connectTo(mm.matrixIn[0])
    target_root.inverseMatrix.connectTo(mm.matrixIn[1])
    target_mid.inverseMatrix.connectTo(mm.matrixIn[2])

    cm_ = cm.O(cmds.createNode("composeMatrix"))
    target_mid.s.connectTo(cm_.inputScale)
    cm_.outputMatrix.connectTo(mm.matrixIn[3])
    
    target_jo_inv = cm.E(target_end.jointOrient.get()).asM().inverse()
    mm.matrixIn[5].set(target_jo_inv)
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target_end.rx)
    dm.ory.connectTo(target_end.ry)
    dm.orz.connectTo(target_end.rz)


def constrain_R_ik_ball(ctrl_toe, ctrl_heel, ctrl_end, ctrl_eff, target_root, target_mid, target_end, target_ball):
    """
    toe_target はball を親としたとき、rotate, jointOrient どちらもローカルで(0, 0, 0)

    そうじゃなければ:
    
        1. offset matrix をmm.matrixIn[0]にセットする
        2. target_jo_mat_inv のローカルの値をただセットするだけじゃだめ
           オフセットを考慮しなきゃダメ
    
    現状は(0, 0, 0) なので対処する必要は無い
    """
    # ctrl toe -> target ball
    mm = cm.O(cmds.createNode("multMatrix"))
    ctrl_toe.matrixSum.connectTo(mm.matrixIn[0])
    ctrl_heel.matrixSum.connectTo(mm.matrixIn[1])
    
    ctrl_end.matrixSum.connectTo(mm.matrixIn[2])
    
    ctrl_eff.matrixSum.connectTo(mm.matrixIn[3])
    
    target_root.inverseMatrix.connectTo(mm.matrixIn[4])
    target_mid.inverseMatrix.connectTo(mm.matrixIn[5])
    target_end.inverseMatrix.connectTo(mm.matrixIn[6])

    target_jo_mat_inv = cm.E(target_ball.jointOrient.get()).asM().inverse()
    mm.matrixIn[7].set(target_jo_mat_inv)

    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.outputRotateX.connectTo(target_ball.rx)
    dm.outputRotateY.connectTo(target_ball.ry)
    dm.outputRotateZ.connectTo(target_ball.rz)


def constrain_T_ik_root(ctrl_root_ik, target_root_ik):
    mm_t = cm.O(cmds.createNode("multMatrix", name=ctrl_root_ik.name() + "_constrainT_mm"))
    ctrl_root_ik.matrixSum.connectTo(mm_t.matrixIn[0])
    dm_t = cm.O(cmds.createNode("decomposeMatrix", name=ctrl_root_ik.name() + "_constrainT_dm"))
    mm_t.matrixSum.connectTo(dm_t.inputMatrix)
    dm_t.otx.connectTo(target_root_ik.tx)
    dm_t.oty.connectTo(target_root_ik.ty)
    dm_t.otz.connectTo(target_root_ik.tz)
    cmds.addAttr(dm_t, ln='MUE_Module_Arm', at='message', hidden=True)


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


def ctrl_parent_mat_scale(ctrl_parent):
    compose_scale_mat = cm.O(cmds.createNode("composeMatrix", name=ctrl_parent.name() + "_composeScaleMatrix_cm"))
    ctrl_parent.scale.connectTo(compose_scale_mat.inputScale)
    return compose_scale_mat


def create_effector(name, target_end, ctrl_ball):
    """
    target_end(cm.nt.Transform):
        位置合わせのための
    ctrl_ball(cm.nt.Transform):
        effector の親
    """
    eff = cm.nt.Transform(cmds.spaceLocator(name=name)[0])
    cmds.matchTransform(eff, target_end)
    cmds.parent(eff, ctrl_ball)
    return eff


def matrix_sum_ctrls_eff_foot(effector, ctrl_ball, ctrl_toe, ctrl_heel, ctrl_end, ctrl_eff) -> cm.Plug:
    """effector.matrix * ctrl_ball, ctrl_toe, ctrl_heel, ctrl_end, ctrl_eff 全てのmatrixSum
    
    """
    ctrls_foot = [ctrl_ball, ctrl_toe, ctrl_heel]
    ctrls = ctrls_foot + [ctrl_end, ctrl_eff]
    mm = cm.O(cmds.createNode("multMatrix"))
    mm.matrixIn[0].set(effector.matrix.get())
    for i, ctrl in enumerate(ctrls, start=1):
        cmds.connectAttr(ctrl.matrixSum.name(), mm.name() + f".matrixIn[{i}]")
    return mm.matrixSum


def ik_two_bone(
    attr_matrix_sum_ctrls_eff_foot,
        
    ctrl_root_matrix_sum_decomposed,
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

    dm = cm.O(cmds.createNode("decomposeMatrix"))
    attr_matrix_sum_ctrls_eff_foot.connectTo(dm.inputMatrix)
    dm.ot.connectTo(ik.translateEff)

    ctrl_pv_matrix_sum_decomposed.ot.connectTo(ik.translatePv)
    # len
    
    # TODO: name
    len_up = cm.O(cmds.createNode("math_Multiply", name="len_up"))
    target_root.sx.connectTo(len_up.input1)
    len_up.input2.set(abs(target_mid.tx.get()))
    len_up.output.connectTo(ik.lengthUp)
    
    # TODO: name
    len_low = cm.O(cmds.createNode("math_Multiply", name="len_low"))
    target_mid.sx.connectTo(len_low.input1)
    len_low.input2.set(abs(target_end.tx.get()))
    len_low.output.connectTo(ik.lengthLow)
    
    return ik


def multiply_ik_rot_mat_and_target_jo_inv_mat(ik_rot_attr, target):
    # TODO: name
    cm_root = cm.O(cmds.createNode("composeMatrix"))
    ik_rot_attr.connectTo(cm_root.inputRotate)
    # TODO: name
    mm_root = cm.O(cmds.createNode("multMatrix"))
    cm_root.outputMatrix.connectTo(mm_root.matrixIn[0])
    mm_root.matrixIn[1].set(get_joint_orient_inverse_matrix(target))
    return mm_root


def get_joint_orient_inverse_matrix(target):
    return cm.E(target.jointOrient.get()).asM().inverse()




