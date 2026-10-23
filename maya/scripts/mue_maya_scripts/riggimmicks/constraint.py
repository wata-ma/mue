import maya.cmds as cmds
import mue_maya_scripts.control as mue_ctrl
from ..rigutils import matrix
from .import target as mue_target
from mue_maya_scripts.dependencies import cymel as cm


def constrain_T(ctrl: mue_ctrl.Control, target, maintain_offset=False):
    if maintain_offset:
        offset_mat = matrix.offset_matrix(target, ctrl)
        mm = cm.O(cmds.createNode("multMatrix"))
        mm.matrixIn[0].set(offset_mat)
        ctrl.matrixSum.connectTo(mm.matrixIn[1])
        dm = cm.O(cmds.createNode("decomposeMatrix"))
        mm.matrixSum.connectTo(dm.inputMatrix)
    else:
        dm  = ctrl.decompose_matrix_sum()
    dm.otx.connectTo(target.tx)
    dm.oty.connectTo(target.ty)
    dm.otz.connectTo(target.tz)

def constrain_R(ctrl, target, attr_out_scale_mat_target_parent, maintain_offset=False, constrain_s=False, target_parent=None):
    """_summary_

    Args:
        ctrl (_type_): _description_
        target (_type_): _description_
        attr_out_scale_mat_target_parent (cm.Plug): target_parent.scale->composeMatrix.inputScale したcomposeMatrix.outputMatrix
    """
    mm = cm.O(cmds.createNode("multMatrix", name=ctrl.name() + "_constrainR_mm"))
    ctrl.matrixSum.connectTo(mm.matrixIn[0])
    attr_out_scale_mat_target_parent.connectTo(mm.matrixIn[1])
    target_jo_inv = mue_target.get_joint_orient_inverse_matrix(target)
    mm.matrixIn[2].set(target_jo_inv)
    if maintain_offset:
        offset_mat = matrix.offset_matrix(target, ctrl)
        mm_offset = cm.O(cmds.createNode("multMatrix", name=ctrl.name() + "_offset_mm"))
        mm_offset.matrixIn[0].set(offset_mat)
        mm.matrixSum.connectTo(mm_offset.matrixIn[1])
        mm_out = mm_offset.matrixSum
    else:
        mm_out = mm.matrixSum
    dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainR_dm"))
    mm_out.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target.rx)
    dm.ory.connectTo(target.ry)
    dm.orz.connectTo(target.rz)
    if constrain_s:
        md = cm.O(cmds.createNode("multiplyDivide"))
        dm.os.connectTo(md.input1)
        target_parent.s.connectTo(md.input2)
        md.outputX.connectTo(target.sx)
        md.outputY.connectTo(target.sy)
        md.outputZ.connectTo(target.sz)


def attr_out_scale_mat_target_parent(target_parent):
    compose_scale_mat = cm.O(cmds.createNode("composeMatrix", name=target_parent.name() + "_composeScaleMatrix_cm"))
    target_parent.scale.connectTo(compose_scale_mat.inputScale)
    return compose_scale_mat.outputMatrix

def constrain_S(ctrl, target, target_parent):
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl.s.connectTo(md.input1)
    target_parent.s.connectTo(md.input2)
    md.outputX.connectTo(target.sx)
    md.outputY.connectTo(target.sy)
    md.outputZ.connectTo(target.sz)