import maya.cmds as cmds

from ...dependencies import cymel as cm

from ... import control, control_shape
from ...rigutils import joint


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
    aux_jnt.addAttr("postprocess", type="message")
    aux_jnt_offset = cm.nt.Joint(name=name + "_offset")

    cmds.parent(aux_jnt, aux_jnt_offset)
    cmds.parent(aux_jnt_offset, parent)

    cmds.matchTransform(
        aux_jnt_offset,
        driver_node,
        pos=True,
        rot=True
    )

    cmds.makeIdentity(aux_jnt_offset, apply=True)

    aux_jnt_offset.drawStyle.set(2)
    joint.set_label(aux_jnt.name())

    return aux_jnt


def apply_sdk_control(
    aux_jnt,
    aux_jnt_offset,
    parent
):
    sdk_grp = _get_or_create_sdk_grp()

    sdk_space = cm.O(cmds.createNode("transform", name=aux_jnt.name() + "_sdk_space"))
    cmds.matchTransform(sdk_space, parent)

    dm = cm.O(cmds.createNode("decomposeMatrix"))
    parent.worldMatrix.connectTo(dm.inputMatrix)
    dm.otx.connectTo(sdk_space.tx)
    dm.oty.connectTo(sdk_space.ty)
    dm.otz.connectTo(sdk_space.tz)
    dm.orx.connectTo(sdk_space.rx)
    dm.ory.connectTo(sdk_space.ry)
    dm.orz.connectTo(sdk_space.rz)
    dm.osx.connectTo(sdk_space.sx)
    dm.osy.connectTo(sdk_space.sy)
    dm.osz.connectTo(sdk_space.sz)

    cmds.parent(sdk_space, sdk_grp)
    sdk_ctrl = control.Control.createNode(
        name=aux_jnt.name() + "_sdk_ctrl",
        world_matrix=aux_jnt.wm.get(),
        parent=sdk_space
    )

    offset = sdk_ctrl.offset
    offset_mat = offset.worldMatrix.get()

    # 初期回転をjointOrientではなくrotateに保持する。
    offset.jointOrient.set((0, 0, 0))
    offset.setT(offset_mat.asT(), ws=True)
    offset.setQ(offset_mat.asQ(), ws=True)

    aux_jnt_offset.jointOrient.set((0, 0, 0))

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
