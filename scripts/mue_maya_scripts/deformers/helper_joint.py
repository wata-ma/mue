import maya.cmds as cmds

import cymel.main as cm

from mue_maya_scripts.rigutils import transform
from mue_maya_scripts.rigutils import rotation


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
        dstNode = transform.duplicate(srcNode, name=srcNode.name() + "_half_rx")
        src, dst = pb.outRotateX, dstNode.rotateX
    elif ry:
        dstNode = transform.duplicate(srcNode, name=srcNode.name() + "_half_ry")
        src, dst = pb.outRotateY, dstNode.rotateY
    elif rz:
        dstNode = transform.duplicate(srcNode, name=srcNode.name() + "_half_rz")
        src, dst = pb.outRotateZ, dstNode.rotateZ
    src.connectTo(dst)
    srcNode.tx.connectTo(dstNode.tx)
    srcNode.ty.connectTo(dstNode.ty)
    srcNode.tz.connectTo(dstNode.tz)
    
    srcNode.sx.connectTo(dstNode.sx)
    srcNode.sy.connectTo(dstNode.sy)
    srcNode.sz.connectTo(dstNode.sz)
    return dstNode



def build_bend_joint(target, bend_joint=None):
    dr = rotation.decompose(target)
    if bend_joint:
        target_bend = bend_joint
    if not bend_joint:
        target_bend = transform.duplicate(target.name(), target.name() + "_bend")
    dr.to_bend(target_bend)
    return target_bend


def build_half_bend_joint(target, twist=False):
    """_summary_

    Args:
        target (cm.nt.Transform): _description_
        twist (bool, optional): _description_. Defaults to False.

    Returns:
        _type_: _description_
    """
    dr = rotation.decompose(target)
    target_bend = transform.duplicate(target.name(), target.name() + "_half_bend")
    dr.to_half_bend(target_bend, twist)
    return target_bend