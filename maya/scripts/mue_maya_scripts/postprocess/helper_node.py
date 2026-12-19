from dataclasses import dataclass

import maya.cmds as cmds

from ..dependencies import cymel as cm

from ..constants import XYZ
from ..validator import helper_node as helper_node_validator
from ..validator import ssc
from ..rigutils.sdk import settings as sdk_settings


def create(
    driver_node,
    name,
    parent=None
):
    """Helper用のJointを生成・配置する。"""

    driver_path = helper_node_validator.get_joint_path(
        driver_node
    )

    if not name.strip():
        raise ValueError("Enter a Helper Joint Name.")

    if cmds.objExists(name):
        raise ValueError(
            f'Joint already exists: "{name}"'
        )

    if parent is None:

        parents = cmds.listRelatives(
            driver_path,
            parent=True,
            fullPath=True
        ) or []

        if len(parents) != 1:
            raise ValueError(
                "Driver Node must have a parent."
            )

        parent_path = parents[0]

    else:

        parents = cmds.ls(
            parent.name(),
            long=True
        ) or []

        if len(parents) != 1:
            raise ValueError(
                "Invalid or ambiguous Parent."
            )

        parent_path = parents[0]

        if not cmds.objectType(
            parent_path,
            isAType="transform"
        ):
            raise ValueError(
                "Parent must be a Transform."
            )

    helper_joint = cm.O(cmds.createNode(
        "joint",
        name=name,
        skipSelect=True
    ))

    cmds.matchTransform(
        helper_joint,
        driver_node
    )

    cmds.makeIdentity(
        helper_joint,
        apply=True
    )

    cmds.parent(
        helper_joint,
        parent_path
    )

    return helper_joint


def build_half_rot_joint(
    driver_node,
    helper_joint,
    rotation_axis: XYZ
):
    """配置済みJointにHalf Rotation機構を構築する。"""

    if not isinstance(rotation_axis, XYZ):
        raise ValueError(
            "Rotation axis must be specified."
        )

    helper_node_validator.validate(
        driver_node,
        helper_joint,
        require_same_parent=True
    )
    ssc.warn_if_disabled([helper_joint.name()])

    # --------------------------------------------------
    # Half Rotation
    # --------------------------------------------------

    pb = cm.O(cmds.createNode(
        "pairBlend"
    ))

    pb.rotInterpolation.set(1)
    pb.weight.set(0.5)

    driver_node.rotate.connectTo(
        pb.inRotate1
    )

    axis = rotation_axis.name

    pb.plug(
        f"outRotate{axis}"
    ).connectTo(
        helper_joint.plug(f"r{axis.lower()}")
    )

    # --------------------------------------------------
    # Translate / Scale
    # --------------------------------------------------

    _connect_translate_scale(
        driver_node,
        helper_joint
    )

    # --------------------------------------------------
    # Settings
    # --------------------------------------------------

    settings = Settings()

    settings.add_attr(helper_joint)

    settings.set_attr(
        helper_joint,
        sdk_settings.DriverType.ONE_AXIS_ROT,
        driver_node
    )

    return helper_joint


def build_half_bend_joint(
    driver_node,
    helper_joint,
    twist=False,
    twist_axis=None
):
    """配置済みJointにHalf Bend機構を構築する。"""

    if not isinstance(twist_axis, XYZ):
        raise ValueError(
            "Twist axis must be specified."
        )

    helper_node_validator.validate(
        driver_node,
        helper_joint,
        require_same_parent=False
    )
    ssc.warn_if_disabled([helper_joint.name()])

    # --------------------------------------------------
    # Half Bend
    # --------------------------------------------------

    half_bend = cm.O(cmds.createNode(
        "mue_halfBend",
        name=driver_node.name() + "_halfBend"
    ))

    half_bend.twistAxis.set(twist_axis.value)
    half_bend.twist.set(twist)
    half_bend.weight.set(0.5)

    driver_node.r.connectTo(
        half_bend.rotate
    )

    half_bend.outRotate.connectTo(
        helper_joint.r
    )

    # --------------------------------------------------
    # Translate / Scale
    # --------------------------------------------------

    _connect_translate_scale(
        driver_node,
        helper_joint
    )

    # --------------------------------------------------
    # Settings
    # --------------------------------------------------

    settings = Settings()

    settings.add_attr(helper_joint)

    settings.set_attr(
        helper_joint,
        sdk_settings.DriverType.THREE_AXIS_ROT,
        driver_node,
        twist=twist,
        twist_axis=twist_axis
    )

    return helper_joint


def _connect_translate_scale(
    driver_node,
    helper_joint
):
    driver_node.tx.connectTo(helper_joint.tx)
    driver_node.ty.connectTo(helper_joint.ty)
    driver_node.tz.connectTo(helper_joint.tz)

    driver_node.sx.connectTo(helper_joint.sx)
    driver_node.sy.connectTo(helper_joint.sy)
    driver_node.sz.connectTo(helper_joint.sz)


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
