import maya.cmds as cmds

import cymel.main as cm

from mue_maya_scripts.rigutils import rotation

def build_bend_joint(target, bend_joint=None):
    dr = rotation.decompose(target)
    if bend_joint:
        target_bend = bend_joint
    if not bend_joint:
        target_bend = cm.O(cmds.createNode("joint", name=target.name() + "_half_bend"))
        cmds.matchTransform(target_bend, target)
        cmds.makeIdentity(target_bend, apply=True)
        target_bend.setParent(cmds.listRelatives(target, parent=True)[0])
    dr.to_bend(target_bend)
    return target_bend