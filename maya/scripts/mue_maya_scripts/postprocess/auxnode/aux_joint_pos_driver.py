import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from . import sdk_node, aux_joint
from ...rigutils.sdk import main as sdk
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
    driven_t
):
    sdk_node.validate_driver_node(driver_node)
    if cmds.objExists(aux_name):
        aux = cm.O(aux_name)
        sdk_ctrl = cm.O(aux_name + "_sdk_ctrl")
    else:
        aux = aux_joint.create(aux_name, driver_node, parent)
        sdk_ctrl = aux_joint.apply_sdk_control(aux, cm.O(aux_name+"_offset"), parent)

    axis = (
        "x" if driver_rx
        else "y" if driver_ry
        else "z" if driver_rz
        else None
    )

    return sdk_node.add(
        driver_node=driver_node,
        driven_node=sdk_ctrl.dst,
        driver_type=sdk_settings.DriverType.POSITION,
        axis=axis,
        s=driven_s,
        r=driven_r,
        t=driven_t
    )
