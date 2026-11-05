import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from . import aux_joint, sdk_node
from ...rigutils.sdk import settings as sdk_settings


def build(
    driver_node,
    driver_rx,
    driver_ry,
    driver_rz,
    aux_name,
    parent,
    driven_s,
    driven_r,
    driven_t,
):
    """新規SDKコントローラを作成し、最初のSDKノードを設定する。"""
    sdk_node.validate_driver_node(driver_node)
    if cmds.objExists(aux_name) or cmds.objExists(aux_name + "_sdk_ctrl"):
        raise ValueError(
            f'SDK controller "{aux_name}" already exists. '
            "Use the SDK Editor to add an SDK node."
        )

    aux = aux_joint.create(aux_name, parent)
    sdk_ctrl = aux_joint.apply_sdk_control(
        aux, cm.O(aux_name + "_offset"), parent
    )
    driven_attr = "s" if driven_s else "r" if driven_r else "t"
    axis = "x" if driver_rx else "y" if driver_ry else "z"
    return sdk_node.add_sdk_node(
        driver_node,
        sdk_ctrl.dst,
        sdk_settings.DriverType.POSITION,
        axis,
        driven_attr,
    )
