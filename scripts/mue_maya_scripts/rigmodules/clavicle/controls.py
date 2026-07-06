from maya import cmds

import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.control_shape as mue_ctrl_shape
import mue_maya_scripts.utils.transform as mue_transform


def create(target_root, target_end, target_parent):
    ctrl_root = mue_ctrl.Control.createNode(target_root.name() + "_ctrl", target_root, target_parent)
    ctrl_end = mue_ctrl.Control.createNode(target_root.name() + "_end_ctrl", target_end, target_parent)
    cmds.matchTransform(ctrl_end.offset, target_root, rotation=True)
    cmds.makeIdentity(ctrl_end.offset, apply=True)
    ctrl_end.addAttr(longName="twist", attributeType="double", defaultValue=0.0, keyable=True)
    return ctrl_root, ctrl_end


def apply_curves(ctrl_root, ctrl_end):
    scale_multiplier = 0.8 * 1/2
    dist_up = mue_transform.get_distance(ctrl_root, ctrl_end)
    scale_value = dist_up * scale_multiplier
    mue_ctrl_shape.apply_to_control(ctrl_root, "cuboid_tall", (scale_value, scale_value, scale_value), False)
    mue_ctrl_shape.apply_to_control(ctrl_end, "cuboid_flat", (scale_value, scale_value, scale_value), False)