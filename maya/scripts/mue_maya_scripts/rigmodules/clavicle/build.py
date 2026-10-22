import maya.cmds as cmds

from ...dependencies import cymel as cm

from . import settings as clavicle_settings
from . import controls as clavicle_controls
from .. import utils as rig_module_utils
from ...validator import influence_skeleton as inf_sk_validator
from ...rigutils import hierarchy, rig_skeleton, naming, attribute
from ...riggimmicks import aim, pick_walk


def main(inf_root, inf_end, inf_parent):
    inf_root_ = rig_skeleton.validate_root_built(inf_root)
    inf_sk_validator.validate_ssc([inf_root], inf_root_)
    target_root = rig_skeleton.prepare_rig_joint(inf_root)
    target_end = rig_skeleton.get_or_create_rig_joint(inf_end)
    target_parent = rig_skeleton.get_or_create_rig_joint(inf_parent)
    
    if naming.is_left(target_root.name()):
        module_name = "left_" + "clavicle"
    elif naming.is_right(target_root.name()):
        module_name = "right_" + "clavicle"
    else:
        module_name = "clavicle"
    
    ctrl_root, ctrl_end = clavicle_controls.create(target_root, target_end, target_parent)
    cmds.matchTransform(ctrl_end.offset, target_root, rotation=True)
    cmds.makeIdentity(ctrl_end.offset, apply=True)
    pick_walk.set_pick_walk_chain([ctrl_root, ctrl_end])
    root_shape_name = "ik_effector"
    end_shape_name = "cuboid_flat"
    clavicle_controls.apply_curves(ctrl_root, ctrl_end, root_shape_name, end_shape_name)
    ctrl_end.addAttr(longName="twist", attributeType="double", defaultValue=0.0, keyable=True)
    aim.build(ctrl_root, ctrl_end, target_root, target_parent, ctrl_end.twist)
    ctrl_root.sx.connectTo(target_root.sx)
    ctrl_root.sy.connectTo(target_root.sy)
    ctrl_root.sz.connectTo(target_root.sz)

    clavicle_controls.lock_and_hide_unused_attributes(ctrl_root, ctrl_end)

    attribute.connect_transform_SRT(target_root, inf_root)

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
