import math

import maya.cmds as cmds
from maya.api import OpenMaya as om

from ..dependencies import cymel as cm

from . import transform, attribute
from ..constants import XYZ


import maya.cmds as cmds
import maya.api.OpenMaya as om


import math

import maya.cmds as cmds
import maya.api.OpenMaya as om


import math

import maya.cmds as cmds
import maya.api.OpenMaya as om

from ..constants import XYZ


def get_twist_axis_sign(
    start,
    end,
    joint,
    twist_axis: XYZ,
    max_angle_degrees=15.0,
) -> int:
    """
    ボーン方向を基準に、Twist Axis の符号を判定する。

    Args:
        start (str): ボーンの開始ジョイント
        end (str): ボーンの終了ジョイント
        joint (str): 判定対象のジョイント
        twist_axis (XYZ): ツイスト軸
        max_angle_degrees (float): ボーン方向との許容角度（度）

    Returns:
        int: +1 または -1
    """
    if not isinstance(twist_axis, XYZ):
        raise TypeError(f"twist_axis must be XYZ: {twist_axis}")

    if not 0 <= max_angle_degrees < 90:
        raise ValueError(
            "max_angle_degrees must be between 0 and 90 (exclusive)."
        )

    start_pos = om.MVector(
        *cmds.xform(start, q=True, ws=True, t=True)
    )
    end_pos = om.MVector(
        *cmds.xform(end, q=True, ws=True, t=True)
    )

    bone_dir = end_pos - start_pos

    if bone_dir.length() < 1e-8:
        raise ValueError("Start and end positions are identical.")

    bone_dir.normalize()

    world_matrix = cmds.xform(
        joint, q=True, ws=True, m=True
    )

    axis_index = twist_axis.value * 4

    axis_dir = om.MVector(
        *world_matrix[axis_index:axis_index + 3]
    )

    if axis_dir.length() < 1e-8:
        raise ValueError(f"Invalid axis on joint: {joint}")

    axis_dir.normalize()

    dot = bone_dir * axis_dir

    angle = math.degrees(
        math.acos(max(-1.0, min(1.0, abs(dot))))
    )

    if angle > max_angle_degrees:
        raise ValueError(
            f"Twist axis is not aligned with bone direction: "
            f"{joint}.{twist_axis.name} "
            f"(angle={angle:.2f}°, max={max_angle_degrees:.2f}°)"
        )

    return 1 if dot > 0 else -1


def _get_world_axes(node):
    m = om.MMatrix(cmds.xform(node, q=True, ws=True, matrix=True))

    x = om.MVector(m[0], m[1], m[2]).normal()
    y = om.MVector(m[4], m[5], m[6]).normal()
    z = om.MVector(m[8], m[9], m[10]).normal()

    return [x, y, z]


def is_equal_list(list1, list2):
    return (
        len(list1) == len(list2)
        ) and all(
        math.isclose(a, b, rel_tol=1e-3) for a, b in zip(list1, list2)
        )


def mapping_axis_to_axis_orient(axis: XYZ):
    if axis == XYZ.X:
        return [0, 0, 0]
    elif axis == XYZ.Y:
        return [0, 0, 90]
    elif axis == XYZ.Z:
        return [0, -90, 0]

    raise ValueError(f"Unsupported twist axis: {axis}")


def mapping_reverse_axis_to_axis_orient(axis: XYZ):
    if axis == XYZ.X:
        return (0, 180, 0)
    elif axis == XYZ.Y:
        return (0, 0, -90)
    elif axis == XYZ.Z:
        return (0, 90, 0)

    raise ValueError(f"Unsupported twist axis: {axis}")


def decompose(src_node, twist_axis: XYZ):
    """_src_node.r->decomposeRotate.r_

    後々axis_orientをセットするから引数として与える必要は無いと思うが、

    使いまわしの判定で重要になるかもしれないので今は残しておく。

    Args:
        src_node (_cm.Transform_): _description_
        axis_orient (_type_, optional): _degrees_.

    Returns:
        _type_: _description_
    """
    dr_name = src_node.name() + "_decomposeRotate"
    dr = cm.O(cmds.createNode("decomposeRotate", name=dr_name))
    src_node.r.connectTo(dr.rotate)
    return  dr



