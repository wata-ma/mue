import maya.cmds as cmds

from ...dependencies import cymel as cm

from . import sdk_node, aux_joint
from ...constants import XYZ
from ...rigutils.sdk import settings as sdk_settings


def build(
    driver_node,
    driver_axis: XYZ,
    twist_axis: XYZ,
    aux_name,
    parent,
    driven_s,
    driven_r,
    driven_t
):
    sdk_node.validate_driver_node(driver_node)
    if not any((driven_s, driven_r, driven_t)):
        raise ValueError("Select at least one driven attribute.")

    if cmds.objExists(aux_name):
        aux = cm.O(aux_name)
        sdk_ctrl = cm.O(aux_name + "_sdk_ctrl")
    else:
        aux = aux_joint.create(aux_name, driver_node, parent)
        sdk_ctrl = aux_joint.apply_sdk_control(aux, cm.O(aux_name+"_offset"), parent)


    sdk_nodes = sdk_node.add(
        driver_node=driver_node,
        driven_node=sdk_ctrl.dst,
        driver_type=sdk_settings.DriverType.THREE_AXIS_ROT,
        driver_rot_axis=driver_axis,
        driver_twist_axis=twist_axis,
        s=driven_s,
        r=driven_r,
        t=driven_t
    )
    if parent.hasAttr("helperNode"):
        if parent.driverType.get() == "threeAxisRot":
            if parent.twist.get():
                bend_mode = 0
            if not parent.twist.get():
                bend_mode = 1
        else:
            bend_mode = 0
    else:
        bend_mode = 0
    for sdk_node_ in sdk_nodes:
        nodes = cmds.listConnections(
            f"{sdk_node_}.inputT",
            source=True,
            destination=False,
            type="mue_bendDriver",
            skipConversionNodes=True
        ) or []
        if nodes:
            cm.O(nodes[0]).bendMode.set(bend_mode)
