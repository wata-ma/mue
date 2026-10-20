import maya.cmds as cmds

from .. import control
from ..rigutils import rig_skeleton


def main():
    control_rig_node = cmds.ls(sl=True)[0]
    descendants = cmds.listRelatives(
        control_rig_node,
        allDescendents=True
    ) or []

    root_rigs = [
        node for node in descendants
        if cmds.attributeQuery("rigModule", node=node, exists=True)
        and cmds.getAttr(f"{node}.rigModule") == "root"
    ]

    if len(root_rigs) != 1:
        raise ValueError("Expected exactly one Root Rig.")

    root_rig = root_rigs[0]

    control.reset_controls(control_rig_node)
    rig_skeleton.disconnect_rig_from_influences(root_rig)
    cmds.delete(control_rig_node)