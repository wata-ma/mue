import maya.cmds as cmds

from ....dependencies import cymel as cm

from . import control as eyeball_control
from .. import settings as eyeball_settings
from ... import utils as rig_module_utils
from .... import control
from ....validator import influence_skeleton as inf_sk_validator
from ....constants import XYZ
from ....rigutils import hierarchy, rig_skeleton, naming, attribute
from ....riggimmicks import aim, pick_walk
from ....rigmodifiers import switch_space


RIG_MODULE = "eyeball"

def main(
    inf_eyeball,
    eyeball_ctrl_parent: control.Control,
    aim_axis: XYZ,
    aim_axis_is_negative: bool
):
    inf_root = rig_skeleton.validate_root_built(inf_eyeball)
    inf_sk_validator.validate_ssc([inf_eyeball], inf_root)
    inf_sk_validator.validate([inf_eyeball], inf_root)
    target_eyeball = rig_skeleton.prepare_rig_joint(inf_eyeball)
    
    if naming.is_left(target_eyeball.name()):
        module_name = "left_" + RIG_MODULE
    elif naming.is_right(target_eyeball.name()):
        module_name = "right_" + RIG_MODULE
    else:
        module_name = RIG_MODULE
    
    ctrl_root, ctrl_end = eyeball_control.create(
        target_eyeball,
        eyeball_ctrl_parent,
        aim_axis,
        aim_axis_is_negative
    )
    pick_walk.set_pick_walk_chain([ctrl_root, ctrl_end])
    if aim_axis == XYZ.X:
        shape_axis_suffix = ""
    if aim_axis == XYZ.Y:
        shape_axis_suffix = "_y"
    if aim_axis == XYZ.Z:
        shape_axis_suffix = "_z"
    root_shape_name = "octagon" + shape_axis_suffix
    end_shape_name = "octagon_z"
    eyeball_control.apply_curves(
        ctrl_root,
        ctrl_end,
        root_shape_name,
        end_shape_name,
        aim_axis,
        aim_axis_is_negative
    )
    ctrl_end.addAttr(longName="twist", attributeType="double", defaultValue=0.0, keyable=True)
    aim.build(ctrl_root, ctrl_end, target_eyeball, eyeball_ctrl_parent, ctrl_end.twist)
    root_ctrl = control.get_root_control(
        eyeball_ctrl_parent
    )
    switch_space.build_space_switch_translation(
        ctrl_end,
        [root_ctrl],
        default_index=1,
    )
    switch_space.build_space_switch_rotation_scale(
        ctrl_end,
        [root_ctrl],
        default_index=1,
    )
    # Constrain scale.
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl_root.s.connectTo(md.input1)
    eyeball_ctrl_parent.s.connectTo(md.input2)
    md.ox.connectTo(target_eyeball.sx)
    md.oy.connectTo(target_eyeball.sy)
    md.oz.connectTo(target_eyeball.sz)

    eyeball_control.lock_and_hide_unused_attributes(ctrl_root, ctrl_end)

    attribute.connect_transform_SRT(target_eyeball, inf_eyeball)

    settings = eyeball_settings.Settings()
    settings.set_data(
        target_eyeball,
        rig_module=RIG_MODULE,
        module_name=module_name,
        controls=[ctrl_root, ctrl_end],
        parent_control=eyeball_ctrl_parent.name(),
        target=target_eyeball,
        parent_target=cmds.listRelatives(target_eyeball, parent=True)[0],
        end_control=ctrl_end,
        control_shape_name=root_shape_name
    )


    child_targets = hierarchy.find_children_with_attr(target_eyeball.name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, ctrl_root.name())
