# constrain_S, R は状況によって処理がかなり変わるから共通化しない?

import maya.cmds as cmds
import mue_maya_scripts.control as mue_ctrl
from ..rigutils import matrix
import cymel.main as cm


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


def constrain_S(ctrl, target, target_parent):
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