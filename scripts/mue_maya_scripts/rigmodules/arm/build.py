from enum import Enum

from maya import cmds

import cymel.main as cm

from mue_maya_scripts.utils import joint_chain

import cymel.main as cm
import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.rigmodules.control_shape as mue_ctrl_shape_module
import mue_maya_scripts.riggimmicks.fkChain as mue_fk_chain
import mue_maya_scripts.riggimmicks.switchStretchyLockIkTwoBone as mue_switch_stretchy_lock
import mue_maya_scripts.riggimmicks.switchIkFkTwoBone as mue_switch_ik_fk

class PrimaryAxis(Enum):
    POSITIVE_X = 0
    NEGATIVE_X = 1

class SecondaryAxis(Enum):
    POSITIVE_Y = 0
    NEGATIVE_Y = 1
    POSITIVE_Z = 2
    NEGATIVE_Z = 3

def main(targets, target_parent, primary_axis: PrimaryAxis, secondary_axis: SecondaryAxis):
    end_parts_name = "hand"
    limb_value = "arm"
    grp_setup_name = targets[2].name().replace(end_parts_name, limb_value) + "_setup_grp"
    grp_setup = cm.O(cmds.createNode("transform", name=grp_setup_name))
    cmds.matchTransform(grp_setup, target_parent)

    targets_fk = _duplicate_joint_chain(targets, "_fk")
    cmds.parent(targets_fk[0], grp_setup)

    # ----------------------------------------------------------------
    # Setup fk
    # ----------------------------------------------------------------
    ctrls_fk = create_controls_fk(*targets, target_parent)
    [mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl, "fk", "arm") for ctrl in ctrls_fk]
    setup_fk(targets_fk, ctrls_fk, target_parent)

    # ----------------------------------------------------------------
    # Setup ik
    # ----------------------------------------------------------------
    targets_ik = _duplicate_joint_chain(targets, "_ik")
    cmds.parent(targets_ik[0], grp_setup)
    target_pv = cm.O(cmds.createNode("transform"))
    target_pv_pos = joint_chain.calculate_pole_vector_position(targets_ik[0], targets_ik[1], targets_ik[2])
    cmds.xform(
        target_pv,
        ws=True,
        t=(target_pv_pos.x, target_pv_pos.y, target_pv_pos.z)
    )
    ctrls_ik = create_controls_ik(*targets, target_pv, target_parent)
    # up vector is positive y
    setup_ik(*targets_ik, *ctrls_ik, primary_axis, secondary_axis)
    cmds.delete(target_pv)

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


def create_controls_fk(target_root, target_mid, target_end, target_parent):
    ctrl_root_fk_name = target_root.name() + "_fk_ctrl"
    ctrl_mid_fk_name = target_mid.name() + "_fk_ctrl"
    ctrl_end_fk_name = target_end.name() + "_fk_ctrl"

    fk_ctrl_name_ls = [ctrl_root_fk_name, ctrl_mid_fk_name, ctrl_end_fk_name]
    target_limb = [target_root, target_mid, target_end]
    return mue_ctrl.create_controller_chain(fk_ctrl_name_ls, target_limb, target_parent)


def setup_fk(fk_jnt_ls, ctrls_fk, ctrl_parent):
    mue_fk_chain.build(ctrls_fk, fk_jnt_ls, ctrl_parent)

def create_controls_ik(target_root, target_mid, target_end, target_pv, ctrl_parent):
    ctrl_root_ik_name = target_root.name() + "_ik_ctrl"
    ctrl_mid_ik_name = target_mid.name() + "_ik_ctrl"

    limb_value = "arm"
    end_parts = "hand"
    ctrl_end_ik_eff_name = target_end.name().replace(end_parts, limb_value) + "_eff_ik_ctrl"    # pos
    ctrl_end_ik_name = target_end.name() + "_ik_ctrl"    # scale and rot
    ctrl_pv_ik_name = target_end.name().replace(end_parts, limb_value) + "_pv_ik_ctrl"    # pos

    ctrl_root_ik, ctrl_mid_ik = mue_ctrl.create_controller_chain((ctrl_root_ik_name, ctrl_mid_ik_name), (target_root, target_mid), ctrl_parent)    # TODO: apply_shape
    # TODO: ctrl_eff はワールド軸か？
    # TODO: ctrl_chain だがbuild_controller_chain を実行していない。limb_end のコントローラは特殊だから、
    #       別関数、またはクラスで定義するか？
    #       なぜctrl_chain じゃなくて個別で作っているか説明できる？
    ctrl_ik_eff = mue_ctrl.Control.createNode(ctrl_end_ik_eff_name, target_end, ctrl_parent)
    ctrl_ik_end = mue_ctrl.Control.createNode(ctrl_end_ik_name, target_end, ctrl_ik_eff)
    # TODO: ctrl_pv の位置を決める関数
    ctrl_ik_pv = mue_ctrl.Control.createNode(ctrl_pv_ik_name, target_pv, ctrl_parent)

    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_root_ik, "ik", "arm")
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_mid_ik, "ik", "arm")
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_ik_end, "ik", "arm")
    
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_ik_eff, "effector", "arm")
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_ik_pv, "polevector", "arm")
    
    return [ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_end, ctrl_ik_pv]


def setup_ik(
        root_ik_jnt,
        mid_ik_jnt,
        end_ik_jnt,
        
        ctrl_root_ik,
        ctrl_mid_ik,
        ctrl_ik_eff,
        ctrl_ik_end,
        ctrl_ik_pv,
        primary_axis: PrimaryAxis,
        secondary_axis: SecondaryAxis):

    constrain_target_ik_T_root(ctrl_root_ik, root_ik_jnt)
    dm_root = ctrl_root_ik.decompose_matrix_sum()
    dm_eff = ctrl_ik_eff.decompose_matrix_sum()
    dm_pv = ctrl_ik_pv.decompose_matrix_sum()

    constrain_targets_ik_R_root_mid(dm_root, dm_eff, dm_pv, root_ik_jnt, mid_ik_jnt, end_ik_jnt, primary_axis, secondary_axis)    # plugin がロードされていなければエラー
    constrain_target_ik_R_end(ctrl_ik_end, ctrl_ik_eff, [root_ik_jnt, mid_ik_jnt, end_ik_jnt])

    mue_switch_stretchy_lock.build(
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