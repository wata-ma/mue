from pathlib import Path

import maya.cmds as cmds
import maya.mel as mel


SHELF_NAME = "MUE"
ICONS_DIR = Path(__file__).resolve().parent / "icons"

MANAGED_TAG = "# MUE_MANAGED_SHELF_BUTTON"


# module, function, annotation, icon
BUTTONS = (
    (
        "control_rig_builder",
        "show",
        "Open Control Rig Builder UI",
        "control_rig_builder.png",
    ),
    (
        "space_switch_builder",
        "show",
        "Open Space Switch Builder UI",
        "space_switch_builder.png",
    ),
    (
        "sdk_builder",
        "show",
        "Open SDK Builder UI",
        "sdk_builder.png",
    ),
    (
        "sdk_editor",
        "show",
        "Open SDK Editor UI",
        "sdk_editor.png",
    ),
    (
        "postprocess_builder",
        "show",
        "Open Postprocess Builder UI",
        "postprocess_builder.png",
    ),
    (
        "reset_all_controls",
        "main",
        "Reset All Controls",
        "reset_all_controls.png",
    ),
    (
        "match_ik_fk",
        "main",
        "Match Ik Fk",
        "match_ik_fk.png",
    ),
    (
        "connect_rig_to_inf",
        "main",
        "Connect Rig To Inf",
        "connect_rig_to_inf.png",
    ),
    (
        "disconnect_rig_from_inf",
        "main",
        "Disconnect Rig From Inf",
        "disconnect_rig_from_inf.png",
    ),
    (
        "mue_exporter",
        "show",
        "Open MUE Exporter UI",
        "mue_exporter.png",
    ),
)


def _make_command(module, function):
    return (
        f"import mue_maya_scripts.tools.{module} as {module}\n"
        f"{module}.{function}()"
    )


def _is_managed_button(button):

    if not cmds.shelfButton(button, exists=True):
        return False

    command = cmds.shelfButton(
        button, query=True, command=True
    ) or ""

    # 新形式のMUEボタン
    if command.lstrip().startswith(MANAGED_TAG):
        return True

    # 旧形式のMUEボタンとの互換性
    label = cmds.shelfButton(
        button, query=True, label=True
    )

    if label != "MUE":
        return False

    annotation = cmds.shelfButton(
        button, query=True, annotation=True
    )

    for module, function, text, _ in BUTTONS:
        if (
            annotation == text
            and command.strip() == _make_command(module, function)
        ):
            return True

    return False


def _delete_managed_buttons(shelf):

    children = cmds.shelfLayout(
        shelf, query=True, childArray=True
    ) or []

    for child in children:

        button = f"{shelf}|{child.split('|')[-1]}"

        if _is_managed_button(button):
            cmds.deleteUI(button)


def _create_button(shelf, module, function, annotation, icon):

    command = (
        f"{MANAGED_TAG}\n"
        f"{_make_command(module, function)}"
    )

    cmds.shelfButton(
        parent=shelf,
        label="MUE",
        annotation=annotation,
        image1=str(ICONS_DIR / icon),
        sourceType="python",
        command=command,
    )


def create():

    shelf_top = mel.eval("$tmp = $gShelfTopLevel")

    if not cmds.shelfLayout(SHELF_NAME, exists=True):
        cmds.shelfLayout(
            SHELF_NAME,
            parent=shelf_top,
        )

    shelf = cmds.shelfLayout(
        SHELF_NAME,
        query=True,
        fullPathName=True,
    )

    _delete_managed_buttons(shelf)

    for button in BUTTONS:
        _create_button(shelf, *button)

    cmds.saveAllShelves(shelf_top)