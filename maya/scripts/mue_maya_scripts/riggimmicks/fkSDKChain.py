import maya.cmds as cmds
from mue_maya_scripts.dependencies import cymel as cm

import mue_maya_scripts.rigutils.transform as mue_transform
import mue_maya_scripts.riggimmicks.target as mue_target
import mue_maya_scripts.riggimmicks.fkChain as mue_fk_chain
import mue_maya_scripts.riggimmicks.constraint as mue_constraint


def build(ctrls, ctrls_sdk, targets, targets_sdk, target_parent, setup_grp):
    # constrain_SRT

    # ctrl_sdk.SRT -> target_sdk.SRT
    mue_fk_chain.build(ctrls_sdk, targets_sdk, setup_grp)
    for i, (ctrl, ctrl_sdk, target, target_sdk) in enumerate(zip(ctrls, ctrls_sdk, targets, targets_sdk)):
        
        # ctrl, ctrl_sdk.S -> target.S
        # ctrl.RT -> target.RT
        if i == 0:
            constrain_S(ctrl, ctrl_sdk, target, target_parent)     
            attr_out_cm = attr_out_scale_mat_target_parent(target_parent)
            constrain_R(ctrl, target, attr_out_cm)
        else:
            constrain_S(ctrl, ctrl_sdk, target, targets[i-1])              
            attr_out_cm = attr_out_scale_mat_target_parent(targets[i-1])
            constrain_R(ctrl, target, attr_out_cm)
        mue_constraint.constrain_T(ctrl, target)


        

        # target_sdk.RT -> ctrl.dst.RT
        target_sdk.tx.connectTo(ctrl.offset.tx)
        target_sdk.ty.connectTo(ctrl.offset.ty)
        target_sdk.tz.connectTo(ctrl.offset.tz)

        target_sdk.rx.connectTo(ctrl.offset.rx)
        target_sdk.ry.connectTo(ctrl.offset.ry)
        target_sdk.rz.connectTo(ctrl.offset.rz)


def duplicate_target_chain(target_root, suffix="_sdk"):
    target_chain = [target_root] + cmds.listRelatives(target_root, ad=True)[::-1]
    targets_dup = []
    for target in target_chain:
        name = target + suffix
        mue_transform.duplicate(target, name)
        targets_dup.append(name)
    for i, target in enumerate(targets_dup[1:]):
        cmds.parent(target, targets_dup[i])
    return targets_dup


        



def constrain_S(ctrl, ctrl_sdk, target, target_parent):
    md = cm.O(cmds.createNode("multiplyDivide"))
    target_parent.scale.connectTo(md.input1)
    ctrl.scale.connectTo(md.input2)
    md_sdk = cm.O(cmds.createNode("multiplyDivide"))
    md.output.connectTo(md_sdk.input1)
    ctrl_sdk.scale.connectTo(md_sdk.input2)
    md_sdk.ox.connectTo(target.sx)
    md_sdk.oy.connectTo(target.sy)
    md_sdk.oz.connectTo(target.sz)


def constrain_R(ctrl, target, attr_out_scale_mat_target_parent):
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
    dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainR_dm"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target.rx)
    dm.ory.connectTo(target.ry)
    dm.orz.connectTo(target.rz)
    cmds.addAttr(dm, ln='MUE_Gimmick_fkChain', at='message', hidden=True)


def attr_out_scale_mat_target_parent(target_parent):
    compose_scale_mat = cm.O(cmds.createNode("composeMatrix", name=target_parent.name() + "_composeScaleMatrix_cm"))
    target_parent.scale.connectTo(compose_scale_mat.inputScale)
    return compose_scale_mat.outputMatrix



