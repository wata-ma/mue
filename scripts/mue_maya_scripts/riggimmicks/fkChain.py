import maya.cmds as cmds
import cymel.main as cm

import mue_maya_scripts.riggimmicks.constraint as mue_constraint

# ctrl_parent を指定するとそれ以下のスケール伝播できない
# inverseScale を繋ぐ

def build(ctrls, targets, ctrl_parent):
    # constrain_SRT
    for i, (ctrl, target) in enumerate(zip(ctrls, targets)):
        if i == 0:
            constrain_S(ctrl, target, ctrl_parent)
        else:
            constrain_S(ctrl, target, ctrls[i-1])
        constrain_R(ctrl, target)
        mue_constraint.constrain_T(ctrl, target)


def constrain_S(ctrl, target, ctrl_parent):
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl_parent.scale.connectTo(md.input1)
    ctrl.scale.connectTo(md.input2)
    md.ox.connectTo(target.sx)
    md.oy.connectTo(target.sy)
    md.oz.connectTo(target.sz)
    cmds.addAttr(md, ln='MUE_Gimmick_fkChain', at='message', hidden=True)


def constrain_R(ctrl, target):
    mm = cm.O(cmds.createNode("multMatrix", name=ctrl.name() + "_constrainR_mm"))
    ctrl.matrixSum.connectTo(mm.matrixIn[0])

    target_jo_inv = cm.E(target.jointOrient.get()).asM().inverse()    
    mm.matrixIn[3].set(target_jo_inv)
    dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainR_dm"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target.rx)
    dm.ory.connectTo(target.ry)
    dm.orz.connectTo(target.rz)
    cmds.addAttr(dm, ln='MUE_Gimmick_fkChain', at='message', hidden=True)