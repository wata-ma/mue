from __future__ import annotations

from maya import cmds
from maya.api import OpenMaya as om2

from ..dependencies import cymel as cm

from . import dagNode
from . import joint
from . import translation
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

    Primary Axis以外の軸のうち、
    ミラー平面の法線に最も平行な軸を選択する。

    同程度の場合は Z > Y > X の順に優先する。
    """
    rotation_matrix = cm.Matrix(matrix).asRM()

    candidates = [
        axis
        for axis in (XYZ.Z, XYZ.Y, XYZ.X)
        if axis != primary_axis
    ]

    alignments = {
        axis: abs(
            rotation_matrix.getElem(
                axis.value,
                mirror_axis.value,
            )
        )
        for axis in candidates
    }

    max_alignment = max(alignments.values())

    return next(
        axis
        for axis in candidates
        if max_alignment - alignments[axis] <= tolerance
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



"""
def combine_transform_curves(transformCurves, combinedNodeName):
    for transform_curve in transformCurves:
        shapes = nurbsCurves.get_nurbs_curves(transform_curve)
        try:
            cmds.parent(shapes, transformCurves[0], s=True, r=True)
            cmds.delete(transform_curve)
        except:
            pass
    cmds.rename(transformCurves[0], combinedNodeName)
"""    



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


def freeze_transform(transform: str, translate=True, rotate=True, scale=True):
    """子をフリーズしないfreezeTransform"""
    children = list_transform_children(transform)
    if not children:
        cmds.makeIdentity(transform, translate=translate, rotate=rotate, scale=scale, apply=True)
        return
    for child in children:
        cmds.parent(child, world=True)
    cmds.makeIdentity(transform, translate=translate, rotate=rotate, scale=scale, apply=True)
    for child in children:
        cmds.parent(child, transform)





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
    translation.reset(transform)
    rotation.reset_rotation(transform)
    cmds.setAttr(transform + ".scaleX")
    cmds.setAttr(transform + ".scaleY")
    cmds.setAttr(transform + ".scaleZ")
    if cmds.nodeType(transform) == "joint":
        cmds.setAttr(transform + ".jointOrientX", 0)
        cmds.setAttr(transform + ".jointOrientY", 0)
        cmds.setAttr(transform + ".jointOrientZ", 0)

def reset_SRT(transform, reset_joint_orient=False):
    translation.reset(transform)
    rotation.reset_rotation(transform)
    cmds.setAttr(transform + ".scaleX")
    cmds.setAttr(transform + ".scaleY")
    cmds.setAttr(transform + ".scaleZ")
    if reset_joint_orient:
        joint.reset_joint_orient(transform)
        
def unlock(transform):
    cmds.setAttr(transform + ".translateX", lock=False)
    cmds.setAttr(transform + ".translateY", lock=False)
    cmds.setAttr(transform + ".translateZ", lock=False)
    
    cmds.setAttr(transform + ".rotateX", lock=False)
    cmds.setAttr(transform + ".rotateY", lock=False)
    cmds.setAttr(transform + ".rotateZ", lock=False)
    
    cmds.setAttr(transform + ".scaleX", lock=False)
    cmds.setAttr(transform + ".scaleY", lock=False)
    cmds.setAttr(transform + ".scaleZ", lock=False)
    

def get_position_vector_in_world_space(transform) -> om2.MVector:
    node_raw = cmds.xform(transform, query=True, worldSpace=True, translation=True)
    return om2.MVector(node_raw[0], node_raw[1], node_raw[2])

def reset_scale(dagNode):
    cmds.setAttr(dagNode + ".scaleX", 1)
    cmds.setAttr(dagNode + ".scaleY", 1)
    cmds.setAttr(dagNode + ".scaleZ", 1)