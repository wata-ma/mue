from maya import cmds

import mue_maya_scripts.riggimmicks.aim as mue_aim
from . import controls as mue_clavicle_ctrls
from ... import control_shape
from .. import settings_attr

def main(target_root, target_end, target_parent, naming):
    if naming.is_left(target_root.name()):
        module_name = "left_" + "clavicle"
    elif naming.is_right(target_root.name()):
        module_name = "right_" + "clavicle"
    else:
        module_name = "clavicle"
    
    ctrl_root, ctrl_end = mue_clavicle_ctrls.create(target_root, target_end, target_parent)
    root_shape_name = "cuboid_flat"
    end_shape_name = "cuboid_tall"
    root_shape, end_shape = mue_clavicle_ctrls.apply_curves(ctrl_root, ctrl_end, naming, root_shape_name, end_shape_name)
    cmds.matchTransform(ctrl_end.offset, target_root, rotation=True)
    cmds.makeIdentity(ctrl_end.offset, apply=True)
    ctrl_end.addAttr(longName="twist", attributeType="double", defaultValue=0.0, keyable=True)
    mue_aim.build(ctrl_root, ctrl_end, target_root, target_parent, ctrl_end.twist)
    
    root_shape_scale = control_shape.get_scale(root_shape, root_shape_name)

    settings_attr.build_add_control_attr(
        target_root,
        ctrl_root,
        module_name,
        target_parent,
        root_shape_name,
        root_shape_scale,
        [0, 0, 0]
    )
    