
import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm
from . import settings as add_ctrl_settings


from ... import control_shape



def create(
    target,
    scene_axis_is_y: bool
):
    settings = add_ctrl_settings.Settings()

    control = settings.get_control(target)
    control_shape_ = cmds.listRelatives(control, children=True, shapes=True)[0]
    shape_name = settings.get_control_shape_name(target)    
    control_shape_size = control_shape.get_scale(cm.O(control_shape_), shape_name)
    control_shape_offset = control_shape.get_offset(cm.O(control_shape_))
    if scene_axis_is_y:
        if "_y" in shape_name:
            shape_name = shape_name.replace("_y", "_z")
        elif "_z" in shape_name:
            shape_name = shape_name.replace("_z", "_y")
        x = control_shape_offset[0]
        y = control_shape_offset[1]*-1
        z = control_shape_offset[2]
        control_shape_offset = [x, y, z]
    data = settings.get_data(target)
    data[settings.control_shape_name] = shape_name
    data["control_shape_offset"] = control_shape_offset
    data["control_shape_size"] = control_shape_size
    data["control_shape_rgb"] = control_shape.get_rgb(control_shape_)
    return data
