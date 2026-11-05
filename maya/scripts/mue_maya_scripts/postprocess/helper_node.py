from dataclasses import dataclass, fields

import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from ..rigutils import rotation
from ..rigutils.sdk import settings as sdk_settings


def build_half_rot_joint(srcNode, half_rot_joint=None, rx=False, ry=False, rz=False):
    # one axis rot
    if sum((rx, ry, rz)) != 1:
        raise ValueError("Exactly one rotation axis must be enabled: rx, ry, or rz.")
    if half_rot_joint:
        return half_rot_joint
    if rx:
        suffix = "_half_rx"
        src_plug, dst_plug = "outRotateX", "rx"
    elif ry:
        suffix = "_half_ry"
        src_plug, dst_plug = "outRotateY", "ry"
    elif rz:
        suffix = "_half_rz"
        src_plug, dst_plug = "outRotateZ", "rz"

    name = srcNode.name() + suffix
    if cmds.objExists(name):
        return cm.O(name)

    pb = cm.O(cmds.createNode("pairBlend"))
    pb.rotInterpolation.set(1)
    pb.weight.set(0.5)
    srcNode.rotate.connectTo(pb.inRotate1)

    half_rot_joint = cm.O(cmds.createNode("joint", name=name))
    cmds.matchTransform(half_rot_joint, srcNode)
    cmds.makeIdentity(half_rot_joint, apply=True)
    cmds.parent(half_rot_joint, cmds.listRelatives(srcNode, parent=True)[0])
    src, dst = pb.plug(src_plug), half_rot_joint.plug(dst_plug)
    src.connectTo(dst)
    srcNode.tx.connectTo(half_rot_joint.tx)
    srcNode.ty.connectTo(half_rot_joint.ty)
    srcNode.tz.connectTo(half_rot_joint.tz)
    
    srcNode.sx.connectTo(half_rot_joint.sx)
    srcNode.sy.connectTo(half_rot_joint.sy)
    srcNode.sz.connectTo(half_rot_joint.sz)
    helper_node_settings_ = Settings()
    helper_node_settings_.add_attr(half_rot_joint)
    helper_node_settings_.set_attr(
        half_rot_joint,
        sdk_settings.DriverType.ONE_AXIS_ROT,
        srcNode,
        False
    )
    return half_rot_joint


def build_half_bend_joint_if_not_exists(driver_node, parent, twist=False):
    """Three axis rot driver

    Args:
        target (cm.nt.Transform): _description_
        twist (bool, optional): _description_. Defaults to False.

    Returns:
        cm.nt.Joint: _description_
    """
    name = driver_node.name() + "_half_bend"
    if cmds.objExists(name):
        return cm.O(name)
    target_bend = cm.O(cmds.createNode("joint", name=name))
    cmds.matchTransform(target_bend, driver_node)
    cmds.makeIdentity(target_bend, apply=True)
    cmds.parent(target_bend, parent)
    dr = rotation.decompose(driver_node)    
    dr.to_half_bend(target_bend, twist)

    helper_node_settings_ = Settings()
    helper_node_settings_.add_attr(target_bend)
    helper_node_settings_.set_attr(
        target_bend,
        sdk_settings.DriverType.THREE_AXIS_ROT,
        driver_node,
        twist
    )
    
    return target_bend

# export
# helper node name
# driver node name
# driver type
# twist

@dataclass(frozen=True)
class Settings:
    postprocess: str = "postprocess"
    helperNode: str = "helperNode"
    driverType: str = "driverType"
    driverNode: str = "driverNode"
    twist: str = "twist"


    def add_attr(self, helper_node):
        helper_node.addAttr(longName=self.postprocess, type="message")
        helper_node.addAttr(longName=self.helperNode, type="message")
        helper_node.addAttr(longName=self.driverType, type="string")
        helper_node.addAttr(longName=self.driverNode, type="string")
        helper_node.addAttr(longName=self.twist, type="bool")


    def set_attr(
        self,
        helper_node,
        driver_type: sdk_settings.DriverType = None,
        driver_node=None,
        twist=False,
        ):
        helper_node.plug(self.driverType).set(driver_type.value)
        helper_node.plug(self.driverNode).set(driver_node.name())
        helper_node.plug(self.twist).set(twist)


    def get_data(self, aux):
        data = {}
        for field in fields(self)[2:]:
            long_name = getattr(self, field.name)
            value = aux.plug(long_name).get()
            data[long_name] = value
        return data