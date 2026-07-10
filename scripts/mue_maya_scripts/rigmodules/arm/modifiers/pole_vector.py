from maya import cmds

import cymel.main as cm

import mue_maya_scripts.control as mue_ctrl


def visualize(
    root_jnt: cm.nt.Joint,
    mid_jnt: cm.nt.Joint,
    pv_ctrl: mue_ctrl.Control):
    line = cmds.curve(d=1, p=((0, 0, 0), (1, 0, 0)), k=(0,1))
    line_shape = cm.O(cmds.listRelatives(line, children=True, shapes=True)[0])
    line_shape_tip = cm.O(line_shape.name() + f".controlPoints[{1}]")

    cmds.parent(line_shape, pv_ctrl, shape=True, relative=True)
    cmds.delete(line)
    cmds.setAttr(line_shape + ".template", 1)
    cm_ = cm.O(cmds.createNode("composeMatrix"))
    mm = cm.O(cmds.createNode("multMatrix"))
    dm = cm.O(cmds.createNode("decomposeMatrix"))

    mid_jnt.translate.connectTo(cm_.inputTranslate)
    cm_.outputMatrix.connectTo(mm.matrixIn[0])
    root_jnt.matrix.connectTo(mm.matrixIn[1])
    pv_ctrl.offset.inverseMatrix.connectTo(mm.matrixIn[2])
    pv_ctrl.dst.inverseMatrix.connectTo(mm.matrixIn[3])
    pv_ctrl.inverseMatrix.connectTo(mm.matrixIn[4])
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.outputTranslateX.connectTo(line_shape_tip.xValue)
    dm.outputTranslateY.connectTo(line_shape_tip.yValue)
    dm.outputTranslateZ.connectTo(line_shape_tip.zValue)