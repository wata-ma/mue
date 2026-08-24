import maya.cmds as cmds

import cymel.main as cm

from mue_maya_scripts.rigutils import rotation

def build_bend_joint(target, bend_joint=None):
    dr = rotation.decompose(target)
    if bend_joint:
        target_bend = bend_joint
    if not bend_joint:
        target_bend = cm.O(cmds.createNode("joint", name=target.name() + "_half_bend"))
        cmds.matchTransform(target_bend, target)
        cmds.makeIdentity(target_bend, apply=True)
        target_bend.setParent(cmds.listRelatives(target, parent=True)[0])
    dr.to_bend(target_bend)
    return target_bend


def add_attr(helper_joint):
    helper_joint.addAttr(longName="helperJoint", type="message")


def build_half_rot_joint(srcNode, dstNode: cm.nt.Joint = None, rx=False, ry=False, rz=False):
    if rx==False and ry==False and rz==False:
        raise
    pb = cm.O(cmds.createNode("pairBlend"))
    pb.rotInterpolation.set(1)
    pb.weight.set(0.5)
    srcNode.rotate.connectTo(pb.inRotate1)
    if dstNode:
        return

    if rx:
        suffix = "_half_rx"
        src_plug, dst_plug = "outRotateX", "rx"
    elif ry:
        suffix = "_half_ry"
        src_plug, dst_plug = "outRotateY", "ry"
    elif rz:
        suffix = "_half_rz"
        src_plug, dst_plug = "outRotateZ", "rz"
    dstNode = cm.O(cmds.createNode("joint", name=srcNode.name() + suffix))
    cmds.matchTransform(dstNode, srcNode)
    cmds.makeIdentity(dstNode, apply=True)
    dstNode.setParent(cmds.listRelatives(srcNode, parent=True)[0])
    src, dst = pb.plug(src_plug), dstNode.plug(dst_plug)
    src.connectTo(dst)
    srcNode.tx.connectTo(dstNode.tx)
    srcNode.ty.connectTo(dstNode.ty)
    srcNode.tz.connectTo(dstNode.tz)
    
    srcNode.sx.connectTo(dstNode.sx)
    srcNode.sy.connectTo(dstNode.sy)
    srcNode.sz.connectTo(dstNode.sz)
    add_attr(dstNode)
    return dstNode


def build_half_bend_joint_if_not_exists(target, parent, twist=False):
    """_summary_

    Args:
        target (cm.nt.Transform): _description_
        twist (bool, optional): _description_. Defaults to False.

    Returns:
        cm.nt.Joint: _description_
    """
    name = target.name() + "_half_bend"
    if cmds.objExists(name):
        return cm.O(name)
    target_bend = cm.O(cmds.createNode("joint", name=name))
    cmds.matchTransform(target_bend, target)
    cmds.makeIdentity(target_bend, apply=True)
    target_bend.setParent(parent)
    dr = rotation.decompose(target)    
    dr.to_half_bend(target_bend, twist)
    add_attr(target_bend)
    return target_bend