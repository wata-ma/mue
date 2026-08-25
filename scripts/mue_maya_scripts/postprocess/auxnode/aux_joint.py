import maya.cmds as cmds

import cymel.main as cm

from . import settings as aux_settings
from ...rigutils.sdk import settings as sdk_settings


def create(
    name,
    parent,
    create_helper_node,
    twist,
    driver_type: sdk_settings.DriverType,
    driver_node):
    aux_jnt = cm.nt.Joint(name=name)
    aux_jnt_offset = cm.nt.Joint(name=name + "_offset")
    aux_jnt.setParent(aux_jnt_offset)
    aux_jnt_offset.setParent(parent)
    cmds.makeIdentity(aux_jnt_offset)

    is_right = "R_" in aux_jnt.name()
    if is_right:
        if cmds.objExists(aux_jnt.name().replace("R_", "L_")):
            offset_opp = aux_jnt_offset.name().replace("R_", "L_")
            x, y, z = cmds.xform(offset_opp, q=True, ws=True, t=True)
            cmds.xform(aux_jnt_offset, ws=True, t=(-x, y, z))
        else:
            aux_jnt_offset.t.set((0, 0, 0))

    else:
        aux_jnt_offset.t.set((0, 0, 0))

    aux_jnt_offset.jo.set((0, 0, 0))
    
    aux_settings_ = aux_settings.Settings()
    aux_settings_.add_attr(aux_jnt)
    aux_settings_.set_attr(
        aux_jnt,
        create_helper_node,
        twist,
        driver_type,
        driver_node,
        parent
        )
    
    return aux_jnt