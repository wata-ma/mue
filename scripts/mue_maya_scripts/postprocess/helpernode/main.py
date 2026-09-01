import maya.cmds as cmds

import cymel.main as cm

from mue_maya_scripts.rigutils import rotation
from . import settings as helper_node_settings
from ...rigutils.sdk import settings as sdk_settings

def add_attr(helper_joint):
    helper_joint.addAttr(longName="helperJoint", type="message")


def build_half_rot_joint(srcNode, half_rot_joint: cm.nt.Joint = None, rx=False, ry=False, rz=False):
    # one axis rot
    if rx==False and ry==False and rz==False:
        raise
    pb = cm.O(cmds.createNode("pairBlend"))
    pb.rotInterpolation.set(1)
    pb.weight.set(0.5)
    srcNode.rotate.connectTo(pb.inRotate1)
    if half_rot_joint:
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
    half_rot_joint = cm.O(cmds.createNode("joint", name=srcNode.name() + suffix))
    cmds.matchTransform(half_rot_joint, srcNode)
    cmds.makeIdentity(half_rot_joint, apply=True)
    half_rot_joint.setParent(cmds.listRelatives(srcNode, parent=True)[0])
    src, dst = pb.plug(src_plug), half_rot_joint.plug(dst_plug)
    src.connectTo(dst)
    srcNode.tx.connectTo(half_rot_joint.tx)
    srcNode.ty.connectTo(half_rot_joint.ty)
    srcNode.tz.connectTo(half_rot_joint.tz)
    
    srcNode.sx.connectTo(half_rot_joint.sx)
    srcNode.sy.connectTo(half_rot_joint.sy)
    srcNode.sz.connectTo(half_rot_joint.sz)
    helper_node_settings_ = helper_node_settings.Settings()
    helper_node_settings_.add_attr(half_rot_joint)
    helper_node_settings_.set_attr(
        half_rot_joint,
        sdk_settings.DriverType.ONE_AXIS_ROT,
        srcNode,
        False
    )
    return half_rot_joint


def build_half_bend_joint_if_not_exists(target, parent, twist=False):
    """Three axis rot driver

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

    helper_node_settings_ = helper_node_settings.Settings()
    helper_node_settings_.add_attr(target_bend)
    helper_node_settings_.set_attr(
        target_bend,
        sdk_settings.DriverType.THREE_AXIS_ROT,
        target,
        twist
    )
    
    return target_bend