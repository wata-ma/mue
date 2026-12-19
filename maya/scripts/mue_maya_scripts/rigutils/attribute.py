import maya.cmds as cmds


def connect_attr_xyz(srcAttr: str, dstAttr: str):
    for i in ["X", "Y", "Z"]:
        cmds.connectAttr(srcAttr + i, dstAttr + i)


def connect_transform_SRT(src_node, dst_node):
    src_node.tx.connectTo(dst_node.tx)
    src_node.ty.connectTo(dst_node.ty)
    src_node.tz.connectTo(dst_node.tz)

    src_node.rx.connectTo(dst_node.rx)
    src_node.ry.connectTo(dst_node.ry)
    src_node.rz.connectTo(dst_node.rz)

    src_node.sx.connectTo(dst_node.sx)
    src_node.sy.connectTo(dst_node.sy)
    src_node.sz.connectTo(dst_node.sz)
