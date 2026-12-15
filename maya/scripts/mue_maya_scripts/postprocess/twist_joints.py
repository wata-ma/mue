from dataclasses import dataclass, fields

import maya.cmds as cmds
import maya.api.OpenMaya as om2

from ..dependencies import cymel as cm

from ..rigutils import rotation, attribute
from ..constants import XYZ
from ..validator import twist_joints as twist_joints_validator


def build(
    src_jnt,
    twist_joints,
    start,
    end,
    driver_twist_axis: XYZ,
    twist_jnt_twist_axis: XYZ,
    reverse_order=False
):
    """配置済みJointにTwist機構を構築する。"""

    twist_joints = list(twist_joints)

    twist_joints_validator.validate(
        src_jnt,
        twist_joints
    )

    start_pos = om2.MVector(
        cmds.xform(
            start,
            q=True,
            ws=True,
            t=True
        )
    )

    end_pos = om2.MVector(
        cmds.xform(
            end,
            q=True,
            ws=True,
            t=True
        )
    )

    axis = end_pos - start_pos

    if axis * axis < 1e-4:
        raise ValueError(
            "Start and End positions are identical."
        )

    # --------------------------------------------------
    # Twist Axis
    # --------------------------------------------------

    driver_sign = rotation.get_twist_axis_sign(
        start,
        end,
        src_jnt,
        driver_twist_axis,
        80
    )

    driven_signs = [
        rotation.get_twist_axis_sign(
            start,
            end,
            jnt,
            twist_jnt_twist_axis,
            80
        )
        for jnt in twist_joints
    ]

    if len(set(driven_signs)) != 1:
        raise ValueError(
            "All Twist Joints must have the same twist axis sign."
        )

    driven_sign = driven_signs[0]

    def get_axis_orient(axis, sign):

        if sign == 1:
            return rotation.mapping_axis_to_axis_orient(
                axis
            )

        return rotation.mapping_reverse_axis_to_axis_orient(
            axis
        )

    driver_axis_orient = get_axis_orient(
        driver_twist_axis,
        driver_sign
    )

    driven_axis_orient = get_axis_orient(
        twist_jnt_twist_axis,
        driven_sign
    )

    # --------------------------------------------------
    # Rotation Nodes
    # --------------------------------------------------

    dr = cm.O(cmds.createNode(
        "decomposeRotate",
        name=src_jnt.name() + "_twist"
    ))

    cr = cm.O(cmds.createNode(
        "composeRotate"
    ))

    cmds.setAttr(
        dr.axisOrient.name(),
        *driver_axis_orient
    )

    cmds.setAttr(
        cr.axisOrient.name(),
        *driven_axis_orient
    )

    src_jnt.r.connectTo(dr.rotate)
    dr.outRoll.connectTo(cr.roll)

    # --------------------------------------------------
    # Twist Distribution
    # --------------------------------------------------

    _setup_twist_distribution(
        cr.outRotate,
        twist_joints,
        start,
        end,
        reverse_order
    )

    _setup_scale(twist_joints)

    # --------------------------------------------------
    # Postprocess Settings
    # --------------------------------------------------

    settings = Settings()

    settings.add_attr(twist_joints)

    settings.set_attr(
        twist_joints,
        src_jnt
    )

    settings.set_twist_axes(
        twist_joints[0],
        _get_signed_twist_axis(
            driver_twist_axis,
            driver_sign
        ),
        _get_signed_twist_axis(
            twist_jnt_twist_axis,
            driven_sign
        )
    )


