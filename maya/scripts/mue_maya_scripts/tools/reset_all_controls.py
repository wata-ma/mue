import maya.cmds as cmds

from .. import control


def main():
    all_nodes = cmds.ls(type="transform")
    all_controls = [node for node in all_nodes if control.is_mue_control(node)]

    # Auto Keyによる意図しないキー作成を防ぐ
    auto_key_state = cmds.autoKeyframe(query=True, state=True)
    try:
        if auto_key_state:
            cmds.autoKeyframe(state=False)

        for node in all_controls:
            control.reset_attributes_to_default(node)
    finally:
        cmds.autoKeyframe(state=auto_key_state)