def setup_driver_axis_orient(
    decompose_rotate,
    driven_joints,
    driver_twist_axis: XYZ
):
    """_summary_

    Args:
        decompose_rotate (_cm.O_): _decomposeRotate node_
        compose_rotate (_cm.O_): _composeRotate node_
    """
    # addAttr decompose rotate
    attr_name_driver = "reverseTwistDriver"
    root_twist_joint = driven_joints[0]
    root_twist_joint.addAttr(longName=attr_name_driver, type="bool", keyable=True)
    cmds.setAttr(root_twist_joint.plug(attr_name_driver).name(), e=True, channelBox=True)
    if len(driven_joints) > 1:
        for twist_joint in driven_joints[1:]:
            cmds.addAttr(twist_joint, longName=attr_name_driver, proxy=root_twist_joint.plug(attr_name_driver).name())
            cmds.setAttr(twist_joint.plug(attr_name_driver).name(), e=True, channelBox=True)
    reverse_twist_decompose_rot = root_twist_joint.plug(attr_name_driver)

    # driver
    decompose_rot_axis_orient = mapping_axis_to_axis_orient(driver_twist_axis)
    decompose_rot_rev_axis_orient = mapping_reverse_axis_to_axis_orient(driver_twist_axis)
    choice_decompose_rot_axis_orient = cm.O(cmds.createNode("mue_choiceTransform"))
    reverse_twist_decompose_rot.connectTo(choice_decompose_rot_axis_orient.selector)
    cmds.setAttr(choice_decompose_rot_axis_orient.rotate[0].name(), *decompose_rot_axis_orient)
    cmds.setAttr(choice_decompose_rot_axis_orient.rotate[1].name(), *decompose_rot_rev_axis_orient)
    choice_decompose_rot_axis_orient.outRotate.connectTo(decompose_rotate.axisOrient)


def setup_driven_axis_orient(
    driven_joints,
    compose_rotate,
    twist_axis: XYZ
):
    """_summary_

    Args:
        decompose_rotate (_cm.O_): _decomposeRotate node_
        compose_rotate (_cm.O_): _composeRotate node_
    """
    # addAttr compose rotate
    root_twist_joint = driven_joints[0]
    attr_name_driven = "reverseTwistDriven"
    root_twist_joint.addAttr(longName=attr_name_driven, type="bool", keyable=True)
    cmds.setAttr(root_twist_joint.plug(attr_name_driven).name(), e=True, channelBox=True)
    for twist_joint in driven_joints[1:]:
        cmds.addAttr(twist_joint, longName=attr_name_driven, proxy=root_twist_joint.plug(attr_name_driven).name())
        cmds.setAttr(twist_joint.plug(attr_name_driven).name(), e=True, channelBox=True)
    reverse_twist_compose_rot = root_twist_joint.plug(attr_name_driven)

    # twist
    compose_rot_axis_orient = mapping_axis_to_axis_orient(twist_axis)
    compose_rot_rev_axis_orient = mapping_reverse_axis_to_axis_orient(twist_axis)
    choice_compose_rot_axis_orient = cm.O(cmds.createNode("mue_choiceTransform"))
    reverse_twist_compose_rot.connectTo(choice_compose_rot_axis_orient.selector)
    cmds.setAttr(choice_compose_rot_axis_orient.rotate[0].name(), *compose_rot_axis_orient)
    cmds.setAttr(choice_compose_rot_axis_orient.rotate[1].name(), *compose_rot_rev_axis_orient)
    choice_compose_rot_axis_orient.outRotate.connectTo(compose_rotate.axisOrient)


