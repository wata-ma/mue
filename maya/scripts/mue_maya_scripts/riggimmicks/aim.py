import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from ..constants import XYZ
import mue_maya_scripts.rigutils.rotation as mue_rot
import mue_maya_scripts.control as mue_ctrl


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


def build(ctrl_root, ctrl_end, target_root, ctrl_parent, attr_twist: cm.Plug):
    # ctrl_parent がスケールした際、
    # ctrl_end の位置がずれるのを防ぐ。
    ctrl_root_dummy = cmds.createNode(
        "joint",
        name=ctrl_root.name() + "_dummy"
    )
    cmds.matchTransform(ctrl_root_dummy, ctrl_root)
    cmds.makeIdentity(ctrl_root_dummy, apply=True)
    cmds.parent(ctrl_root_dummy, ctrl_parent)

    ctrl_parent_dummy = cmds.createNode(
        "joint",
        name=ctrl_root.name() + "_parent_dummy"
    )
    cmds.matchTransform(ctrl_parent_dummy, ctrl_parent)
    cmds.parent(ctrl_parent_dummy, ctrl_root_dummy)
    cmds.parent(ctrl_end.offset, ctrl_parent_dummy)

    # Aim vector
    attr_out_t_ctrl_end = (
        ctrl_end.decompose_matrix_sum().outputTranslate
    )
    attr_out_t_ctrl_root = (
        ctrl_root.decompose_matrix_sum().outputTranslate
    )

    aim_vec = cm.O(cmds.createNode("math_SubtractVector"))
    attr_out_t_ctrl_end.connectTo(aim_vec.input1)
    attr_out_t_ctrl_root.connectTo(aim_vec.input2)

    # Aim matrix
    aim_mat = cm.O(cmds.createNode("aimMatrix"))
    aim_vec.output.connectTo(aim_mat.primaryTargetVector)

    target_end_mat_world = ctrl_end.worldMatrix.get()
    target_root_mat_world_inv = target_root.worldInverseMatrix.get()

    local_mat = target_end_mat_world * target_root_mat_world_inv
    target_end_vec = local_mat.asT()

    # Determine primary axis
    axis_values = (
        abs(target_end_vec.x),
        abs(target_end_vec.y),
        abs(target_end_vec.z),
    )
    primary_axis = XYZ(axis_values.index(max(axis_values)))

    aim_mat.primary.primaryInputAxis.set(target_end_vec.normalize())

    aim_mm = cm.O(cmds.createNode("multMatrix"))
    aim_mat.outputMatrix.connectTo(aim_mm.matrixIn[0])
    aim_mm.matrixIn[1].set(
        get_joint_orient_inverse_matrix(target_root)
    )

    aim_dm = cm.O(cmds.createNode("decomposeMatrix"))
    aim_mm.matrixSum.connectTo(aim_dm.inputMatrix)

    # Bend
    attr_out_E_aim_bend = mue_rot.decompose_rotation_to_bend(
        aim_dm.outputRotate,
        primary_axis
    )

    Q_aim_bend = cm.O(cmds.createNode("eulerToQuat"))
    attr_out_E_aim_bend.connectTo(Q_aim_bend.inputRotate)

    # Twist
    Q_twist = cm.O(cmds.createNode("axisAngleToQuat"))

    if primary_axis == XYZ.X:
        Q_twist.inputAxisX.set(1)
    elif primary_axis == XYZ.Y:
        Q_twist.inputAxisY.set(1)
    else:
        Q_twist.inputAxisZ.set(1)

    attr_twist.connectTo(Q_twist.inputAngle)

    # Compose Bend and Twist
    Q_aim_and_twist = cm.O(cmds.createNode("quatProd"))
    Q_twist.outputQuat.connectTo(Q_aim_and_twist.input1Quat)
    Q_aim_bend.outputQuat.connectTo(Q_aim_and_twist.input2Quat)

    E_aim_and_twist = cm.O(cmds.createNode("quatToEuler"))
    Q_aim_and_twist.outputQuat.connectTo(E_aim_and_twist.inputQuat)

    E_aim_and_twist.orx.connectTo(target_root.rx)
    E_aim_and_twist.ory.connectTo(target_root.ry)
    E_aim_and_twist.orz.connectTo(target_root.rz)

    constrain_T(ctrl_root, target_root)