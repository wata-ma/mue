import maya.cmds as cmds

from ...dependencies import cymel as cm

from . import sdk_node, aux_joint
from ...rigutils.sdk import settings as sdk_settings
from ...constants import XYZ

def build(
    driver_node,
    driver_axis: XYZ,
    twist_axis: XYZ,
    aux_name: str,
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

    return sdk_node.add(
        driver_node=driver_node,
        driven_node=sdk_ctrl.dst,
        driver_type=sdk_settings.DriverType.ONE_AXIS_ROT,
        driver_rot_axis=driver_axis,
        driver_twist_axis=twist_axis,
        s=driven_s,
        r=driven_r,
        t=driven_t
    )
