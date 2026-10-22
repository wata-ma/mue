import maya.cmds as cmds

from .. import control


def main():
    rig_top_node = cmds.ls(sl=True)[0]
    control.reset_controls(rig_top_node)