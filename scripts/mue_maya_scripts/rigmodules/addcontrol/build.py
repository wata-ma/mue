import maya.cmds as cmds
import cymel.main as cm

import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.control_shape as ctrl_shape
from .. import settings_attr as settings_attr


def main(
        module_name,
        target,
        ctrl_parent,
        naming,
        shape_size=(1, 1, 1),
        shape_name: ctrl_shape.CurveNameBase = ctrl_shape.CurveName.CUBE):
    if naming.is_left(target.name()):
        module_name = "left_" + module_name
    elif naming.is_right(target.name()):
        module_name = "right_" + module_name
    ctrl_ = mue_ctrl.Control.createNode(target, "_ctrl", ctrl_parent)
    ctrl_shape_ =ctrl_shape.apply_to_control(ctrl_, shape_name.value, naming, scale=shape_size)
    constrain_S(ctrl_, target, ctrl_parent)
    # ctrl のoffset, dst はどちらもじょいんとだから、いらない(はず)
    #ctrl_parent_scale_inv_mat = _ctrl_parent_scale_inv_mat(ctrl_parent)
    constrain_R(ctrl_, target)
    constrain_T(ctrl_, target)
    ctrl_shape.apply_to_control(ctrl_, shape_name.value, naming, scale=shape_size)

    size = ctrl_shape.get_scale(ctrl_shape_, shape_name.value)
    offset = ctrl_shape.get_offset(ctrl_shape_)
    settings_attr.build_add_control_attr(
        target,
        ctrl_,
        module_name,
        ctrl_parent,
        shape_name.value,
        size,
        offset)

    
    
def constrain_S(ctrl, target, ctrl_parent):
    md = cm.O(cmds.createNode("multiplyDivide", name=ctrl.name() + "_multiplyScaleCtrlCtrlParent_md"))
    ctrl_parent.scale.connectTo(md.input1)
    ctrl.scale.connectTo(md.input2)
    md.ox.connectTo(target.sx)
    md.oy.connectTo(target.sy)
    md.oz.connectTo(target.sz)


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
    
    
def constrain_T(ctrl: mue_ctrl.Control, target):
    dm  = ctrl.decompose_matrix_sum()
    dm.otx.connectTo(target.tx)
    dm.oty.connectTo(target.ty)
    dm.otz.connectTo(target.tz)