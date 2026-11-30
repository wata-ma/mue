from dataclasses import dataclass

import maya.cmds as cmds

from ..dependencies import cymel as cm

from ..constants import XYZ
from ..rigutils import rotation
from ..rigutils.sdk import settings as sdk_settings


def build_half_rot_joint(
    srcNode,
    half_rot_joint=None,
    rx=False,
    ry=False,
    rz=False
):
    # one axis rot
    if sum((rx, ry, rz)) != 1:
        raise ValueError("Exactly one rotation axis must be enabled: rx, ry, or rz.")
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
        srcNode
    )

    return half_rot_joint


def build_half_bend_joint(
    driver_node,
    parent,
    twist=False,
    twist_axis=None
):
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
    half_bend_joint = cm.O(cmds.createNode("joint", name=name))
    cmds.matchTransform(half_bend_joint, driver_node)
    cmds.makeIdentity(half_bend_joint, apply=True)
    cmds.parent(half_bend_joint, parent)
    dr_name = driver_node.name() + "_decomposeRotate"
    dr = cm.O(cmds.createNode("decomposeRotate", name=dr_name))
    driver_node.r.connectTo(dr.rotate)
    # driverとhelperノードは同じ軸なので、符号を求める必要は無い。
    axis_orient = rotation.mapping_axis_to_axis_orient(twist_axis)
    cmds.setAttr(dr.axisOrient.name(), *axis_orient)

    # ----------------------------------------------------------------
    # Connect To Helper Node
    # ----------------------------------------------------------------
    cr = _halve_bend(dr, half_bend_joint, twist)
    cmds.setAttr(cr.axisOrient.name(), *axis_orient)

    driver_node.tx.connectTo(half_bend_joint.tx)
    driver_node.ty.connectTo(half_bend_joint.ty)
    driver_node.tz.connectTo(half_bend_joint.tz)
    driver_node.sx.connectTo(half_bend_joint.sx)
    driver_node.sy.connectTo(half_bend_joint.sy)
    driver_node.sz.connectTo(half_bend_joint.sz)

    # ----------------------------------------------------------------
    # Settings
    # ----------------------------------------------------------------
    helper_node_settings_ = Settings()
    helper_node_settings_.add_attr(half_bend_joint)
    helper_node_settings_.set_attr(
        half_bend_joint,
        sdk_settings.DriverType.THREE_AXIS_ROT,
        driver_node,
        twist=twist,
        twist_axis=twist_axis
    )

    return half_bend_joint


def _halve_bend(
    decompose_rotate: rotation.DecomposedRotation,
    dst_bend: str = None,
    twist=False,
):
    """回転から曲げ回転を半分にした値を抽出する
    主に首、肩、上腕、大腿
    Args:
        transform (str: nodeType=transform or joint): 回転が曲げに分解されるノード
        destTransform (str: nodeType=transform or joint, optional): 曲げ回転の半分の値を受け取るノード。Defaults to None.
    """
    nodeHalvingBend = cm.O(cmds.createNode("pairBlend"))

    nodeHalvingBend.rotInterpolation.set(1)  # quaternions
    nodeHalvingBend.weight.set(0.5)

    decompose_rotate.outBendH.connectTo(nodeHalvingBend.inRotateX1)
    decompose_rotate.outBendV.connectTo(nodeHalvingBend.inRotateY1)

    cr = cm.O(cmds.createNode("composeRotate"))
    nodeHalvingBend.outRotateX.connectTo(cr.bendH)
    nodeHalvingBend.outRotateY.connectTo(cr.bendV)

    cr.orx.connectTo(dst_bend.rx)
    cr.ory.connectTo(dst_bend.ry)
    cr.orz.connectTo(dst_bend.rz)
    
    if twist:
        decompose_rotate.outRoll.connectTo(cr.roll)
    return cr

@dataclass(frozen=True)
class Settings:
    postprocess: str = "postprocess"
    helperNode: str = "helperNode"
    driverType: str = "driverType"
    driverNode: str = "driverNode"
    twist: str = "twist"
    twistAxis: str = "twistAxis"

    def add_attr(self, helper_node):
        helper_node.addAttr(self.postprocess, type="message")
        helper_node.addAttr(self.helperNode, type="message")
        helper_node.addAttr(self.driverType, type="string")
        helper_node.addAttr(self.driverNode, type="string")
        helper_node.addAttr(self.twist, type="bool")
        helper_node.addAttr(self.twistAxis, type="long")

    def set_attr(
        self,
        helper_node,
        driver_type: sdk_settings.DriverType,
        driver_node,
        twist=False,
        twist_axis: XYZ = None
    ):
        if driver_type == sdk_settings.DriverType.THREE_AXIS_ROT:
            if not isinstance(twist_axis, XYZ):
                raise ValueError("Twist axis must be specified.")

        helper_node.plug(self.driverType).set(driver_type.value)
        helper_node.plug(self.driverNode).set(driver_node.name())
        helper_node.plug(self.twist).set(twist)
        # twistAxis はHalf Rotの場合には使用しないため、属性値を -1 としている
        helper_node.plug(self.twistAxis).set(
            twist_axis.value if twist_axis is not None else -1
        )

    def get_data(self, helper_node):
        driver_type = helper_node.plug(self.driverType).get()

        data = {
            self.helperNode: helper_node.name(),
            self.driverType: driver_type,
            self.driverNode: helper_node.plug(self.driverNode).get()
        }

        if driver_type == sdk_settings.DriverType.THREE_AXIS_ROT.value:
            data[self.twist] = helper_node.plug(self.twist).get()
            data[self.twistAxis] = helper_node.plug(self.twistAxis).get()

        return data
