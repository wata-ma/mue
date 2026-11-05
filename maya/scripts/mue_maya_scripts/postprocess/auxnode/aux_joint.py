import maya.cmds as cmds

from ...dependencies import cymel as cm

from ... import control, control_shape
from ...rigutils import naming


def create(
    name,
    parent
):
    """
    MEMO:
    driven_node に sdkDriven 属性を追加する必要はない。
    エクスポート時にはジョイントの接続からSDKノードを収集し、
    SDKノードに保存された drivenNode 属性から駆動対象を取得する。
    """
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
    driver_node
):
    sdk_grp = _get_or_create_sdk_grp()
    driver_node_parent = cmds.listRelatives(driver_node, parent=True)[0]
    sdk_parent_space = cm.O(cmds.createNode("joint", name=aux_jnt.name() + "_sdk_parent_space"))
    cmds.matchTransform(sdk_parent_space, driver_node_parent)
    cmds.parent(sdk_parent_space, sdk_grp)
    #cmds.makeIdentity(sdk_parent_space, apply=True)
    

    sdk_space = cm.O(cmds.createNode("joint", name=aux_jnt.name() + "_sdk_space"))
    cmds.matchTransform(sdk_space, aux_jnt, pos=True, rot=True)
    cmds.parent(sdk_space, sdk_parent_space)
    cmds.makeIdentity(sdk_space, apply=True)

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

    mm = cm.O(cmds.createNode("multMatrix"))
    sdk_ctrl.m.connectTo(mm.i[0])
    sdk_ctrl.dst.m.connectTo(mm.i[1])
    #aux_jnt_offset.im.connectTo(mm.i[2])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.o.connectTo(dm.inputMatrix)
    dm.otx.connectTo(aux_jnt.tx)
    dm.oty.connectTo(aux_jnt.ty)
    dm.otz.connectTo(aux_jnt.tz)

    dm.orx.connectTo(aux_jnt.rx)
    dm.ory.connectTo(aux_jnt.ry)
    dm.orz.connectTo(aux_jnt.rz)

    dm.osx.connectTo(aux_jnt.sx)
    dm.osy.connectTo(aux_jnt.sy)
    dm.osz.connectTo(aux_jnt.sz)

    sdk_ctrl.offset.tx.connectTo(aux_jnt_offset.tx)
    sdk_ctrl.offset.ty.connectTo(aux_jnt_offset.ty)
    sdk_ctrl.offset.tz.connectTo(aux_jnt_offset.tz)

    sdk_ctrl.offset.rx.connectTo(aux_jnt_offset.rx)
    sdk_ctrl.offset.ry.connectTo(aux_jnt_offset.ry)
    sdk_ctrl.offset.rz.connectTo(aux_jnt_offset.rz)

    sdk_ctrl.offset.sx.connectTo(aux_jnt_offset.sx)
    sdk_ctrl.offset.sy.connectTo(aux_jnt_offset.sy)
    sdk_ctrl.offset.sz.connectTo(aux_jnt_offset.sz)


    driver_node.tx.connectTo(sdk_space.tx)
    driver_node.ty.connectTo(sdk_space.ty)
    driver_node.tz.connectTo(sdk_space.tz)

    driver_node.rx.connectTo(sdk_space.rx)
    driver_node.ry.connectTo(sdk_space.ry)
    driver_node.rz.connectTo(sdk_space.rz)

    driver_node.sx.connectTo(sdk_space.sx)
    driver_node.sy.connectTo(sdk_space.sy)
    driver_node.sz.connectTo(sdk_space.sz)
    return sdk_ctrl


def _get_or_create_sdk_grp():
    nodes = cmds.ls(type="transform")
    for node in nodes:
        if cmds.attributeQuery("sdkGrp", node=node, exists=True):
            return cm.O(node)

    sdk_grp = cm.O(cmds.createNode("transform", name="sdk"))
    sdk_grp.addAttr(longName="sdkGrp", type="message")
    return sdk_grp
