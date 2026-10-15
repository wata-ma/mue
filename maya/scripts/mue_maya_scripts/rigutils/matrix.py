from maya import cmds

from mue_maya_scripts.dependencies import cymel as cm

from . import transform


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