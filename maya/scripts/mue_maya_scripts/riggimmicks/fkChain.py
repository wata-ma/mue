import maya.cmds as cmds
from mue_maya_scripts.dependencies import cymel as cm


import mue_maya_scripts.riggimmicks.target as mue_target
import mue_maya_scripts.riggimmicks.constraint as mue_constraint
from ..rigutils import matrix

# ctrl_parent を指定するとそれ以下のスケール伝播できない
# inverseScale を繋ぐ

def build(ctrls, targets, target_parent, S=True, R=True, T=True):
    # constrain_SRT
    for i, (ctrl, target) in enumerate(zip(ctrls, targets)):
        if i == 0:
            attr_out_cm = attr_out_scale_mat_target_parent(target_parent)
            mue_constraint.constrain_S(ctrl, target, target_parent)
            #constrain_S(ctrl, target, target_parent)
            constrain_R(ctrl, target, attr_out_cm)
        else:
            attr_out_cm = attr_out_scale_mat_target_parent(targets[i-1])
            mue_constraint.constrain_S(ctrl, target, targets[i-1])
            #constrain_S(ctrl, target, targets[i-1])
            constrain_R(ctrl, target, attr_out_cm)
        mue_constraint.constrain_T(ctrl, target)


def constrain_S(ctrl, target, target_parent):
    md = cm.O(cmds.createNode("multiplyDivide"))
    target_parent.scale.connectTo(md.input1)
    ctrl.scale.connectTo(md.input2)
    md.ox.connectTo(target.sx)
    md.oy.connectTo(target.sy)
    md.oz.connectTo(target.sz)
    cmds.addAttr(md, ln='MUE_Gimmick_fkChain', at='message', hidden=True)


def constrain_R(ctrl, target, attr_out_scale_mat_target_parent, maintain_offset=False):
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
    cmds.addAttr(dm, ln='MUE_Gimmick_fkChain', at='message', hidden=True)


def attr_out_scale_mat_target_parent(target_parent):
    compose_scale_mat = cm.O(cmds.createNode("composeMatrix", name=target_parent.name() + "_composeScaleMatrix_cm"))
    target_parent.scale.connectTo(compose_scale_mat.inputScale)
    return compose_scale_mat.outputMatrix