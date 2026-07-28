from __future__ import annotations
from typing import List

from maya import cmds

import dagNode


class Attribute:
    def __init__(self, name: str):
        self.name = name
    
    def get(self):
        return cmds.getAttr(self.name)

    def set(self, value):
        cmds.setAttr(self.name, value)

    def connectTo(self, attr: Attribute):
        cmds.connectAttr(self.name, attr.name)

def RST_attr(transform):
    return [
        transform + ".translateX",
        transform + ".translateY",
        transform + ".translateZ",
        transform + ".rotateX",
        transform + ".rotateY",
        transform + ".rotateZ",
        transform + ".scaleX",
        transform + ".scaleY",
        transform + ".scaleZ"
    ]
    
def get_source_attr(dstAttr):
    source = cmds.listConnections(dstAttr, s=True, d=False, exactType=True, plugs=True)
    if not source:
        return []
    return source[0]


def get_destination_attrs(srcAttr):
    """return node.attr"""
    destinations = cmds.listConnections(srcAttr, s=False, d=True, exactType=True, plugs=True)
    if not destinations:
        return []
    return destinations


def get_dynamic_attrs(node: str):
    attrsList = cmds.listAttr(node, userDefined=True)
    if not attrsList:
        return None
    return [node + "." + attr for attr in attrsList]


def get_connectable_array_attr_index(arrayAttr: str, searchForFrom=1):
    """接続できるアトリビュートの添え字を返す\n
    ex:\n
    test_joint.matrix -> test_multMatrix.matrixIn[1]\n
    test_joint.matrix -> test_multMatrix.matrixIn[2]\n
    test_joint.matrix -> test_multMatrix.matrixIn[4]\n

    attributeArray.connectableIndex("test_multMatrix.matrixIn", searchForFrom=0)\n
    result: 0\n
    attributeArray.connectableIndex("test_multMatrix.matrixIn", searchForFrom=1)\n
    result: 3\n
    """
    while cmds.connectionInfo(arrayAttr + f"[{searchForFrom}]", isDestination=True):
        searchForFrom += 1
    return searchForFrom


def get_parental_attrs_for_localization(srcNode: str, dstNode: str) -> List[str]:
    srcAncestors = dagNode.listAncestors(srcNode)
    dstAncestors = dagNode.listAncestors(dstNode)
    
    parentalMatrixAttrs = [node + ".matrix" for node in srcAncestors if not node in dstAncestors]

    inverseMatrixAttrs = list(reversed([node + ".inverseMatrix" for node in dstAncestors if not node in srcAncestors]))

    return parentalMatrixAttrs + inverseMatrixAttrs


def replace_rename_dynamic_attrs(attrs, replaceChar, toChar):
    """
    attrs = (L_hand_rig_ctrl.open, L_hand_rig_ctrl.hold)
    
    attributeUserDefined.replaceRename(attrs, replaceChar="L_", toChar="R_")
    # result: (R_hand_rig_ctrl.open, R_hand_rig_ctrl.hold)
    
    attributeUserDefined.replaceRename(attrs, replaceChar="hold", toChar="rock")
    # result: (R_hand_rig_ctrl.open, R_hand_rig_ctrl.rock)
    
    attributeUserDefined.replaceRename(attrs, replaceChar="L_hand_rig_ctrl", toChar="C_middleHand_rig_jnt")
    # result: (C_middleHand_rig_jnt.open, C_middleHand_rig_jnt.hold)

    """
    for attr in attrs:
        attrName = attr.split(".")[1:][0]
        if replaceChar in attrName:
            cmds.renameAttr(attr, attrName.replace(replaceChar, toChar))


def connect_attr_xyz(srcAttr, dstAttr):
    for i in ["X", "Y", "Z"]:
        cmds.connectAttr(srcAttr + i, dstAttr + i)


def connect_attrs_to_array_attr(arrayAttr: str, srcAttrs: list, indexStartFrom: int):
    """arrayAttr = node.attr"""
    for i, srcAttr in enumerate(srcAttrs, start=indexStartFrom):
        cmds.connectAttr(srcAttr, arrayAttr + f"[{i}]")


def node(attr: str):
    return attr.split(".")[0]