class DecomposedRotation:
    def __init__(self, decompose_rotation):
        """_summary_

        Args:
            decompose_rotation (_cm.O_): _decomposeRotate node_
        """
        self.decompose_rotation = decompose_rotation


    @property
    def axisOrient(self):
        return self.decompose_rotation.plug("axisOrient")


    def compose(
        self,
        bend_v=True,
        bend_h=True,
        twist=True
    ):
        """_summary_

        Args:
            bend_v (bool, optional): _description_. Defaults to True.
            bend_h (bool, optional): _description_. Defaults to True.
            twist (bool, optional): _description_. Defaults to True.

        Returns:
            composeRotate: (_cm.O_)
        """

        cr = cm.O(cmds.createNode("composeRotate"))
        if bend_h:
            self.decompose_rotation.outBendV.connectTo(cr.bendV)
        if bend_v:
            self.decompose_rotation.outBendH.connectTo(cr.bendH)
        if twist:
            self.decompose_rotation.outRoll.connectTo(cr.roll)
        return cr

    def to_bend(self, dst_bend):
        cr = cm.O(cmds.createNode("composeRotate"))
        self.decompose_rotation.outBendV.connectTo(cr.bendV)
        self.decompose_rotation.outBendH.connectTo(cr.bendH)
        cr.orx.connectTo(dst_bend.rx)
        cr.ory.connectTo(dst_bend.ry)
        cr.orz.connectTo(dst_bend.rz)
        return cr.outRotate


    def to_half_bend(
        self,
        dst_bend: str = None,
        twist=False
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
        
        self.decompose_rotation.outBendH.connectTo(nodeHalvingBend.inRotateX1)
        self.decompose_rotation.outBendV.connectTo(nodeHalvingBend.inRotateY1)
        
        cr = cm.O(cmds.createNode("composeRotate"))
        nodeHalvingBend.outRotateX.connectTo(cr.bendH)
        nodeHalvingBend.outRotateY.connectTo(cr.bendV)

        cr.orx.connectTo(dst_bend.rx)
        cr.ory.connectTo(dst_bend.ry)
        cr.orz.connectTo(dst_bend.rz)

        if twist:
            self.decompose_rotation.outRoll.connectTo(cr.roll)


    def setup_driver_axis_orient(
        self,
        driven_joints,
        driver_twist_axis: XYZ
    ):
        """_summary_

        Args:
            decompose_rotate (_cm.O_): _decomposeRotate node_
            compose_rotate (_cm.O_): _composeRotate node_
        """
        # addAttr decompose rotate
        attr_name_driver = "reverseTwistDriver"
        root_twist_joint = driven_joints[0]
        root_twist_joint.addAttr(longName=attr_name_driver, type="bool", keyable=True)
        cmds.setAttr(root_twist_joint.plug(attr_name_driver).name(), e=True, channelBox=True)
        if len(driven_joints) < 1:
            for twist_joint in driven_joints[1:]:
                cmds.addAttr(twist_joint, longName=attr_name_driver, proxy=root_twist_joint.plug(attr_name_driver).name())
                cmds.setAttr(twist_joint.plug(attr_name_driver).name(), e=True, channelBox=True)
        reverse_twist_decompose_rot = root_twist_joint.plug(attr_name_driver)

        # driver
        decompose_rot_axis_orient = mapping_axis_to_axis_orient(driver_twist_axis)
        decompose_rot_rev_axis_orient = mapping_reverse_axis_to_axis_orient(driver_twist_axis)
        choice_decompose_rot_axis_orient = cm.O(cmds.createNode("mue_choiceTransform"))
        reverse_twist_decompose_rot.connectTo(choice_decompose_rot_axis_orient.selector)
        cmds.setAttr(choice_decompose_rot_axis_orient.rotate[0].name(), *decompose_rot_axis_orient)
        cmds.setAttr(choice_decompose_rot_axis_orient.rotate[1].name(), *decompose_rot_rev_axis_orient)
        choice_decompose_rot_axis_orient.outRotate.connectTo(self.axisOrient)


class TwistRotation:
    def __init__(self, compose_rotation):
        self.compose_rotation = compose_rotation


    @property
    def axisOrient(self):
        return self.compose_rotation.plug("axisOrient")

    def setup_axis_orient(
        twist_joints,
        compose_rotate,
        twist_joint_twist_axis: XYZ
    ):
        """_summary_

        Args:
            compose_rotate (_cm.O_): _composeRotate node_
        """
        # addAttr compose rotate
        root_twist_joint = twist_joints[0]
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


def setup_twist_distribution(
    rotate_attr,
    dest_transforms,
    start_transform,
    end_transform,
    reverse_order=False
):
    """Twist Jointの位置に応じて回転を分配する。"""

    def get_position(node):
        return om.MVector(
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

    if length_sq < 1e-12:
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


def halve_rotation(srcRotAttrs, dstNode):
    srcNode = srcRotAttrs[0].split(".")[0]
    transform.duplicate(srcNode, name=dstNode)
    pb = srcNode + "_halveRotate_pb"
    cmds.createNode("pairBlend", name=pb)
    cmds.setAttr(pb + ".rotInterpolation", 1)
    cmds.setAttr(pb + ".weight", 0.5)
    for srcRotAttr, xyz in zip(srcRotAttrs, ["X", "Y", "Z"]):
        cmds.connectAttr(srcRotAttr, pb + f".inRotate{xyz}" + "1")
    
    attribute.connect_attr_xyz(pb + ".outRotate", dstNode + ".rotate")


def halve_rotationY(target, dstNode):
    nodeToHalveOneAxis_ = target + "_halveRotateY_pb"
    cmds.createNode("pairBlend", name=nodeToHalveOneAxis_)
    cmds.setAttr(nodeToHalveOneAxis_ + ".rotInterpolation", 1)
    cmds.setAttr(nodeToHalveOneAxis_ + ".weight", 0.5)
    cmds.connectAttr(target + ".rotateY", nodeToHalveOneAxis_ + ".inRotateY" + "1")
    cmds.connectAttr(nodeToHalveOneAxis_ + ".outRotateY", dstNode + ".rotateY")


def is_identity(target):
    rotation = cmds.getAttr(target + ".rotate")[0]
    for r in rotation:
        if not math.isclose(r, 0, rel_tol=1e-5, abs_tol=1e-5):
            return False
    return True


def mirrored_rotation(target: str, opposite_target):
    """_summary_

    Args:
        target (str): dagNode

    Returns:
        list: mirrored rotation values
    """
    mirrored_target_rot =  cmds.createNode("transform", name=target + "_set_r")
    transform.matchTo(target, mirrored_target_rot)
    matrix = cmds.getAttr(mirrored_target_rot + ".worldMatrix")
    cmMatrix = cm.Matrix(matrix)
    cmMirroredMatrix = cmMatrix.mirror()
    mirrored_rot_in_world = cmMirroredMatrix.asDegrees()
    cmds.setAttr(mirrored_target_rot + ".rx", mirrored_rot_in_world[0])
    cmds.setAttr(mirrored_target_rot + ".ry", mirrored_rot_in_world[1])
    cmds.setAttr(mirrored_target_rot + ".rz", mirrored_rot_in_world[2])
    transform.makeSameParentAs(opposite_target, mirrored_target_rot)
    mirrored_r_values = cmds.getAttr(mirrored_target_rot + ".r")[0]
    cmds.delete(mirrored_target_rot)
    return mirrored_r_values
    
    
def reset_rotation(dagNode):
    cmds.setAttr(dagNode + ".rotateX", 0)
    cmds.setAttr(dagNode + ".rotateY", 0)
    cmds.setAttr(dagNode + ".rotateZ", 0)



"""引数のtransform のrotate は全てdecomposeRotate.rotate をつないでいる"""


def compose_bend_name(transform):
    return "COMPOSE_BEND_" + transform


def compose_half_bend_name(transform):
    return "COMPOSE_HALF_BEND_" + transform


def compose_half_bend_all_twist_name(transform):
    return "COMPOSE_HALF_BEND_ALL_TWIST_" + transform


def compose_twist_name(transform):
    return "COMPOSE_TWIST_" + transform


def _decompose_rotation_to_bend_x(src_attr):
    dr = cm.O(cmds.createNode("decomposeRotate"))
    cr = cm.O(cmds.createNode("composeRotate"))

    src_attr.connectTo(dr.rotate)
    dr.outBendV.connectTo(cr.bendV)
    dr.outBendH.connectTo(cr.bendH)

    return cr.outRotate


def decompose_rotation_to_bend(src_attr, primary_axis=XYZ.X):
    if primary_axis == XYZ.X:
        return _decompose_rotation_to_bend_x(src_attr)

    # decomposeRotate は X を roll 軸として扱うため、
    # primary axis を一度 X として扱える座標系へ変換する。
    src_matrix = cm.O(cmds.createNode("composeMatrix"))
    src_attr.connectTo(src_matrix.inputRotate)

    basis_matrix = cm.O(cmds.createNode("composeMatrix"))

    if primary_axis == XYZ.Y:
        # Y -> X
        basis_matrix.inputRotateZ.set(math.radians(90))
    elif primary_axis == XYZ.Z:
        # Z -> X
        basis_matrix.inputRotateY.set(-math.radians(90))
    else:
        raise ValueError(f"Unsupported primary axis: {primary_axis}")

    basis_inverse = cm.O(cmds.createNode("inverseMatrix"))
    basis_matrix.outputMatrix.connectTo(basis_inverse.inputMatrix)

    # primary axis を X として表した回転へ変換
    to_x_matrix = cm.O(cmds.createNode("multMatrix"))
    basis_matrix.outputMatrix.connectTo(to_x_matrix.matrixIn[0])
    src_matrix.outputMatrix.connectTo(to_x_matrix.matrixIn[1])
    basis_inverse.outputMatrix.connectTo(to_x_matrix.matrixIn[2])

    to_x_decompose = cm.O(cmds.createNode("decomposeMatrix"))
    to_x_matrix.matrixSum.connectTo(to_x_decompose.inputMatrix)

    # X-primary として twist を除去
    bend_x = _decompose_rotation_to_bend_x(
        to_x_decompose.outputRotate
    )

    bend_x_matrix = cm.O(cmds.createNode("composeMatrix"))
    bend_x.connectTo(bend_x_matrix.inputRotate)

    # 元の primary axis の座標系へ戻す
    from_x_matrix = cm.O(cmds.createNode("multMatrix"))
    basis_inverse.outputMatrix.connectTo(from_x_matrix.matrixIn[0])
    bend_x_matrix.outputMatrix.connectTo(from_x_matrix.matrixIn[1])
    basis_matrix.outputMatrix.connectTo(from_x_matrix.matrixIn[2])

    result = cm.O(cmds.createNode("decomposeMatrix"))
    from_x_matrix.matrixSum.connectTo(result.inputMatrix)

    return result.outputRotate


def decompose_rotation_to_half_bend(
    transform: str,
    decompose_rotation_name: str,
    compose_half_bend_name: str,
    destTransform: str = None):
    """回転から曲げ回転を半分にした値を抽出する
    ツイストしない
    主に首、肩、上腕、大腿
    Args:
        transform (str: nodeType=transform or joint): 回転が曲げに分解されるノード
        decompose_rotation_name (str: nodeType=decomposeRotate): プラグイン
        compose_half_bend_name (str: nodeType=composeRotate): プラグイン
        destTransform (str: nodeType=transform or joint, optional): 曲げ回転の半分の値を受け取るノード。Defaults to None.
    """
    nodeHalvingBend = "halve_" + transform + "_bend"
    cmds.createNode("pairBlend", name=nodeHalvingBend)
    
    cmds.setAttr(nodeHalvingBend + ".rotInterpolation", 1)  # quaternions
    cmds.setAttr(nodeHalvingBend + ".weight", 0.5)
    
    cmds.connectAttr(decompose_rotation_name + ".outBendH", nodeHalvingBend + ".inRotateX1")
    cmds.connectAttr(decompose_rotation_name + ".outBendV", nodeHalvingBend + ".inRotateY1")

    

    cmds.createNode("composeRotate", name=compose_half_bend_name)
    cmds.connectAttr(nodeHalvingBend + ".outRotateX", compose_half_bend_name + ".bendH")
    cmds.connectAttr(nodeHalvingBend + ".outRotateY", compose_half_bend_name + ".bendV")

    if destTransform:
        attribute.connect_attr_xyz(compose_half_bend_name + ".outRotate", destTransform + ".rotate")


def decompose_rotation_to_half_bend_all_twist(
    transform: str,
    decompose_rotation_name: str,
    compose_half_bend_all_twist_name: str,
    destTransform: str = None):
    """
    回転の曲げ成分のみを半分にする
    主に手首、足首

    Args:
        transform (str: nodeType=transform or joint): 回転が曲げに分解されるノード\n
        decompose_rotation_name (str: nodeType=decomposeRotate): プラグイン\n
        compose_half_bend_all_twist_name (str: nodeType=composeRotate): プラグイン\n
        destTransform (str: nodeType=transform or joint, optional):
            回転の曲げ成分のみを半分にした値を受け取るノード。Defaults to None.
    """
    decompose_rotation_to_half_bend(transform, decompose_rotation_name, compose_half_bend_all_twist_name, destTransform)
    cmds.connectAttr(decompose_rotation_name + ".outRoll", compose_half_bend_all_twist_name + ".roll")
    if destTransform:
        attribute.connect_attr_xyz(compose_half_bend_all_twist_name + ".outRotate", destTransform + ".rotate")
    cmds.setAttr(compose_half_bend_all_twist_name + ".reverseOrder", 1)