from maya import cmds

import cymel.core as cm

import attribute
import matrix
import node
import transform


def matrix_constrain_translation(srcNode, dstNode, compose_T_matrix=False):
    """
    srcNodeのmatrixをローカライズして、dstNodeのtranslateを制御する。
    """
    mm = cmds.createNode("multMatrix")
    if compose_T_matrix:
        cm_T = cmds.createNode("composeMatrix")
        cmds.connectAttr(srcNode + ".translate", cm_T + ".inputTranslate")
        cmds.connectAttr(cm_T + ".outputMatrix", mm + ".matrixIn[0]")
    else:
        cmds.connectAttr(srcNode + ".matrix", mm + ".matrixIn[0]")
    
    spaceNode = srcNode + "_offset"
    input_node = srcNode + "_input"
    cmds.connectAttr(input_node + ".matrix", mm + ".matrixIn[1]")
    cmds.connectAttr(spaceNode + ".matrix", mm + ".matrixIn[2]")
    
    dm = cmds.createNode("decomposeMatrix")    
    cmds.connectAttr(mm + ".matrixSum", dm + ".inputMatrix")
    attribute.connect_attr_xyz(dm + ".outputTranslate", dstNode + ".translate")
    if compose_T_matrix:
        return mm, cm_T
    return mm

def mirroredValue(target: str, opposite_target: str):
    """
    target = "foot_L_ik_ctrl"
    opposite_target = "foot_R_ik_ctrl"
    

    Args:
        target (str): _description_
        opposite_target (str): _description_

    Returns:
        tuple: _description_
    """
    mirrored_target_pos =  node.create("transform", target + "_set_t")
    transform.matchTo(target, mirrored_target_pos)
    matrix = cmds.getAttr(mirrored_target_pos+ ".worldMatrix")
    cmMatrix = cm.Matrix(matrix)
    cmMirroredMatrix = cmMatrix.mirror()
    cmTranslationMatrix = cmMirroredMatrix.asTranslationMatrix()
    cmVector = cmTranslationMatrix.asTranslation()
    x = cmVector.x
    y = cmVector.y
    z = cmVector.z
    cmds.setAttr(mirrored_target_pos + ".tx", x)
    cmds.setAttr(mirrored_target_pos + ".ty", y)
    cmds.setAttr(mirrored_target_pos + ".tz", z)
    transform.makeSameParentAs(opposite_target, mirrored_target_pos)
    mirrored_t_values = cmds.getAttr(mirrored_target_pos + ".t")[0]
    cmds.delete(mirrored_target_pos)
    return mirrored_t_values


def translation_matrix_constrain_translation(srcNode, dstNode, maintainOffset=False):
    """
    srcNodeのtranslateのみからなるmatrixをローカライズして、dstNodeのtranslateを制御する。
    """
    mm = cmds.createNode("multMatrix")
    dm = cmds.createNode("decomposeMatrix")
    cm = cmds.createNode("composeMatrix")
    input_node = srcNode + "_input"
    space_node = cmds.listRelatives(srcNode, parent=True)[0]
    
    cmds.connectAttr(srcNode + ".translate", cm + ".inputTranslate")
    cmds.connectAttr(cm + ".outputMatrix", mm + ".matrixIn[0]")
    cmds.connectAttr(input_node + ".matrix", mm + ".matrixIn[1]")
    cmds.connectAttr(space_node + ".matrix", mm + ".matrixIn[2]")
    cmds.connectAttr(mm + ".matrixSum", dm + ".inputMatrix")


    attribute.connect_attr_xyz(dm + ".outputTranslate", dstNode + ".translate")


def reset(dagNode):
    cmds.setAttr(dagNode + ".translateX", 0)
    cmds.setAttr(dagNode + ".translateY", 0)
    cmds.setAttr(dagNode + ".translateZ", 0)
    
