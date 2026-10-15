import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from ...rigutils import naming as mue_naming
from ...rigutils import transform as mue_transform
from ... import control as mue_ctrl
from ... import control_shape as ctrl_shape


def create(targets, target_parent):
    return mue_ctrl.create_controller_chain(targets, "_ctrl", target_parent)

def create_sdk_driver_control(target_chain_root, target_parent):
    if mue_naming.is_left(target_chain_root.name()):
        target_name = "left_hand_sdk_driver"

    elif mue_naming.is_right(target_chain_root.name()):
        target_name = "right_hand_sdk_driver"

    else:
        target_name = "hand_sdk_driver"

    sdk_driver_target = cm.O(cmds.createNode("transform", name=target_name))
    cmds.matchTransform(sdk_driver_target, target_parent ,position=True, rotation=True)
    sdk_driver_ctrl =  mue_ctrl.Control.createNode(sdk_driver_target, "_ctrl", target_parent)
    cmds.delete(sdk_driver_target)
    ctrl_shape.apply_to_control(sdk_driver_ctrl, "square", scale=(8, 8, 8), offset=(20, 0, 0))

    return sdk_driver_ctrl


def create_sdk(targets_sdk, setup_grp):
    
    return mue_ctrl.create_controller_chain(targets_sdk, "_ctrl", setup_grp)


def apply_curves(controller_chain, curve_name="cuboid_tall"):
    scale_values = []
    scale_multiplier = 0.8 * 1/2
    for ctrl_pairs in pairNextToEachOther(controller_chain):
        dist_up = mue_transform.get_distance(ctrl_pairs[0], ctrl_pairs[1])
        scale_value = dist_up * scale_multiplier
        scale_values.append(scale_value)
    shapes = []
    for scale_value, ctrl in zip(scale_values, controller_chain):
        shape = ctrl_shape.apply_to_control(ctrl, curve_name, (scale_value, scale_value, scale_value))
        shapes.append(shape)
    shape = ctrl_shape.apply_to_control(controller_chain[-1], curve_name, (scale_values[-1], scale_values[-1], scale_values[-1]))
    shapes.append(shape)
    return shapes


def pairNextToEachOther(list: list):
    """
    list = [elem01, elem02, ..., elem09, elemTip]

    result = [
        [elem01, elem02],
        [elem02, elem03],
        ...
        [elem09, elemTip]
    ]
    """
    result = []
    for i, elem in enumerate(list):
        try:
            result.append([elem, list[i+1]])
        except:
            pass
    return result