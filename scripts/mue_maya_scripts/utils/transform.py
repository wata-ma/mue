from __future__ import annotations
import json
from typing import Union


from maya import cmds
from maya.api import OpenMaya as om2

import cymel.main as cm

import dagNode
import joint
import nurbsCurve
import nurbsCurves
import attribute
import translation
import rotation
import matrix


def get_distance(node_a, node_b) -> float:
    return (cm.Matrix(node_b.worldMatrix.get()).asT() - cm.Matrix(node_a.worldMatrix.get()).asT()).length()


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
    
def duplicate_transform(transform: str, name: str):
    """transformのシェイプを除く子階層を無視して複製"""
    
    if cmds.objExists(name):
        return
    # transformがシェイプを持っていてもduplicatedNodesには含まれない
    duplicatedNodes = cmds.duplicate(transform, name=name, renameChildren=True)
    if len(duplicatedNodes) == 1:
        return
    cmds.delete(duplicatedNodes[1:])

class WMTransform(cm.nt.Transform):
    def __init__(self, name: str):
        self.name = name
    
    def apply_space_node(self, node_type, name):
        tmp = self.name + "TMP"
        cmds.createNode(node_type, name=tmp)
        cmds.matchTransform(tmp, self.name)
        # TODO  transform_ がworld 空間の場合エラー
        makeSameParentAs(self.name, tmp)
        cmds.parent(self.name, tmp)
        if node_type == "joint":
            # TODO jointOrient に数値を入れないとき
            cmds.setAttr(tmp + ".drawStyle", 2)  # 2=None
            cmds.makeIdentity(tmp, apply=True)
        cmds.rename(tmp, name)
        
    def delete(self):
        """
        引数で選択したノードだけを削除する。
        そのノードの子は削除されず、階層は削除されるノードの親に移る。
        
        shapeは削除されないの?ていうツッコミがある。
        →ノードの子がシェイプの場合にはそのシェイプは削除されない。
        っていう矛盾。
        """
        children = list_transform_children(self.name)
        origParent = dagNode.listParents(self.name)
        for child in children:
            if origParent:
                cmds.parent(child, origParent[0])
            else:
                cmds.parent(child, world=True)
        cmds.delete(self.name)


    def duplicate(self, name: str):
        """transformのシェイプを除く子階層を無視して複製"""
        
        if cmds.objExists(name):
            return
        # transformがシェイプを持っていてもduplicatedNodesには含まれない
        duplicatedNodes = cmds.duplicate(self.name, name=name, renameChildren=True)
        if len(duplicatedNodes) == 1:
            return
        cmds.delete(duplicatedNodes[1:])

def matrix_constrain_transform(ctrl, driven):
    cons_translation_node = "CONSTRAIN_TRANSLATION_" + driven
    mm = cmds.createNode("multMatrix")
    dm = cmds.createNode("decomposeMatrix")
    matrix.localize_matrix_in_same_space_as(driven, ctrl, mm)
    cmds.connectAttr(mm + ".matrixSum", dm + ".inputMatrix")
    attribute.connect_attr_xyz(dm + ".outputTranslate", driven + ".translate")
    
    mm = cmds.createNode("multMatrix")
    dm = cmds.createNode("decomposeMatrix")
    
    matrix.localize_matrix_in_same_space_as(driven, ctrl, mm)
    cmds.connectAttr(mm + ".matrixSum", dm + ".inputMatrix")

    attribute.connect_attr_xyz(dm + ".outputRotate", driven + ".rotate")
    attribute.connect_attr_xyz(dm + ".outputScale", driven + ".scale")
    





        


"""子にnurbsCurveを持つtransform, またはjointのためのモジュール"""


def create_transform_curve(shape="circle", parent=None) -> str:
    transformCurves_ = _makeFromJson(shape)
    combine_transform_curves(transformCurves_, "name")
    nurbsCurves_ = nurbsCurves.get_nurbs_curves("name")
    nurbsCurves.changeParentFor(parent, nurbsCurves_)
    nurbsCurves.rename(nurbsCurves_)
    cmds.delete("name")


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

def create_transform_curve_from_json(curve_info_json):
    with open(f"{curve_info_json}", "r") as f:
        jsn = json.load(f)[0]
        curve_name = jsn["name"]
        if jsn["form"] == 0:
            per = False
        else:
            per = True
        if cmds.objExists(curve_name):
            curve_name_tmp = curve_name + "TMP"
            cmds.curve(
                name=curve_name_tmp,
                per=per,
                p=jsn["points"],
                d=jsn["degree"],
                k=jsn["knots"])
            shapes = cmds.listRelatives(curve_name_tmp, shapes=True, children=True)
            cmds.parent(shapes, curve_name, s=True, r=True)
            cmds.delete(curve_name_tmp)
        else:
            cmds.curve(
                name=curve_name,
                per=per,
                p=jsn["points"],
                d=jsn["degree"],
                k=jsn["knots"])
        shapes = cmds.listRelatives(curve_name, shapes=True, children=True)
        for shape in shapes:
            cmds.rename(shape, curve_name + "Shape")

def _makeFromJson(shape="circle"):
    """
    mayaのシーン上に呼び出す
    coneを引数に入れれば、cone1.json,cone2.json,...が呼び出される
    Returns:
        list: ["transform", "transform", "transform",...]
    """
    curves = []
    for curve_file in nurbsCurve.curveInfoFiles(shape):
        print(curve_file)
        with open(f"{curve_file}", "r") as f:
            jsn = json.load(f)[0]
            if jsn["form"] == 0:
                curve = cmds.curve(name=jsn["name"],
                                   per=False,
                                   p=jsn["points"],
                                   d=jsn["degree"],
                                   k=jsn["knots"])             
                curves.append(curve)            
            else:
                curve = cmds.curve(name=jsn["name"],
                                   per=True,
                                   p=jsn["points"],
                                   d=jsn["degree"],
                                   k=jsn["knots"])
                curves.append(curve)
    return curves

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



def delete_transform(transform: str):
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


def duplicate_transform(transform: str, name: str):
    """transformのシェイプを除く子階層を無視して複製"""
    
    if cmds.objExists(name):
        return
    # transformがシェイプを持っていてもduplicatedNodesには含まれない
    duplicatedNodes = cmds.duplicate(transform, name=name, renameChildren=True)
    if len(duplicatedNodes) == 1:
        return
    cmds.delete(duplicatedNodes[1:])


def mirror_transform(target, name):
    duplicate_transform(target, name)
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


def rotate_transforms_evenly(rotateAttr, destTransforms):

    numTransforms = len(destTransforms)

    for i, dstNode in enumerate(destTransforms, start=1):
        pairBlend = "" + dstNode + "_blendRotation_pb"
        cmds.createNode("pairBlend", pairBlend)

        cmds.connectAttr(rotateAttr, pairBlend + ".inRotate1")
        attribute.connect_attr_xyz(pairBlend + ".outRotate", dstNode + ".rotate")

        cmds.setAttr(pairBlend + ".weight",
                     (numTransforms + 1 - i)/(numTransforms + 1))
        cmds.setAttr(pairBlend + ".rotInterpolation", 1)
        i += 1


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
