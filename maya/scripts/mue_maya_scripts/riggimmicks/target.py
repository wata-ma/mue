import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm


import mue_maya_scripts.rigutils.transform as mue_transform


def get_joint_orient_inverse_matrix(target):
    """
    return cm.Matrix
    """
    return cm.E(target.jointOrient.get()).asM().inverse()


def duplicate_target_chain(target_root: str, suffix="_sdk"):
    """_summary_

    Args:
        target_root (str): _description_
        suffix (str, optional): _description_. Defaults to "_sdk".

    Returns:
        cm.nt.Joint: _description_
    """
    target_chain = [target_root] + cmds.listRelatives(target_root, ad=True, type="joint")[::-1]
    targets_dup = []
    for target in target_chain:
        name = target + suffix
        mue_transform.duplicate(target, name)
        targets_dup.append(cm.nt.Joint(name))
    for i, target in enumerate(targets_dup[1:]):
        cmds.parent(target, targets_dup[i])
    return targets_dup