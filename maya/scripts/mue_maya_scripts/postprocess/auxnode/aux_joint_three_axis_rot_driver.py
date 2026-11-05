import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from . import aux_joint
from .. import helper_node
from ...rigutils.sdk import main as sdk



def build(
    driver_node,
    driver_ry,
    driver_rz,
    aux_name,
    parent,
    create_helper_node,
    twist,
    driven_s,
    driven_r,
    driven_t
):

    # TODO: raise error if helper node already exists and create helper node box is checked.

    sdk_driver = sdk.initialize_bend_driver(driver_node, driver_ry, driver_rz)
    if create_helper_node:
        parent = helper_node.build_half_bend_joint_if_not_exists(driver_node, parent, twist)        

    if cmds.objExists(aux_name):
        aux = cm.O(aux_name)
        sdk_ctrl = cm.O(aux_name + "_sdk_ctrl")
    else:
        aux = aux_joint.create(aux_name, parent)
        sdk_ctrl = aux_joint.apply_sdk_control(aux, cm.O(aux_name+"_offset"), parent)

    if driven_s and not driven_r and not driven_t: 
        sdk.initialize_bend_scale_driven(sdk_driver, sdk_ctrl.dst)
        return
    if driven_r and not driven_s and not driven_t:
        sdk.initialize_bend_rot_driven(sdk_driver, sdk_ctrl.dst)
        return
    if driven_t and not driven_s and not driven_r:
        sdk.initialize_bend_pos_driven(sdk_driver, sdk_ctrl.dst)
        return