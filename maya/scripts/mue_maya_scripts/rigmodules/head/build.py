import maya.cmds as cmds

from ...dependencies import cymel as cm

from . import settings as add_ctrl_settings
from .. import utils as rig_module_utils

from ... import control as mue_ctrl
from ... import control_shape as ctrl_shape
from ...rigutils import hierarchy, rig_skeleton, attribute
from ...rigutils import naming as mue_naming
from ...riggimmicks import constraint
from ...validator import influence_skeleton as inf_sk_validator


RIG_MODULE = "head"

def main(
    inf,
    inf_parent,
):

    inf_root = rig_skeleton.validate_root_built(inf)
    inf_sk_validator.validate_ssc([inf], inf_root)
    inf_sk_validator.validate([inf], inf_root)

    target = rig_skeleton.prepare_rig_joint(inf)
    parent_target = rig_skeleton.get_or_create_rig_joint(inf_parent)

    if mue_naming.is_left(target.name()):
        module_name = "left_" + RIG_MODULE
    elif mue_naming.is_right(target.name()):
        module_name = "right_" + RIG_MODULE
    else:
        module_name = RIG_MODULE

    ctrl_ = mue_ctrl.Control.createNode(
        target.name() + "_ctrl",
        target.worldMatrix.get(),
        parent_target
    )
    shape_name = "octagon"
    ctrl_shape.apply_to_control(ctrl_, shape_name, scale=(20, 20, 20), position=(30, 0, 0))
    build_uniform_scale(ctrl_, target)
    constraint.constrain_R(ctrl_, target, constraint.attr_out_scale_mat_target_parent(parent_target))
    constraint.constrain_T(ctrl_, target)

    attribute.connect_transform_SRT(target, inf)


    settings = add_ctrl_settings.Settings()
    parent_module_target = hierarchy.find_parent_with_attr(
        target.name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    settings.set_data(
        module_target=target,
        rig_module=RIG_MODULE,
        module_name=module_name,
        control = ctrl_.name(),
        parent_control=parent_control,
        target = target.name(),
        parent_target=parent_target,
        end_control=ctrl_.name(),
        control_shape_name=shape_name
    )
    
    child_targets = hierarchy.find_children_with_attr(
        target.name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, ctrl_.name())


def build_uniform_scale(ctrl, target):
    ctrl.addAttr("uniformScale", type="double", defaultValue=1, minValue=0, keyable=True)
    ctrl.uniformScale.connectTo(ctrl.sx)
    ctrl.uniformScale.connectTo(ctrl.sy)
    ctrl.uniformScale.connectTo(ctrl.sz)
    ctrl.sx.connectTo(target.sx)
    ctrl.sy.connectTo(target.sy)
    ctrl.sz.connectTo(target.sz)
    ctrl.s.lock()
    ctrl.sx.setKeyable(False)
    ctrl.sy.setKeyable(False)
    ctrl.sz.setKeyable(False)
