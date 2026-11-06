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
    driven_s,
    driven_r,
    driven_t
):
    if not any((driven_s, driven_r, driven_t)):
        raise ValueError("Select at least one driven attribute.")

    sdk_driver = sdk.initialize_bend_driver(driver_node, driver_ry, driver_rz)      

    if cmds.objExists(aux_name):
        aux = cm.O(aux_name)
        sdk_ctrl = cm.O(aux_name + "_sdk_ctrl")
    else:
        aux = aux_joint.create(aux_name, parent)
        sdk_ctrl = aux_joint.apply_sdk_control(aux, cm.O(aux_name+"_offset"), parent)

    sdk_nodes = []

    if driven_t:
        sdk_nodes.append(
            sdk.initialize_bend_pos_driven(
                sdk_driver,
                sdk_ctrl.dst
            )
        )

    if driven_r:
        sdk_nodes.append(
            sdk.initialize_bend_rot_driven(
                sdk_driver,
                sdk_ctrl.dst
            )
        )

    if driven_s:
        sdk_nodes.append(
            sdk.initialize_bend_scale_driven(
                sdk_driver,
                sdk_ctrl.dst
            )
        )

    return sdk_nodes[0] if len(sdk_nodes) == 1 else sdk_nodes
