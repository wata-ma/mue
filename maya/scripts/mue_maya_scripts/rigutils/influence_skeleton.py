from maya import cmds

from mue_maya_scripts.dependencies import cymel as cm

from ..validator import transform as transform_validator


def fix_rotation(infs: list):
    for j in infs:
        if transform_validator.is_identity_rotate(j): 
            continue
        # root
        if cmds.nodeType(j) == "transform":
            continue            
        joint_orient = cm.M(cm.O(j).matrix.get()).asE().asD()
        cmds.setAttr(j + ".rotate", *(0, 0, 0))
        cmds.setAttr(j + ".jointOrient", *joint_orient)