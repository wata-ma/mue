import math

import maya.cmds as cmds
from maya.api import OpenMaya as om

from ..dependencies import cymel as cm

from . import transform, attribute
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


def is_identity(target):
    rotation = cmds.getAttr(target + ".rotate")[0]
    for r in rotation:
        if not math.isclose(r, 0, rel_tol=1e-5, abs_tol=1e-5):
            return False
    return True


def reset_rotation(dagNode):
    cmds.setAttr(dagNode + ".rotateX", 0)
    cmds.setAttr(dagNode + ".rotateY", 0)
    cmds.setAttr(dagNode + ".rotateZ", 0)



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
