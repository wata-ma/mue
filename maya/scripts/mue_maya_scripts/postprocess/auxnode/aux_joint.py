import maya.cmds as cmds

from ...dependencies import cymel as cm

from ...rigutils import naming


def create(
    name,
    parent
):
    aux_jnt = cm.nt.Joint(name=name)
    aux_jnt_offset = cm.nt.Joint(name=name + "_offset")
    aux_jnt.setParent(aux_jnt_offset)
    aux_jnt_offset.setParent(parent)
    cmds.makeIdentity(aux_jnt_offset)

    if naming.is_right(aux_jnt.name()):
        if cmds.objExists(naming.swap_side(aux_jnt.name())):
            offset_opp = naming.swap_side(aux_jnt.name())
            x, y, z = cmds.xform(offset_opp, q=True, ws=True, t=True)
            cmds.xform(aux_jnt_offset, ws=True, t=(-x, y, z))
        else:
            aux_jnt_offset.t.set((0, 0, 0))

    else:
        aux_jnt_offset.t.set((0, 0, 0))

    aux_jnt_offset.jo.set((0, 0, 0))
    aux_jnt_offset.drawStyle.set(2)
    return aux_jnt