import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from ..root import settings as root_settings
from ... import control_shape


def create(
    root_rig,
    scene_axis_is_y: bool
):
    settings = root_settings.Settings()
    controls = settings.get_controls(root_rig).split(",")
    control_shape_list = [
        cmds.listRelatives(ctrl, children=True, shapes=True)[0] for ctrl in controls]
    shape_name = settings.get_control_shape_name(root_rig)
    control_shape_size = [
        control_shape.get_scale(cm.O(control_shape_), shape_name)
        for control_shape_ in control_shape_list]
    control_shape_offset = [
        control_shape.get_offset(cm.O(control_shape_))
        for control_shape_ in control_shape_list]

    if scene_axis_is_y:
        if "_y" in shape_name:
            shape_name = shape_name.replace("_y", "_z")
        elif "_z" in shape_name:
            shape_name = shape_name.replace("_z", "_y")
        control_shape_offset = [[offset[0], offset[1]*-1, offset[2]] for offset in control_shape_offset]
    data = settings.get_data(root_rig)
    data[settings.control_shape_name] = shape_name
    data["target"] = root_rig.plug("influenceJoint").get()    # root のターゲットは root_rig で固定。
    data["control_shape_offset"] = control_shape_offset
    data["control_shape_size"] = control_shape_size
    data["control_shape_rgb"] = control_shape.get_rgb(control_shape_list[0])
    return data