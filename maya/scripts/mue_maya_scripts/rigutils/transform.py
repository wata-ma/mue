from __future__ import annotations

from maya import cmds

from ..dependencies import cymel as cm

from . import dagNode
from . import rotation

from .. constants import XYZ


def get_mirror_flip_axis(
    matrix,
    primary_axis: XYZ = XYZ.X,
    mirror_axis: XYZ = XYZ.X,
    tolerance: float = 1e-6,
) -> XYZ:
    """
    Primary Axis Mirrorで反転するローカル軸を取得する。

    Primary Axis以外の軸から、
    Z > Y > X の優先順位で反転軸を選択する。
    """
    return next(
        axis
        for axis in (XYZ.Z, XYZ.Y, XYZ.X)
        if axis != primary_axis
    )


def get_mirror_axis_signs(
    matrix,
    behavior: bool = True,
    primary_axis: XYZ = XYZ.X,
    mirror_axis: XYZ = XYZ.X,
) -> tuple[int, int, int]:
    """
    鏡映後のローカル軸に適用する符号を取得する。
    """
    if behavior:
        return (-1, -1, -1)

    flip_axis = get_mirror_flip_axis(
        matrix,
        primary_axis=primary_axis,
        mirror_axis=mirror_axis,
    )

    return tuple(
        -1 if axis == flip_axis else 1
        for axis in XYZ
    )



def get_axis_signs_between(
    source_matrix,
    target_matrix,
    mirror_axis: XYZ = XYZ.X,
    tolerance: float = 1e-4,
) -> tuple[int, int, int]:
    """左右の基準座標系から鏡映後のローカル軸の符号を取得する。

    対応するローカル軸が平行または反平行の場合に限る。
    回転行列は右手系を前提とする。
    """
    if not 0 <= tolerance < 1:
        raise ValueError("Mirror tolerance must be in [0, 1).")

    source_rm = cm.Matrix(source_matrix).asRM()
    target_rm = cm.Matrix(target_matrix).asRM()

    signs = []

    for axis in XYZ:
        index = axis.value

        dot = sum(
            source_rm.getElem(index, col)
            * target_rm.getElem(index, col)
            * (-1 if col == mirror_axis.value else 1)
            for col in range(3)
        )

        if not abs(abs(dot) - 1.0) <= tolerance:
            raise ValueError(
                f"Mirror axis mismatch: "
                f"{axis.name}, dot={dot:.8f}"
            )

        signs.append(1 if dot > 0 else -1)

    if signs[0] * signs[1] * signs[2] != -1:
        raise ValueError(
            f"Invalid mirror signs: {signs}"
        )

    return tuple(signs)


def mirror_matrix(
    matrix,
    behavior: bool = True,
    primary_axis: XYZ = XYZ.X,
    mirror_axis: XYZ = XYZ.X,
    reference_matrix=None,
):
    """
    Behavior Mirror / Primary Axis Mirrorを行う。

    Args:
        matrix:
            ミラー対象のWorld Matrix。
        behavior:
            True: Behavior Mirror
            False: Primary Axis Mirror
        primary_axis:
            Primary Axis Mirrorで維持するローカル軸。
        mirror_axis:
            ミラー平面の法線となるワールド軸。
        reference_matrix:
            反転軸の判定に使用する初期World Matrix。
            Noneの場合はmatrixを使用する。

    Return:
        cm.Matrix
    """
    matrix = cm.Matrix(matrix)

    if reference_matrix is None:
        reference_matrix = matrix

    local_signs = get_mirror_axis_signs(
        reference_matrix,
        behavior=behavior,
        primary_axis=primary_axis,
        mirror_axis=mirror_axis,
    )

    world_signs = tuple(
        -1 if axis == mirror_axis else 1
        for axis in XYZ
    )

    local_flip_matrix = cm.Matrix.makeS(local_signs)
    reflection_matrix = cm.Matrix.makeS(world_signs)

    return local_flip_matrix * matrix * reflection_matrix


