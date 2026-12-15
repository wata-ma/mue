import maya.cmds as cmds

from .. import control


def main():
    selected_nodes = cmds.ls(
        selection=True,
        long=True,
        type="transform",
    ) or []

    controls = []

    for node in selected_nodes:
        if cmds.attributeQuery(
            "controlRigRoot",
            node=node,
            exists=True,
        ):
            controls.extend(
                control.get_controls_under(node)
            )

        elif control.is_mue_control(node):
            controls.append(node)

    if not controls:
        cmds.warning("No MUE controls or Control Rig root selected.")
        return

    control.reset_control_nodes(controls)
