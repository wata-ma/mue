import maya.cmds as cmds


def reset(dagNode):
    cmds.setAttr(dagNode + ".translateX", 0)
    cmds.setAttr(dagNode + ".translateY", 0)
    cmds.setAttr(dagNode + ".translateZ", 0)