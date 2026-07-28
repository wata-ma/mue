from maya import cmds
from maya.api import OpenMaya as om2

import cymel.main as cm

from mue_maya_scripts.rigutils import rotation


def build(src, src_end, num_twist_joints, parent, reverse_order=False):
    dr = rotation.decompose(src)
    num_ls = [f"{num:02}" for num in range(1, num_twist_joints + 1)]
    twist_joints = [cm.O(cmds.createNode("joint", name=src.name() + "_" + num + "_twist")) for num in num_ls]
    cmds.parent(twist_joints, parent)
    if reverse_order:
        _distributeTransformsBetween(src.name(), src_end.name(), twist_joints)
        for twist in twist_joints:
            cmds.matchTransform(twist, src ,position=False, rotation=True)
            cmds.makeIdentity(twist, apply=True)
        dr.to_twists(twist_joints[::-1])
    else:
        _distributeTransformsBetween(src.name(), src_end.name(), twist_joints)
        for twist in twist_joints:
            [jnt.jointOrient.set((0, 0, 0)) for jnt in twist_joints]
        dr.to_twists(twist_joints)
    
    #[jnt.jointOrient.set((0, 0, 0)) for jnt in twist_joints]
    return twist_joints


def _distributeTransformsBetween(fromNode, toNode, transforms_):
    srcWorldPos = cmds.xform(fromNode, translation=True, query=True, worldSpace=True)
    srcVec = om2.MVector(srcWorldPos)

    dstWorldPos = cmds.xform(toNode, translation=True, query=True, worldSpace=True)
    dstVec = om2.MVector(dstWorldPos)
    
    numNodes = len(transforms_)
    i = 1
    
    srcToDstVec = (dstVec - srcVec) 
    for node_ in transforms_:
        posVec = srcVec + srcToDstVec * i/(numNodes + 1)
        cmds.xform(node_,
                   translation=(posVec.x,
                                posVec.y,
                                posVec.z),
                   worldSpace=True)
        i += 1