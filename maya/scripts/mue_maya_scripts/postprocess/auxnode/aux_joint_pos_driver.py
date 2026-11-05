import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from . import aux_joint
from .. import helper_node
from ...rigutils.sdk import main as sdk
from ...rigutils.sdk import settings as sdk_settings


def build(
    driver_node,
    driver_rx,
    driver_ry,
    driver_rz,
    aux_name,
    parent,
    create_helper_node,
    driven_s,
    driven_r,
    driven_t):

    # TODO: raise error if helper node already exists and create helper node box is checked.
    if create_helper_node:
        parent = helper_node.build_half_bend_joint_if_not_exists(
            driver_node,
            parent,
            False)        

    if cmds.objExists(aux_name):
        aux = cm.O(aux_name)
        sdk_ctrl = cm.O(aux_name + "_sdk_ctrl")
    else:
        aux = aux_joint.create(aux_name, parent)
        sdk_ctrl = aux_joint.apply_sdk_control(aux, cm.O(aux_name+"_offset"), parent)

    if driver_rx:
        driver_attr = driver_node.tx
    elif driver_ry:
        driver_attr = driver_node.ty
    elif driver_rz:
        driver_attr = driver_node.tz

    sdk_driver = sdk.initialize_sdk(
        driver_attr,
        sdk_ctrl.dst,
        sdk_settings.DriverType.POSITION,
        driven_s,
        driven_r,
        driven_t
    )
    return sdk_driver