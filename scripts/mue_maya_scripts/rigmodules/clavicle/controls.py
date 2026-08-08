from maya import cmds

import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.control_shape as ctrl_shape
import mue_maya_scripts.rigutils.transform as mue_transform


def create(target_root, target_end, target_parent):
    ctrl_root = mue_ctrl.Control.createNode(target_root, "_ctrl", target_parent)
    ctrl_end = mue_ctrl.Control.createNode(target_end, "_end_ctrl", target_parent)
    return ctrl_root, ctrl_end


def apply_curves(ctrl_root, ctrl_end, naming, root_shape_name, end_shape_name):
    scale_multiplier = 0.8
    dist_up = mue_transform.get_distance(ctrl_root, ctrl_end)
    scale_value = dist_up * scale_multiplier
    root_shape = ctrl_shape.apply_to_control(ctrl_root, root_shape_name, naming, (scale_value, scale_value, scale_value))
    end_shape = ctrl_shape.apply_to_control(ctrl_end, end_shape_name, naming, (scale_value, scale_value, scale_value))
    return root_shape, end_shape