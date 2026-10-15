import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from . import settings as arm_settings
from ... import control_shape


def create(target, scene_axis_is_y, parent_module):
    settings = arm_settings.Settings()
    shape_name = settings.get_fk_control_shape_name(target)
    controls = settings.get_fk_controls(target).split(",")
    control_shape_list = [cmds.listRelatives(ctrl, children=True, shapes=True)[0]
        for ctrl in controls]
    control_shape_size = [control_shape.get_scale(cm.O(control_shape_), shape_name)
        for control_shape_ in control_shape_list]
    control_shape_offset = [control_shape.get_offset(cm.O(control_shape_))
        for control_shape_ in control_shape_list]
    if scene_axis_is_y:
        if "_y" in shape_name:
            shape_name = shape_name.replace("_y", "_z")
    data = settings.get_data(target)
    data[settings.fk_control_shape_name] = shape_name
    data["fk_control_shape_offset"] = control_shape_offset
    data["fk_control_shape_size"] = control_shape_size
    data["fk_control_shape_rgb"] = control_shape.get_rgb(control_shape_list[0])
    data["create_dummy_space"] = parent_module == "clavicle"
    data["parent_target"] = target.plug(settings.parent_target).get()
    return data