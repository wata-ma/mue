import maya.cmds as cmds

from .. import control
from ..rigutils import rig_skeleton


def main():
    rig_top_node = cmds.ls(sl=True)[0]
    descendants = cmds.listRelatives(
        rig_top_node,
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

    control.reset_controls(rig_top_node)
    rig_skeleton.disconnect_rig_from_influences(root_rig)
    cmds.delete(rig_top_node)