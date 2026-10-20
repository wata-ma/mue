import maya.cmds as cmds

from .. import control


def main():
    control_rig_node = cmds.ls(sl=True)[0]
    control.reset_controls(control_rig_node)