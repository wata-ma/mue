from maya import cmds
from maya.api import OpenMaya as om2


from . import rotation
from . import skinCluster


from mue_maya_scripts.dependencies import cymel as cm


from ..validator import transform as transform_validator


def fix_rotation(infs: list):
    for j in infs:
        if transform_validator.is_identity_rotate(j): 
            continue
        # root
        if cmds.nodeType(j) == "transform":
            cmds.setAttr(j + ".rotate", *(0, 0, 0))
            continue            
        #parent = cmds.listRelatives(j, parent=True)[0]
        #cmds.parent(j, world=True)
        #world_rot = cmds.xform(j, rotation=True, worldSpace=True, query=True)
        joint_orient = cm.M(cm.O(j).matrix.get()).asE().asD()
        cmds.setAttr(j + ".rotate", *(0, 0, 0))
        cmds.setAttr(j + ".jointOrient", *joint_orient)
        #cmds.parent(j, parent)




def error_influences(influences: list):
    errorNodes = []
    for joint in influences:
        if not rotation.is_identity(joint):
            errorNodes.append(joint)
    return errorNodes