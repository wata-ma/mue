import maya.cmds as cmds

from ...dependencies import cymel as cm

from ... import control, control_shape
from ...rigutils import naming


def create(
    name,
    parent
):
    aux_jnt = cm.nt.Joint(name=name)
    aux_jnt_offset = cm.nt.Joint(name=name + "_offset")
    aux_jnt_dst = cm.nt.Joint(name=name + "_dst")
    aux_jnt.setParent(aux_jnt_dst)
    aux_jnt_dst.setParent(aux_jnt_offset)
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


def apply_sdk_control(
    aux_jnt,
    aux_jnt_offset,
    aux_jnt_parent
):
    sdk_grp = _get_or_create_sdk_grp()
    sdk_space = cm.O(cmds.createNode("transform", name=aux_jnt.name() + "_sdk_space"))
    cmds.matchTransform(sdk_space, aux_jnt_parent, pos=True, rot=True)
    cmds.parent(sdk_space, sdk_grp)
    sdk_ctrl = control.Control.createNode(
        name=aux_jnt.name() + "_sdk_ctrl",
        world_matrix=aux_jnt.wm.get(),
        parent=sdk_space
    )
    control_shape.apply_to_control(
        sdk_ctrl,
        "cube",
        sdk=True
    )
    loc = cmds.spaceLocator()
    loc_shape = cmds.listRelatives(loc, shapes=True)[0]
    cmds.parent(loc_shape, sdk_ctrl.offset, shape=True, relative=True)
    cmds.delete(loc)
    control_shape.set_shapes_color(control_shape.OverrideColor.PURPLE, cm.O(loc_shape))

    sdk_ctrl.tx.connectTo(aux_jnt.tx)
    sdk_ctrl.ty.connectTo(aux_jnt.ty)
    sdk_ctrl.tz.connectTo(aux_jnt.tz)

    sdk_ctrl.rx.connectTo(aux_jnt.rx)
    sdk_ctrl.ry.connectTo(aux_jnt.ry)
    sdk_ctrl.rz.connectTo(aux_jnt.rz)

    sdk_ctrl.sx.connectTo(aux_jnt.sx)
    sdk_ctrl.sy.connectTo(aux_jnt.sy)
    sdk_ctrl.sz.connectTo(aux_jnt.sz)

    sdk_ctrl.offset.tx.connectTo(aux_jnt_offset.tx)
    sdk_ctrl.offset.ty.connectTo(aux_jnt_offset.ty)
    sdk_ctrl.offset.tz.connectTo(aux_jnt_offset.tz)

    sdk_ctrl.offset.rx.connectTo(aux_jnt_offset.rx)
    sdk_ctrl.offset.ry.connectTo(aux_jnt_offset.ry)
    sdk_ctrl.offset.rz.connectTo(aux_jnt_offset.rz)

    sdk_ctrl.offset.sx.connectTo(aux_jnt_offset.sx)
    sdk_ctrl.offset.sy.connectTo(aux_jnt_offset.sy)
    sdk_ctrl.offset.sz.connectTo(aux_jnt_offset.sz)
    return sdk_ctrl


def _get_or_create_sdk_grp():
    nodes = cmds.ls(type="transform")
    for node in nodes:
        if cmds.attributeQuery("sdkGrp", node=node, exists=True):
            return cm.O(node)

    sdk_grp = cm.O(cmds.createNode("transform", name="sdk"))
    sdk_grp.addAttr(longName="sdkGrp", type="message")
    return sdk_grp