def _setup_twist_distribution(
    rotate_attr,
    dest_transforms,
    start_transform,
    end_transform,
    reverse_order=False
):
    """Twist Jointの位置に応じて回転を分配する。"""

    def get_position(node):
        return om2.MVector(
            cmds.xform(
                str(node),
                query=True,
                worldSpace=True,
                translation=True,
            )
        )

    start_pos = get_position(start_transform)
    end_pos = get_position(end_transform)

    axis = end_pos - start_pos
    length_sq = axis * axis

    if length_sq < 1e-4:
        raise ValueError("Start and End positions are identical.")

    weights = []

    for dst in dest_transforms:
        pos = get_position(dst)

        t = ((pos - start_pos) * axis) / length_sq
        t = max(0.0, min(1.0, t))

        weight = 1.0 - t if reverse_order else t
        weights.append(weight)

    for dst, weight in zip(dest_transforms, weights):
        if not dst.hasAttr("twistWeight"):
            cmds.addAttr(
                dst.name(),
                longName="twistWeight",
                attributeType="double",
                minValue=0.0,
                maxValue=1.0
            )

        dst.twistWeight.set(weight)
        cmds.setAttr(
            dst.twistWeight.name(),
            channelBox=True
        )

        pair_blend = cm.O(cmds.createNode("pairBlend"))

        rotate_attr.connectTo(pair_blend.inRotate2)
        dst.twistWeight.connectTo(pair_blend.weight)

        attribute.connect_attr_xyz(
            pair_blend.name() + ".outRotate",
            dst.name() + ".rotate",
        )

        pair_blend.rotInterpolation.set(1)


def create(
    src,
    src_end,
    num_twist_joints,
    parent
):
    """Twist Jointを生成・配置する。"""

    twist_end_jnt = cm.O(cmds.createNode(
        "joint",
        name=src.name() + "_end_twist"
    ))

    num_ls = [
        f"{num:02}"
        for num in range(1, num_twist_joints + 1)
    ]

    twist_joints = [
        cm.O(cmds.createNode(
            "joint",
            name=src.name() + "_" + num + "_twist"
        ))
        for num in num_ls
    ]

    twist_joints.append(twist_end_jnt)

    cmds.parent(twist_joints, parent)

    _place_twist_joints(
        src.name(),
        src_end.name(),
        twist_joints
    )

    for jnt in twist_joints:
        jnt.jointOrient.set((0, 0, 0))
        jnt.segmentScaleCompensate.set(True)

    return twist_joints


def create_for_reverse_order(
    src,
    src_end,
    num_twist_joints,
    parent,
):
    """
     reverse_order=True のとき、src から src_end にかけて twist_1, 2, 3... と配置される。
     src = hand, src_end = lowerArm のとき、
     hand から twist_1, 2, 3, lowerArm となる。

    Args:
        src (_type_): _description_
        src_end (_type_): _description_
        num_twist_joints (_type_): _description_
        parent (_type_): _description_
        reverse_order (bool, optional): _description_. Defaults to False.

    Returns:
        _type_: _description_
    """
    twist_root_jnt = cm.O(cmds.createNode(
        "joint",
        name=src.name() + "_root_twist"
    ))

    num_ls = [
        f"{num:02}"
        for num in range(1, num_twist_joints + 1)
    ]

    twist_joints = [
        cm.O(cmds.createNode(
            "joint",
            name=src.name() + "_" + num + "_twist"
        ))
        for num in num_ls
    ]

    twist_joints.insert(0, twist_root_jnt)

    cmds.parent(twist_joints, parent)

    _place_twist_joints_for_reverse_order(
        src.name(),
        src_end.name(),
        twist_joints
    )

    for twist in twist_joints:

        cmds.matchTransform(
            twist,
            src_end,
            position=False,
            rotation=True
        )

        cmds.makeIdentity(twist, apply=True)

        twist.segmentScaleCompensate.set(True)

    return twist_joints[::-1]


def _place_twist_joints(
    start,
    end,
    twist_joints,
):
    start_pos = om2.MVector(
        cmds.xform(start, query=True, worldSpace=True, translation=True)
    )
    end_pos = om2.MVector(
        cmds.xform(end, query=True, worldSpace=True, translation=True)
    )

    start_to_end = end_pos - start_pos
    num_nodes = len(twist_joints)

    for i, node in enumerate(twist_joints[::-1]):
        pos = start_pos + start_to_end * (1-i / num_nodes)

        cmds.xform(
            node,
            translation=(pos.x, pos.y, pos.z),
            worldSpace=True,
        )


