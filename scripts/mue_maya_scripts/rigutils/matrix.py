from maya import cmds

import cymel.main as cm

from . import node
from . import attribute
from . import transform


def compose_translation_matrix(srcNode, compose_matrix_name):
    cmds.createNode("composeMatrix", name=compose_matrix_name, skipSelect=True)
    cmds.connectAttr(srcNode + ".translate", compose_matrix_name + ".inputTranslate")


def localize_translation_matrix_in_same_space_as(dstNode, srcNode, node_with_matrixIn_attr, maintainOffset=False):
    if maintainOffset:
        offsetMatrix = offset_matrix(dstNode, srcNode)
        cmds.setAttr(node_with_matrixIn_attr + f".matrixIn[0]", offsetMatrix, type="matrix")
        indexMatrixIn = 1
    else:
        indexMatrixIn = 0        
    compose_matrix_name = "COMPOSE_TRANSLATION_MATRIX_" + srcNode
    compose_translation_matrix(srcNode, compose_matrix_name)
    
    parental_attrs_for_localization = attribute.get_parental_attrs_for_localization(srcNode, dstNode)
    attrs_for_localization = [compose_matrix_name + ".outputMatrix"] + parental_attrs_for_localization
    
    attribute.connect_attrs_to_array_attr(node_with_matrixIn_attr + ".matrixIn", attrs_for_localization, indexMatrixIn)


def localize_translation_matrix_in_world_space(srcNode, nodeWithMatrixIn):
    compose_translation_matrix_name = "COMPOSE_TRANSLATION_MATRIX_" + srcNode
    compose_translation_matrix(srcNode, compose_translation_matrix_name)
    cmds.connectAttr(compose_translation_matrix_name + ".outputMatrix", nodeWithMatrixIn + ".matrixIn[0]")
    cmds.connectAttr(srcNode + ".parentMatrix", nodeWithMatrixIn + ".matrixIn[1]")




def compose_scale_matrix(srcNode, compose_matrix_name=None):
    if compose_matrix_name == None:
        compose_matrix_name = "compose_" + srcNode + "_scale_matrix"
    node.create("composeMatrix", name=compose_matrix_name)
    try:
        cmds.connectAttr(srcNode + ".scale", compose_matrix_name + ".inputScale")
        return compose_matrix_name
    except:
        return compose_matrix_name


def compose_rotation_scale_matrix(srcNode, compose_matrix_name):
    cmds.createNode("composeMatrix", name=compose_matrix_name, skipSelect=True)
    cmds.connectAttr(srcNode + ".rotate", compose_matrix_name + ".inputRotate")
    cmds.connectAttr(srcNode + ".scale", compose_matrix_name + ".inputScale")
    

def localize_rotation_scale_matrix_in_same_space_as(
    dstNode: str,
    srcNode: str,
    node_with_matrixIn_attr: str,
    maintainOffset=False):
    if maintainOffset:
        offsetMatrix = offset_matrix(dstNode, srcNode)
        cmds.setAttr(node_with_matrixIn_attr + f".matrixIn[0]", offsetMatrix, type="matrix")
        indexMatrixIn = 1
    else:
        indexMatrixIn = 0        
    compose_matrix_name = "COMPOSE_ROTATION_SCALE_MATRIX_" + srcNode
    compose_rotation_scale_matrix(srcNode, compose_matrix_name)
    
    parental_attrs_for_localization = attribute.get_parental_attrs_for_localization(srcNode, dstNode)
    attrs_for_localization = [compose_matrix_name + ".outputMatrix"] + parental_attrs_for_localization

    attribute.connect_attrs_to_array_attr(node_with_matrixIn_attr + ".matrixIn", attrs_for_localization, indexMatrixIn)


def compose_rotation_matrix(srcNode: str, compose_matrix_name: str):
    cmds.createNode("composeMatrix", name=compose_matrix_name, skipSelect=True)
    cmds.connectAttr(srcNode + ".rotate", compose_matrix_name + ".inputRotate")


def localize_rotation_matrix_in_same_space_as(
    dstNode: str,
    srcNode: str,
    node_with_matrixIn_attr: str,
    maintainOffset=False):
    if maintainOffset:
        offsetMatrix = offset_matrix(dstNode, srcNode)
        cmds.setAttr(node_with_matrixIn_attr + f".matrixIn[0]", offsetMatrix, type="matrix")
        indexMatrixIn = 1
    else:
        indexMatrixIn = 0        
    compose_matrix_name = "COMPOSE_ROTATION_MATRIX_" + srcNode
    compose_rotation_matrix(srcNode, compose_matrix_name)
    
    parental_attrs_for_localization = attribute.get_parental_attrs_for_localization(srcNode, dstNode)
    attrs_for_localization = [compose_matrix_name + ".outputMatrix"] + parental_attrs_for_localization

    attribute.connect_attrs_to_array_attr(node_with_matrixIn_attr + ".matrixIn", attrs_for_localization, indexMatrixIn)


def localize_matrix_in_same_space_as(
    dstNode: str,
    srcNode: str,
    nodeWithMatrixIn: str,
    maintainOffset=False):
    if maintainOffset:
        offsetMatrix = offset_matrix(dstNode, srcNode)
        cmds.setAttr(nodeWithMatrixIn + ".matrixIn[0]", offsetMatrix, type="matrix")
        indexMatrixIn = 1
    else:
        indexMatrixIn = 0
    parental_attrs_for_localization =  attribute.get_parental_attrs_for_localization(srcNode, dstNode)
    parental_attrs_for_localization.insert(0, srcNode + ".matrix")
    attribute.connect_attrs_to_array_attr(nodeWithMatrixIn + ".matrixIn", parental_attrs_for_localization, indexMatrixIn)


# matrix_in_target_space(transform_, target_space: str)
def offset_matrix(driven, driver) -> list:
    """referenceNode と同一空間にしたときのtransform_ のmatrix を取得する"""
    nodeToGetOffsetMatrix = "tmp"
    transform.duplicate(driven, nodeToGetOffsetMatrix)
    try:
        
        cmds.parent(nodeToGetOffsetMatrix, driver)
    except:
        pass
    offsetMatrix = cmds.getAttr(nodeToGetOffsetMatrix + ".matrix")
    transform.delete(nodeToGetOffsetMatrix)
    return cm.M(offsetMatrix)