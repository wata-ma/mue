import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from . import settings as clavicle_settings
from ... import control_shape


def create(module_target, scene_axis_is_y):
    settings = clavicle_settings.Settings()
    shape_names = settings.get_control_shape_names(module_target)
    controls = settings.get_controls(module_target)
    control_shape_list = [
        cmds.listRelatives(ctrl, children=True, shapes=True)[0] for ctrl in controls]
    control_shape_size = [
        control_shape.get_scale(cm.O(control_shape_), shape_name) for control_shape_, shape_name in zip(control_shape_list, shape_names)]
    control_shape_offset = [control_shape.get_offset(cm.O(control_shape_)) for control_shape_ in control_shape_list]
    if scene_axis_is_y:
        shape_names = [
            shape_name.replace("_y", "_z") for shape_name in shape_names]
    data = settings.get_data(module_target)
    data["controlShapeName"] = shape_names[0]
    data["endControlShapeName"] = shape_names[1]
    data["control_shape_offset"] = control_shape_offset
    data["control_shape_size"] = control_shape_size
    data["control_shape_rgb"] = control_shape.get_rgb(control_shape_list[0])
    return data