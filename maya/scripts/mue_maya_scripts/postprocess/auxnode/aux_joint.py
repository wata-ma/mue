import maya.cmds as cmds

from ...dependencies import cymel as cm

from ... import control, control_shape
from ...rigutils import naming, joint


def create(
    name,
    driver_node,
    parent
):
    """
    MEMO:
    1つのDriven Nodeに複数のSDKノードが接続される場合があるため、
    SDKの設定情報はDriven Nodeではなく、各SDKノードに保持する。
    """
    aux_jnt = cm.nt.Joint(name=name)
    aux_jnt_offset = cm.nt.Joint(name=name + "_offset")
    cmds.parent(aux_jnt, aux_jnt_offset)
    cmds.parent(aux_jnt_offset, parent)
    cmds.matchTransform(aux_jnt_offset, driver_node, pos=True, rot=True)
    cmds.makeIdentity(aux_jnt_offset, apply=True)

    if naming.is_right(aux_jnt.name()):
        if cmds.objExists(naming.swap_side(aux_jnt.name())):
            opp_aux_jnt = cm.O(naming.swap_side(aux_jnt.name()))
            mirrored_mat = opp_aux_jnt.worldMatrix.get().mirror()
            aux_jnt.setT(mirrored_mat.asT(), ws=True)
            aux_jnt.setQ(mirrored_mat.asQ(), ws=True)

    else:
        pass

    aux_jnt_offset.drawStyle.set(2)
    joint.set_label(aux_jnt.name())
    return aux_jnt


def apply_sdk_control(
    aux_jnt,
    aux_jnt_offset,
    parent
):
    sdk_grp = _get_or_create_sdk_grp()
    aux_jnt_parent_parent = cmds.listRelatives(parent, parent=True) or []

    sdk_parent_space = cm.O(cmds.createNode(
        "joint",
        name=aux_jnt.name() + "_sdk_parent_space"
    ))
    if aux_jnt_parent_parent:
        aux_jnt_parent_parent = cm.O(aux_jnt_parent_parent[0])
        cmds.matchTransform(sdk_parent_space, aux_jnt_parent_parent)

    sdk_root_space = cm.O(cmds.createNode(
        "joint",
        name=aux_jnt.name() + "_sdk_root_space"
    ))
    aux_jnt_root_space = cmds.listRelatives(aux_jnt_parent_parent, parent=True) or []
    if aux_jnt_root_space:
        aux_jnt_root_space = cm.O(aux_jnt_root_space[0])
        cmds.matchTransform(sdk_root_space, aux_jnt_root_space)

    cmds.parent(sdk_root_space, sdk_grp)
    cmds.makeIdentity(sdk_root_space, apply=True)
    cmds.parent(sdk_parent_space, sdk_root_space)
    cmds.makeIdentity(sdk_parent_space, apply=True)

    sdk_space = cm.O(cmds.createNode("joint", name=aux_jnt.name() + "_sdk_space"))
    cmds.matchTransform(sdk_space, parent)
    cmds.parent(sdk_space, sdk_parent_space)
    cmds.makeIdentity(sdk_space, apply=True)

    parent.tx.connectTo(sdk_space.tx)
    parent.ty.connectTo(sdk_space.ty)
    parent.tz.connectTo(sdk_space.tz)
    parent.rx.connectTo(sdk_space.rx)
    parent.ry.connectTo(sdk_space.ry)
    parent.rz.connectTo(sdk_space.rz)
    parent.sx.connectTo(sdk_space.sx)
    parent.sy.connectTo(sdk_space.sy)
    parent.sz.connectTo(sdk_space.sz)

    if aux_jnt_parent_parent:
        aux_jnt_parent_parent.tx.connectTo(sdk_parent_space.tx)
        aux_jnt_parent_parent.ty.connectTo(sdk_parent_space.ty)
        aux_jnt_parent_parent.tz.connectTo(sdk_parent_space.tz)
        aux_jnt_parent_parent.rx.connectTo(sdk_parent_space.rx)
        aux_jnt_parent_parent.ry.connectTo(sdk_parent_space.ry)
        aux_jnt_parent_parent.rz.connectTo(sdk_parent_space.rz)
        aux_jnt_parent_parent.sx.connectTo(sdk_parent_space.sx)
        aux_jnt_parent_parent.sy.connectTo(sdk_parent_space.sy)
        aux_jnt_parent_parent.sz.connectTo(sdk_parent_space.sz)

    sdk_ctrl = control.Control.createNode(
        name=aux_jnt.name() + "_sdk_ctrl",
        world_matrix=aux_jnt.wm.get(),
        parent=sdk_space
    )

    if naming.is_right(sdk_ctrl.name()):
        if cmds.objExists(naming.swap_side(sdk_ctrl.name())):
            opp_sdk_ctrl = control.Control(naming.swap_side(sdk_ctrl.name()))
            mirrored_mat = opp_sdk_ctrl.worldMatrix.get().mirror()
            sdk_ctrl.setQ(mirrored_mat.asQ(), ws=True)
            sdk_ctrl.offset.r.set(sdk_ctrl.offset.jointOrient.get())
            sdk_ctrl.offset.jointOrient.set((0, 0, 0))
            # sdk_ctrl.offset.rotateに値を入れてsdk_ctrlの初期値を決めるため、
            # sdk_ctrl.offsetにはjointOrientではなく、rotateに値を入れる。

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

    return sdk_ctrl


def _get_or_create_sdk_grp():
    nodes = cmds.ls(type="transform")
    for node in nodes:
        if cmds.attributeQuery("sdkGrp", node=node, exists=True):
            return cm.O(node)

    sdk_grp = cm.O(cmds.createNode("transform", name="sdk"))
    sdk_grp.addAttr(longName="sdkGrp", type="message")
    return sdk_grp
