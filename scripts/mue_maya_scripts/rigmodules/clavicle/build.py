import maya.cmds as cmds

import cymel.main as cm

from . import settings as clavicle_settings
from . import controls as mue_clavicle_ctrls
from .. import utils as rig_module_utils
from ...rigutils import hierarchy, rig_skeleton
from ...rigutils import naming as mue_naming
from ...riggimmicks import aim as mue_aim


def main(inf_root, inf_end, inf_parent):
    target_root = rig_skeleton.prepare_rig_joint(inf_root)
    target_end = rig_skeleton.get_or_create_rig_joint(inf_end)
    target_parent = rig_skeleton.get_or_create_rig_joint(inf_parent)
    
    if mue_naming.is_left(target_root.name()):
        module_name = "left_" + "clavicle"
    elif mue_naming.is_right(target_root.name()):
        module_name = "right_" + "clavicle"
    else:
        module_name = "clavicle"
    
    ctrl_root, ctrl_end = mue_clavicle_ctrls.create(target_root, target_end, target_parent)
    root_shape_name = "ik_effector"
    end_shape_name = "cuboid_flat"
    mue_clavicle_ctrls.apply_curves(ctrl_root, ctrl_end, root_shape_name, end_shape_name)
    cmds.matchTransform(ctrl_end.offset, target_root, rotation=True)
    cmds.makeIdentity(ctrl_end.offset, apply=True)
    ctrl_end.addAttr(longName="twist", attributeType="double", defaultValue=0.0, keyable=True)
    mue_aim.build(ctrl_root, ctrl_end, target_root, target_parent, ctrl_end.twist)
    ctrl_root.sx.connectTo(target_root.sx)
    ctrl_root.sy.connectTo(target_root.sy)
    ctrl_root.sz.connectTo(target_root.sz)

    mue_clavicle_ctrls.lock_and_hide_unused_attributes(ctrl_root, ctrl_end)
    settings = clavicle_settings.Settings()
    parent_module_target = hierarchy.find_parent_with_attr(target_root.name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    settings.set_data(
        module_target=target_root,
        
        rig_module="clavicle",
        module_name=module_name,
        parent_control=parent_control,
        parent_target=target_parent,        


        target = target_root.name(),                
        control = [ctrl_root.name(), ctrl_end.name()],
        control_shape_name=root_shape_name,

        end_target=target_end,
        end_control=ctrl_root.name(),
        end_control_shape_name=end_shape_name)

    child_targets = hierarchy.find_children_with_attr(target_root.name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, ctrl_root.name())