def get_world_pos(node):
    return cm.Matrix(node.worldMatrix.get()).asT()


def get_world_axis(node, axis: XYZ):
    matrix = cm.M(
        cmds.xform(node, query=True, worldSpace=True, matrix=True)
    )



    local_axes = (
        cm.Vector(1.0, 0.0, 0.0),
        cm.Vector(0.0, 1.0, 0.0),
        cm.Vector(0.0, 0.0, 1.0),
    )

    rotation_matrix = matrix.asRM()

    world_axis = local_axes[axis.value].xform3(rotation_matrix)

    return world_axis.normal()


def a_to_b_vector(node_a, node_b):
    return cm.Matrix(node_b.worldMatrix.get()).asT() - cm.Matrix(node_a.worldMatrix.get()).asT()


def get_distance(node_a, node_b) -> float:
    return a_to_b_vector(node_a, node_b).length()


def apply_space_node(transform, node_type, name):
    tmp = transform + "TMP"
    cmds.createNode(node_type, name=tmp)
    cmds.matchTransform(tmp, transform)
    # TODO  transform_ がworld 空間の場合エラー
    makeSameParentAs(transform, tmp)
    cmds.parent(transform, tmp)
    if node_type == "joint":
        # TODO jointOrient に数値を入れないとき
        cmds.setAttr(tmp + ".drawStyle", 2)  # 2=None
        cmds.makeIdentity(tmp, apply=True)
    cmds.rename(tmp, name)


def duplicate(transform: str, name: str):
    """子階層を含めず、指定ノードだけを複製する。"""

    if cmds.objExists(name):
        return

    duplicated = cmds.duplicate(
        transform,
        name=name,
        parentOnly=True,
    )[0]

    return cm.O(duplicated)


def delete(transform: str):
    """
    引数で選択したノードだけを削除する。
    そのノードの子は削除されず、階層は削除されるノードの親に移る。
    
    shapeは削除されないの?ていうツッコミがある。
    →ノードの子がシェイプの場合にはそのシェイプは削除されない。
    っていう矛盾。
    """
    children = list_transform_children(transform)
    origParent = dagNode.listParents(transform)
    for child in children:
        if origParent:
            cmds.parent(child, origParent[0])
        else:
            cmds.parent(child, world=True)
    cmds.delete(transform)


def list_transform_children(transform: str):
    """transform, jointのみ取得"""
    allChildren = dagNode.listChildren(transform)
    return [child for child in allChildren if dagNode.isTransform(child)]


def makeSameParentAs(dstTransform, transform):
    dstParent = dagNode.listParents(dstTransform)
    transformParent = dagNode.listParents(transform)
    if not dstParent and not transformParent:
        return
    if not dstParent:
        cmds.parent(transform, world=True)
        return

    cmds.parent(transform, dstParent[0])


def matchTo(dstTransform, transform):
    origParent = dagNode.listParents(transform)
    cmds.parent(transform, dstTransform)
    reset(transform)
    if not origParent:
        cmds.parent(transform, world=True)
        return
    cmds.parent(transform, origParent[0])


def reset(transform):
    _reset_translation(transform)
    rotation.reset_rotation(transform)
    cmds.setAttr(transform + ".scaleX")
    cmds.setAttr(transform + ".scaleY")
    cmds.setAttr(transform + ".scaleZ")
    if cmds.nodeType(transform) == "joint":
        cmds.setAttr(transform + ".jointOrientX", 0)
        cmds.setAttr(transform + ".jointOrientY", 0)
        cmds.setAttr(transform + ".jointOrientZ", 0)


def _reset_translation(dagNode):
    cmds.setAttr(dagNode + ".translateX", 0)
    cmds.setAttr(dagNode + ".translateY", 0)
    cmds.setAttr(dagNode + ".translateZ", 0)
