import math

import maya.cmds as cmds
from maya.api import OpenMaya as om

from ..dependencies import cymel as cm

from . import transform, attribute
from ..constants import XYZ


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


def decompose(src_node, axis_orient=None):
    """_src_node.r->decomposeRotate.r_

    後々axis_orientをセットするから引数として与える必要は無いと思うが、

    使いまわしの判定で重要になるかもしれないので今は残しておく。

    Args:
        src_node (_cm.Transform_): _description_
        axis_orient (_type_, optional): _degrees_.

    Returns:
        _type_: _description_
    """
    dr_name = src_node.name()+"_decomposeRotate"
    if cmds.objExists(dr_name):
        dr = cm.O(dr_name)
        src_plug = dr.rotate.source()    # driver.r etc...
        is_same_src = src_plug == src_node.r
        if is_same_src and axis_orient is None and is_equal_list(dr.axisOrient.get(), [0, 0, 0]):
            return DecomposedRotation(dr)
        is_same_axis_orient = is_equal_list(cm.E(dr.axisOrient.get()).asD(), axis_orient)
        if is_same_src and is_same_axis_orient:
            return DecomposedRotation(dr)
    dr = cm.O(cmds.createNode("decomposeRotate", name=dr_name))
    src_node.r.connectTo(dr.rotate)
    if axis_orient:
        cmds.setAttr(dr.name() + ".axisOrient", *axis_orient)
    return DecomposedRotation(dr)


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


    def to_twists(
        self,
        dst_twists: list,
        start,
        end,
        axis_orient,
        reverse_order=False
    ):
        cr = cm.O(cmds.createNode("composeRotate"))
        cmds.setAttr(cr.name() + ".axisOrient", *axis_orient)
        self.decompose_rotation.outRoll.connectTo(cr.roll)
        setup_twist_distribution(cr.outRotate, dst_twists, start, end, reverse_order)


    def to_half_bend(
        self,
        dst_bend: str = None,
        twist=False):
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