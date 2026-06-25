import maya.cmds as cmds
import cymel.main as cm

import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.rigmodules.control_shape as mue_ctrl_shape_module


def main(target, ctrl_parent):
    ctrl = create_control(target, ctrl_parent)

    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl, "addcontrol", "addcontrol")
    constrain_S(ctrl, target, ctrl_parent)
    # ctrl のoffset, dst はどちらもじょいんとだから、いらない(はず)
    #ctrl_parent_scale_inv_mat = _ctrl_parent_scale_inv_mat(ctrl_parent)
    constrain_R(ctrl, target)
    constrain_T(ctrl, target)


def create_control(target, ctrl_parent):
    ctrl_name = target.name() + "_ctrl"
    return mue_ctrl.Control.createNode(ctrl_name, target, ctrl_parent)


def constrain_S(ctrl, target, ctrl_parent):
    md = cm.O(cmds.createNode("multiplyDivide", name=ctrl.name() + "_multiplyScaleCtrlCtrlParent_md"))
    ctrl_parent.scale.connectTo(md.input1)
    ctrl.scale.connectTo(md.input2)
    md.ox.connectTo(target.sx)
    md.oy.connectTo(target.sy)
    md.oz.connectTo(target.sz)
    cmds.addAttr(md, ln='MUE_Module_AddControl', at='message', hidden=True)


def constrain_R(ctrl, target, attr_out_compose_mat_inv_ctrl_parent_scale=None):
    mm = cm.O(cmds.createNode("multMatrix", name=ctrl.name() + "_constrainR_mm"))
    ctrl.matrixSum.connectTo(mm.matrixIn[0])

    target_jo_inv = cm.E(target.jointOrient.get()).asM().inverse()    
    if attr_out_compose_mat_inv_ctrl_parent_scale:
        attr_out_compose_mat_inv_ctrl_parent_scale.connectTo(mm.matrixIn[1])
        mm.matrixIn[2].set(target_jo_inv)
    else:
        mm.matrixIn[3].set(target_jo_inv)
    dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainR_dm"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target.rx)
    dm.ory.connectTo(target.ry)
    dm.orz.connectTo(target.rz)
    cmds.addAttr(dm, ln='MUE_Module_AddControl', at='message', hidden=True)


def constrain_T(ctrl: mue_ctrl.Control, target):
    dm  = ctrl.decompose_matrix_sum()
    dm.otx.connectTo(target.tx)
    dm.oty.connectTo(target.ty)
    dm.otz.connectTo(target.tz)
    cmds.addAttr(dm, ln='MUE_Module_AddControl', at='message', hidden=True)


def _ctrl_parent_scale_inv_mat(ctrl_parent) -> cm.Plug:
    compose_scale_mat = cm.O(cmds.createNode("composeMatrix", name=ctrl_parent.name() + "_composeScaleMatrix_cm"))
    ctrl_parent.scale.connectTo(compose_scale_mat.inputScale)
    inv_scale_mat = cm.O(cmds.createNode("inverseMatrix", name=ctrl_parent.name() + "_inverseScaleMatrix_im"))
    compose_scale_mat.outputMatrix.connectTo(inv_scale_mat.inputMatrix)
    return inv_scale_mat.outputMatrix
