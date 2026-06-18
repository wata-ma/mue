import maya.cmds as cmds

import cymel.main as cm

import mue_maya_scripts.utils.rotation as mue_rot
import mue_maya_scripts.riggimmicks.control as mue_ctrl


def get_joint_orient_inverse_matrix(target):
    """
    return cm.Matrix
    """
    return cm.E(target.jointOrient.get()).asM().inverse()


def constrain_T(ctrl: mue_ctrl.Control, target):
    dm  = ctrl.decompose_matrix_sum()
    dm.otx.connectTo(target.tx)
    dm.oty.connectTo(target.ty)
    dm.otz.connectTo(target.tz)
    cmds.addAttr(dm, ln='MUE_Module_AddControl', at='message', hidden=True)


def build(target_root, target_end, ctrl_parent):
    target_root_name = target_root.name() + "_ctrl"
    ctrl_root = mue_ctrl.Control.createNode(target_root_name, target_root, ctrl_parent)
    ctrl_root.apply_shapes()

    target_end_name = target_end.name() + "_ctrl"
    ctrl_end = mue_ctrl.Control.createNode(target_end_name, target_end, ctrl_parent)
    ctrl_end.addAttr(longName="twist", at="double", keyable=True)
    ctrl_end.apply_shapes()

    # ctrl_parent がスケールした際、ctrl_end がtarget_end の位置と一致しなくなるのを防ぐ。
    # dummy はmatrix を使わない。
    # ctrl_root_dummy はctrl_root と同じ階層、同じ位置
    ctrl_root_dummy = cmds.createNode("joint", name=ctrl_root.name() + "_dummy")
    cmds.matchTransform(ctrl_root_dummy, ctrl_root)
    cmds.makeIdentity(ctrl_root_dummy, apply=True)
    cmds.parent(ctrl_root_dummy, ctrl_parent)

    # ctrl_parent_dummy はctrl_parent と同じ位置、ctrl_root_dummy の子
    ctrl_parent_dummy = cmds.createNode("joint", name=ctrl_parent.name() + "_dummy")
    cmds.matchTransform(ctrl_parent_dummy, ctrl_parent)
    cmds.parent(ctrl_parent_dummy, ctrl_root_dummy)
    cmds.parent(ctrl_end.offset, ctrl_parent_dummy)
    ctrl_parent.scale.connectTo(cm.Plug(ctrl_root_dummy + ".inverseScale"))

    # constrain_R_root ==========================================================

    # compute aim vector
    attr_out_t_ctrl_end = ctrl_end.decompose_matrix_sum().outputTranslate
    attr_out_t_ctrl_root = ctrl_root.decompose_matrix_sum().outputTranslate

    aim_vec = cm.O(cmds.createNode("math_SubtractVector"))
    attr_out_t_ctrl_end.connectTo(aim_vec.input1)
    attr_out_t_ctrl_root.connectTo(aim_vec.input2)

    # aim matrix
    aim_mat = cm.O(cmds.createNode("aimMatrix"))
    aim_vec.output.connectTo(aim_mat.primaryTargetVector)

    aim_mm = cm.O(cmds.createNode("multMatrix"))
    aim_mat.outputMatrix.connectTo(aim_mm.matrixIn[0])
    aim_mm.matrixIn[1].set(get_joint_orient_inverse_matrix(target_root))

    aim_dm = cm.O(cmds.createNode("decomposeMatrix"))
    aim_mm.matrixSum.connectTo(aim_dm.inputMatrix)

    # q bend aim
    attr_out_E_aim_bend = mue_rot.decompose_rotation_to_bend(aim_dm.outputRotate)
    Q_aim_bend = cm.O(cmds.createNode("eulerToQuat"))
    attr_out_E_aim_bend.connectTo(Q_aim_bend.inputRotate)

    # q twist attr
    Q_twist = cm.O(cmds.createNode("axisAngleToQuat"))
    Q_twist.inputAxisX.set(1)
    ctrl_end.twist.connectTo(Q_twist.inputAngle)

    # quatProd(q twist attr, q bend aim)
    Q_aim_and_twist = cm.O(cmds.createNode("quatProd"))
    Q_twist.outputQuat.connectTo(Q_aim_and_twist.input1Quat)
    Q_aim_bend.outputQuat.connectTo(Q_aim_and_twist.input2Quat)

    E_aim_and_twist = cm.O(cmds.createNode("quatToEuler"))
    Q_aim_and_twist.outputQuat.connectTo(E_aim_and_twist.inputQuat)

    E_aim_and_twist.orx.connectTo(target_root.rx)
    E_aim_and_twist.ory.connectTo(target_root.ry)
    E_aim_and_twist.orz.connectTo(target_root.rz)
    
    # constrain_T_root ==========================================================
    
    constrain_T(ctrl_root, target_root)