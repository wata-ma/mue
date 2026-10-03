from __future__ import annotations

from maya import cmds
from maya.api import OpenMaya as om2

import cymel.main as cm

from ..constants import XYZ
from .import dagNode
from .import joint
from .import nurbsCurves
from .import translation
from .import rotation


def get_world_pos(node):
    return cm.Matrix(node.worldMatrix.get()).asT()

def get_world_axis(node, axis: XYZ):
    """
    axis:
        0 = X
        1 = Y
        2 = Z
    """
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


def mirror_pos(target, target_opposite, target_parent):

    target_opposite_mat = cm.Matrix(target_opposite.worldMatrix.get())
    target_mat = target_opposite_mat.mirror()
    target_parent_mat = cm.Matrix(target_parent.worldInverseMatrix.get())
    target_pos = (target_mat * target_parent_mat).asT()
    target.t.set(target_pos)


def a_to_b_vector(node_a, node_b):
    return (cm.Matrix(node_b.worldMatrix.get()).asT() - cm.Matrix(node_a.worldMatrix.get())).asT()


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
    """transformのシェイプを除く子階層を無視して複製"""
    
    if cmds.objExists(name):
        return
    # transformがシェイプを持っていてもduplicatedNodesには含まれない
    duplicatedNodes = cmds.duplicate(transform, name=name, renameChildren=True)
    if len(duplicatedNodes) == 1:
        return cm.O(duplicatedNodes[0])
    cmds.delete(duplicatedNodes[1:])
    return cm.O(duplicatedNodes[0])


def create_transform_curve_text(nodeName, text="Hello Maya!!"):
    list = cmds.textCurves(f='Times-Roman', t=text, name=nodeName)
    textTransform = list[0]
    cmds.delete(list[1])
    cmds.makeIdentity(textTransform, apply=True)
    renamedTextTransform = cmds.rename(textTransform, textTransform.replace("Shape", ""))
    tmp = dagNode.listChildren(renamedTextTransform)
    TextTransformChildren = dagNode.listChildren(tmp)
    combine_transform_curves(TextTransformChildren, renamedTextTransform)
    
    renamedTextTransformShapes = nurbsCurves.get_nurbs_curves(renamedTextTransform)
    nurbsCurves.rename(renamedTextTransformShapes)
    for child in cmds.listRelatives(renamedTextTransform, children=True, type="transform"):
        cmds.delete(child)
    return renamedTextTransform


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

# 下のコードを実行したファイルをレファレンス化すると、レファレンス先でバグる
def combine_transform_curves(transformCurves, result_node_name):
    cmds.createNode("transform", name=result_node_name)
    for transform_curve in transformCurves:
        shapes = nurbsCurves.get_nurbs_curves(transform_curve)
        cmds.parent(shapes, result_node_name, s=True, r=True)
        cmds.delete(transform_curve)
#
# レファレンス先で combinedNodeNameがレファレンス化されない
# shapesは全てレファレンス化される
# shapes = nurbsCurves.get_nurbs_curves(transform_curve) の shape[0]がcombinedNodeNameの子になる
# それ以外の shapeは fosterParentの子になる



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


def mirror_transform(target, name):
    duplicate(target, name)
    matrix = cmds.getAttr(name + ".matrix")
    cmMatrix = cm.Matrix(matrix)
    cmMirroredMatrix = cmMatrix.mirror()
    cmVector = cmMirroredMatrix.asTranslation()
    x = cmVector.x
    y = cmVector.y
    z = cmVector.z
    cmds.setAttr(name + ".translateX", x)
    cmds.setAttr(name + ".translateY", y)
    cmds.setAttr(name + ".translateZ", z)
    # TODO mirror rotate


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


def transform_has_nurbs_curve(transform):
    transformChildren = nurbsCurves.get_nurbs_curves(transform)
    if not transformChildren:
        return False
    for transformChild in transformChildren:
        if cmds.nodeType(transformChild) == "nurbsCurve":
            return True
        else:
            continue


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