def _place_twist_joints_for_reverse_order(
    start,
    end,
    twist_joints,
):
    start_pos = om2.MVector(
        cmds.xform(start, query=True, worldSpace=True, translation=True)
    )
    end_pos = om2.MVector(
        cmds.xform(end, query=True, worldSpace=True, translation=True)
    )

    start_to_end = end_pos - start_pos
    num_nodes = len(twist_joints)

    for i, node in enumerate(twist_joints):
        pos = start_pos + start_to_end * (i / num_nodes)

        cmds.xform(
            node,
            translation=(pos.x, pos.y, pos.z),
            worldSpace=True,
        )


def _get_signed_twist_axis(axis: XYZ, sign: int):
    vector = [0.0, 0.0, 0.0]
    vector[axis.value] = float(sign)
    return vector


@dataclass
class Settings:
    postprocess: str = "postprocess"
    twistJoints: str = "twistJoints"
    sourceJoint: str = "sourceJoint"
    twistWeight: str = "twistWeight"
    driverTwistAxis: str = "driverTwistAxis"
    drivenTwistAxis: str = "drivenTwistAxis"


    def add_attr(self, twist_joints):
        for twist_jnt in twist_joints:
            twist_jnt.addAttr(
                self.postprocess,
                type="message"
            )

        first = twist_joints[0]

        first.addAttr(self.twistJoints, type="string")
        first.addAttr(self.sourceJoint, type="string")

    def set_attr(self, twist_joints, source_joint):
        first = twist_joints[0]

        first.plug(self.twistJoints).set(
            ",".join([jnt.name() for jnt in twist_joints])
        )
        first.plug(self.sourceJoint).set(source_joint.name())

    def set_twist_axes(
        self,
        first_twist_joint,
        driver_axis,
        driven_axis
    ):
        node = first_twist_joint.name()

        for attr, vector in (
            (self.driverTwistAxis, driver_axis),
            (self.drivenTwistAxis, driven_axis)
        ):
            if not cmds.attributeQuery(
                attr, node=node, exists=True
            ):
                cmds.addAttr(
                    node,
                    longName=attr,
                    attributeType="double3"
                )

                for xyz in "XYZ":
                    cmds.addAttr(
                        node,
                        longName=attr + xyz,
                        attributeType="double",
                        parent=attr
                    )

            cmds.setAttr(
                f"{node}.{attr}",
                *vector,
                type="double3"
            )

    def get_data(self, first_twist_joint):
        twist_joints = first_twist_joint.plug(
            self.twistJoints
        ).get().split(",")

        driver_axis = cmds.getAttr(
            first_twist_joint.plug(self.driverTwistAxis).name()
        )[0]

        driven_axis = cmds.getAttr(
            first_twist_joint.plug(self.drivenTwistAxis).name()
        )[0]

        return {
            "twistJoints": twist_joints,
            "sourceJoint": first_twist_joint.plug(
                self.sourceJoint
            ).get(),
            "weights": [
                cm.O(jnt).plug(self.twistWeight).get()
                for jnt in twist_joints
            ],
            "driverTwistAxis": list(driver_axis),
            "drivenTwistAxis": list(driven_axis)
        }


def _setup_scale(twist_joints):
    """親JointのScaleを明示的に伝播させる。"""

    for twist in twist_joints:
        parents = cmds.listRelatives(
            twist.name(),
            parent=True,
            fullPath=True,
            type="joint"
        ) or []

        if len(parents) != 1:
            raise ValueError(
                f'Twist Joint must have a parent joint: '
                f'"{twist.name()}"'
            )

        parent = cm.O(parents[0])

        twist.segmentScaleCompensate.set(True)

        parent.s.connectTo(twist.s)
