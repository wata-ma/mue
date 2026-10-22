import maya.cmds as cmds

from ...dependencies import cymel as cm

from . import settings as add_ctrl_settings
from .. import utils as rig_module_utils

from ... import control as mue_ctrl
from ... import control_shape as ctrl_shape
from ...rigutils import hierarchy, rig_skeleton, attribute
from ...rigutils import naming as mue_naming
from ...validator import influence_skeleton as inf_sk_validator

def attr_out_scale_mat_target_parent(parent_target) -> cm.Plug:
    compose_scale_mat = cm.O(cmds.createNode("composeMatrix", name=parent_target.name() + "_composeScaleMatrix_cm"))
    parent_target.scale.connectTo(compose_scale_mat.inputScale)
    return compose_scale_mat.outputMatrix


def main(
    module_name,
    inf,
    inf_parent,
    shape_size=(1, 1, 1),
    shape_name: ctrl_shape.CurveNameBase = ctrl_shape.CurveName.CUBE
):

    inf_root = rig_skeleton.validate_root_built(inf)
    inf_sk_validator.validate_ssc([inf], inf_root)
    inf_sk_validator.validate([inf], inf_root)
    target = rig_skeleton.prepare_rig_joint(inf)    
    parent_target = rig_skeleton.get_or_create_rig_joint(inf_parent)

    ctrl_ = mue_ctrl.Control.createNode(
        target.name() + "_ctrl",
        target.worldMatrix.get(),
        parent_target
    )
    ctrl_shape.apply_to_control(ctrl_, shape_name.value, scale=shape_size)
    constrain_S(ctrl_, target, parent_target)
    constrain_R(ctrl_, target, attr_out_scale_mat_target_parent(parent_target))
    constrain_T(ctrl_, target)

    attribute.connect_transform_SRT(target, inf)

    if mue_naming.is_left(target.name()):
        module_name = "left_" + module_name
    elif mue_naming.is_right(target.name()):
        module_name = "right_" + module_name    

    settings = add_ctrl_settings.Settings()
    parent_module_target = hierarchy.find_parent_with_attr(
        target.name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    settings.set_data(
        module_target=target,
        rig_module="addControl",
        module_name=module_name,
        control = ctrl_.name(),
        parent_control=parent_control,
        target = target.name(),
        parent_target=parent_target,
        end_control=ctrl_.name(),
        control_shape_name=shape_name.value)
    
    child_targets = hierarchy.find_children_with_attr(
        target.name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, ctrl_.name())


def constrain_S(ctrl, target, parent_target):
    ctrl.sx.connectTo(target.sx)
    ctrl.sy.connectTo(target.sy)
    ctrl.sz.connectTo(target.sz)


def constrain_R(ctrl, target, attr_out_compose_mat_inv_parent_target_scale=None):
    mm = cm.O(cmds.createNode("multMatrix", name=ctrl.name() + "_constrainR_mm"))
    ctrl.matrixSum.connectTo(mm.matrixIn[0])

    target_jo_inv = cm.E(target.jointOrient.get()).asM().inverse()    
    if attr_out_compose_mat_inv_parent_target_scale:
        attr_out_compose_mat_inv_parent_target_scale.connectTo(mm.matrixIn[1])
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
