from dataclasses import dataclass, fields

import maya.cmds as cmds
import maya.api.OpenMaya as om2

from ..dependencies import cymel as cm

from ..rigutils import rotation, attribute
from ..constants import XYZ


def build(
    src,
    twist_joints,
    start,
    end,
    driver_twist_axis: XYZ,
    twist_jnt_twist_axis: XYZ,
    reverse_order=False
):
    dr_axis_orient = rotation.mapping_axis_to_axis_orient(driver_twist_axis)
    dr = rotation.decompose(src, dr_axis_orient)
    cr = dr.compose(bend_v=False, bend_h=False, twist=True)
    setup_twist_distribution(
        cr.outRotate,
        twist_joints,
        start,
        end,
        reverse_order
    )
    _setup_axis_orient(
        twist_joints,
        dr,
        cr,
        driver_twist_axis,
        twist_jnt_twist_axis
    )


def setup_twist_distribution(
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

    # 接続前にすべてのウェイトを計算する。
    weights = []

    for dst in dest_transforms:
        pos = get_position(dst)

        t = ((pos - start_pos) * axis) / length_sq
        t = max(0.0, min(1.0, t))

        weights.append(1.0 - t)

    # Twistの分配
    for dst, weight in zip(dest_transforms, weights):
        pair_blend = cm.O(cmds.createNode("pairBlend"))
        if reverse_order:
            rotate_attr.connectTo(pair_blend.inRotate2)
        else:
            rotate_attr.connectTo(pair_blend.inRotate1)

        attribute.connect_attr_xyz(
            pair_blend.name() + ".outRotate",
            dst.name() + ".rotate",
        )

        pair_blend.weight.set(weight)
        pair_blend.rotInterpolation.set(1)


def create(
    src,
    src_end,
    num_twist_joints,
    parent
):
    """
    Args:
        src (_type_): _description_
        src_end (_type_): _description_
        num_twist_joints (_type_): _description_
        parent (_type_): _description_

    Returns:
        _type_: _description_
    """
    twist_end_jnt = cm.O(cmds.createNode("joint", name=src.name() + "_end_twist"))
    num_ls = [f"{num:02}" for num in range(1, num_twist_joints + 1)]
    twist_joints = [cm.O(cmds.createNode("joint", name=src.name() + "_" + num + "_twist")) for num in num_ls]
    twist_joints = twist_joints + [twist_end_jnt]
    cmds.parent(twist_joints, parent)
    
    _place_twist_joints(src.name(), src_end.name(), twist_joints)

    [jnt.jointOrient.set((0, 0, 0)) for jnt in twist_joints]
    [jnt.segmentScaleCompensate.set(0) for jnt in twist_joints]

    settings = Settings()
    settings.add_attr(twist_joints)
    settings.set_attr(twist_joints, src)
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
    twist_root_jnt = cm.O(cmds.createNode("joint", name=src.name() + "_root_twist"))
    num_ls = [f"{num:02}" for num in range(1, num_twist_joints + 1)]
    twist_joints = [cm.O(cmds.createNode("joint", name=src.name() + "_" + num + "_twist")) for num in num_ls]
    twist_joints = [twist_root_jnt] + twist_joints
    cmds.parent(twist_joints, parent)

    _place_twist_joints_for_reverse_order(src.name(), src_end.name(), twist_joints)

    for twist in twist_joints:
        cmds.matchTransform(twist, src_end, position=False, rotation=True)
        cmds.makeIdentity(twist, apply=True)
        twist.segmentScaleCompensate.set(0)

    settings = Settings()
    twist_joints = twist_joints[::-1]
    settings.add_attr(twist_joints)
    settings.set_attr(twist_joints, src)
    return twist_joints


def _setup_axis_orient(
    twist_joints,
    decompose_rotate: rotation.DecomposedRotation,
    compose_rotate,
    driver_twist_axis: XYZ,
    twist_joint_twist_axis: XYZ
):
    """_summary_

    Args:
        decompose_rotate (_cm.O_): _decomposeRotate node_
        compose_rotate (_cm.O_): _composeRotate node_
    """
    # addAttr decompose rotate
    attr_name_driver = "reverseTwistDriver"
    root_twist_joint = twist_joints[0]
    root_twist_joint.addAttr(longName=attr_name_driver, type="bool", keyable=True)
    cmds.setAttr(root_twist_joint.plug(attr_name_driver).name(), e=True, channelBox=True)
    for twist_joint in twist_joints[1:]:
        cmds.addAttr(twist_joint, longName=attr_name_driver, proxy=root_twist_joint.plug(attr_name_driver).name())
        cmds.setAttr(twist_joint.plug(attr_name_driver).name(), e=True, channelBox=True)
    reverse_twist_decompose_rot = root_twist_joint.plug(attr_name_driver)

    # driver
    decompose_rot_axis_orient = rotation.mapping_axis_to_axis_orient(driver_twist_axis)
    decompose_rot_rev_axis_orient = rotation.mapping_reverse_axis_to_axis_orient(driver_twist_axis)
    choice_decompose_rot_axis_orient = cm.O(cmds.createNode("mue_choiceTransform"))
    reverse_twist_decompose_rot.connectTo(choice_decompose_rot_axis_orient.selector)
    cmds.setAttr(choice_decompose_rot_axis_orient.rotate[0].name(), *decompose_rot_axis_orient)
    cmds.setAttr(choice_decompose_rot_axis_orient.rotate[1].name(), *decompose_rot_rev_axis_orient)
    choice_decompose_rot_axis_orient.outRotate.connectTo(decompose_rotate.axisOrient)

    # addAttr compose rotate
    attr_name_driven = "reverseTwistDriven"
    root_twist_joint.addAttr(longName=attr_name_driven, type="bool", keyable=True)
    cmds.setAttr(root_twist_joint.plug(attr_name_driven).name(), e=True, channelBox=True)
    for twist_joint in twist_joints[1:]:
        cmds.addAttr(twist_joint, longName=attr_name_driven, proxy=root_twist_joint.plug(attr_name_driven).name())
        cmds.setAttr(twist_joint.plug(attr_name_driven).name(), e=True, channelBox=True)
    reverse_twist_compose_rot = root_twist_joint.plug(attr_name_driven)
    
    # twist
    compose_rot_axis_orient = rotation.mapping_axis_to_axis_orient(twist_joint_twist_axis)
    compose_rot_rev_axis_orient = rotation.mapping_reverse_axis_to_axis_orient(twist_joint_twist_axis)
    choice_compose_rot_axis_orient = cm.O(cmds.createNode("mue_choiceTransform"))
    reverse_twist_compose_rot.connectTo(choice_compose_rot_axis_orient.selector)
    cmds.setAttr(choice_compose_rot_axis_orient.rotate[0].name(), *compose_rot_axis_orient)
    cmds.setAttr(choice_compose_rot_axis_orient.rotate[1].name(), *compose_rot_rev_axis_orient)
    choice_compose_rot_axis_orient.outRotate.connectTo(compose_rotate.axisOrient)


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


@dataclass
class Settings:
    postprocess: str = "postprocess"
    twistJoints: str = "twistJoints"
    sourceJoint: str = "sourceJoint"

    def add_attr(self, twist_joints):
        for twist_jnt in twist_joints:
            twist_jnt.addAttr(self.postprocess, type="message")
        twist_joints[0].addAttr(self.twistJoints, type="string")
        twist_joints[0].addAttr(self.sourceJoint, type="string")

    def set_attr(self, twist_joints, source_joint):
        twist_joints[0].plug(self.twistJoints).set(",".join([jnt.name() for jnt in twist_joints]))
        twist_joints[0].plug(self.sourceJoint).set(source_joint.name())

    def delete_attr(self, twist_joints):
        for field in fields(self):
            attr_name = getattr(self, field.name)
            for twist_jnt in twist_joints:
                if cmds.attributeQuery(attr_name, node=twist_jnt.name(), exists=True):
                    cmds.deleteAttr(twist_jnt.name() + f".{attr_name}")


    def get_data(self, first_twist_joint):
        data = {}
        twist_joints_str = first_twist_joint.plug(self.twistJoints).get()
        if "," in twist_joints_str:
            twist_joints = twist_joints_str.split(",")
        else:
            twist_joints = [twist_joints_str]
        
        data["twistJoints"] = twist_joints
        data["sourceJoint"] = first_twist_joint.plug(self.sourceJoint).get()
        return data