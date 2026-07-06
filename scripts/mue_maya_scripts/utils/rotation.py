import math
import cymel.main as cm
from maya import cmds


import node
import transform
import attribute
import mue_maya_scripts.utils.attribute as attribute


def decompose(src):
    dr_name = src.name()+"_decomposeRotate"
    if cmds.objExists(dr_name):
        return DecomposedRotation(cm.O(dr_name))
    dr = cm.O(cmds.createNode("decomposeRotate", name=dr_name))
    src.r.connectTo(dr.rotate)
    return DecomposedRotation(dr)


class DecomposedRotation:
    def __init__(self, decompose_rotation):
        self.decompose_rotation = decompose_rotation

    
    def to_bend(self, dst_bend):
        cr = cm.O(cmds.createNode("composeRotate"))
        self.decompose_rotation.outBendV.connectTo(cr.bendV)
        self.decompose_rotation.outBendH.connectTo(cr.bendH)
        cr.orx.connectTo(dst_bend.rx)
        cr.ory.connectTo(dst_bend.ry)
        cr.orz.connectTo(dst_bend.rz)
        return cr.outRotate
    

    def to_twists(self, dst_twists: list,):
        cr = cm.O(cmds.createNode("composeRotate"))
        self.decompose_rotation.outRoll.connectTo(cr.roll)
        setup_twist_distribution(cr.outRotate, dst_twists)
        #cmds.setAttr(twistComposer + ".reverseOrder", 1)


    def to_half_bend(
        self,
        transform: str,
        destTransform: str = None):
        """回転から曲げ回転を半分にした値を抽出する
        ツイストしない
        主に首、肩、上腕、大腿
        Args:
            transform (str: nodeType=transform or joint): 回転が曲げに分解されるノード
            destTransform (str: nodeType=transform or joint, optional): 曲げ回転の半分の値を受け取るノード。Defaults to None.
        """
        nodeHalvingBend = "halve_" + transform + "_bend"
        cmds.createNode("pairBlend", name=nodeHalvingBend)
        
        cmds.setAttr(nodeHalvingBend + ".rotInterpolation", 1)  # quaternions
        cmds.setAttr(nodeHalvingBend + ".weight", 0.5)
        
        cmds.connectAttr(self.decompose_rotation.name() + ".outBendH", nodeHalvingBend + ".inRotateX1")
        cmds.connectAttr(self.decompose_rotation.name() + ".outBendV", nodeHalvingBend + ".inRotateY1")

        

        cr = cmds.createNode("composeRotate")
        cmds.connectAttr(nodeHalvingBend + ".outRotateX", cr + ".bendH")
        cmds.connectAttr(nodeHalvingBend + ".outRotateY", cr + ".bendV")

        attribute.connect_attr_xyz(cr + ".outRotate", destTransform + ".rotate")


def setup_twist_distribution(rotateAttr, destTransforms):
    # destTransforms の数でウェイトを割り振っている。
    # 位置ではない。

    numTransforms = len(destTransforms)

    for i, dstNode in enumerate(destTransforms, start=1):
        pairBlend = cm.O(cmds.createNode("pairBlend"))
        rotateAttr.connectTo(pairBlend.inRotate1)
        attribute.connect_attr_xyz(pairBlend.name() + ".outRotate", dstNode.name() + ".rotate")

        pairBlend.weight.set(
            (numTransforms + 1 - i)/(numTransforms + 1))
        pairBlend.rotInterpolation.set(1)
        i += 1


def halve_rotation(srcRotAttrs, dstNode):
    srcNode = srcRotAttrs[0].split(".")[0]
    transform.duplicate(srcNode, name=dstNode)
    pb = srcNode + "_halveRotate_pb"
    node.create("pairBlend", pb)
    cmds.setAttr(pb + ".rotInterpolation", 1)
    cmds.setAttr(pb + ".weight", 0.5)
    for srcRotAttr, xyz in zip(srcRotAttrs, ["X", "Y", "Z"]):
        cmds.connectAttr(srcRotAttr, pb + f".inRotate{xyz}" + "1")
    
    attribute.connect_attr_xyz(pb + ".outRotate", dstNode + ".rotate")


def halve_rotationY(target, dstNode):
    nodeToHalveOneAxis_ = target + "_halveRotateY_pb"
    node.create("pairBlend", nodeToHalveOneAxis_)
    cmds.setAttr(nodeToHalveOneAxis_ + ".rotInterpolation", 1)
    cmds.setAttr(nodeToHalveOneAxis_ + ".weight", 0.5)
    cmds.connectAttr(target + ".rotateY", nodeToHalveOneAxis_ + ".inRotateY" + "1")
    cmds.connectAttr(nodeToHalveOneAxis_ + ".outRotateY", dstNode + ".rotateY")


def rotation_is_identity(target):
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
    mirrored_target_rot =  node.create("transform", target + "_set_r")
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


def decompose_rotation_to_bend(srcAttr):

    dr = cm.O(cmds.createNode("decomposeRotate"))
    cr = cm.O(cmds.createNode("composeRotate"))
    srcAttr.connectTo(dr.rotate)
    dr.outBendV.connectTo(cr.bendV)
    dr.outBendH.connectTo(cr.bendH)
    return cr.outRotate
    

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
    node.create("pairBlend", name=nodeHalvingBend)
    
    cmds.setAttr(nodeHalvingBend + ".rotInterpolation", 1)  # quaternions
    cmds.setAttr(nodeHalvingBend + ".weight", 0.5)
    
    cmds.connectAttr(decompose_rotation_name + ".outBendH", nodeHalvingBend + ".inRotateX1")
    cmds.connectAttr(decompose_rotation_name + ".outBendV", nodeHalvingBend + ".inRotateY1")

    

    node.create("composeRotate", compose_half_bend_name)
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


def decompose_rotation_to_twist(
    srcTransform,
    destTransform):
    decompose_rotation_name_ = decompose_rotation_name(srcTransform)
    if not cmds.objExists(decompose_rotation_name_):
        cmds.createNode("decomposeRotate", name=decompose_rotation_name_)
        cmds.connectAttr(srcTransform + ".rotate", decompose_rotation_name_ + ".rotate")
    compose_twist_name_ = compose_twist_name(srcTransform)
    cmds.createNode("composeRotate", name=compose_twist_name_)
    cmds.connectAttr(decompose_rotation_name_ + ".outRoll", compose_twist_name_ + ".roll")

    outRotateAttrs = (compose_twist_name_ + ".outRotateX", compose_twist_name_ + ".outRotateY", compose_twist_name_ + ".outRotateZ")
    halve_rotation(outRotateAttrs, destTransform)
    
def decompose_rotation_to_twists(
    srcTransform,
    weight_list: list,
    destTransforms):
    # rotate_lower_limb
    node.create("composeRotate", twistComposer)
    cmds.connectAttr(decompose_rotation_name + ".outRoll", twistComposer + ".roll")
    transform.rotate_transforms_evenly(twistComposer + ".outRotate", destTransforms)
    cmds.setAttr(twistComposer + ".reverseOrder", 1)