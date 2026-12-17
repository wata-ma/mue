from pathlib import Path

import maya.cmds as cmds
import maya.mel as mel


SHELF_NAME = "MUE"
ICONS_DIR = Path(__file__).resolve().parent / "icons"

MANAGED_TAG = "# MUE_MANAGED_SHELF_BUTTON"
MANAGED_SEPARATOR_TAG = "MUE/AnimationSeparator"


# module, function, annotation, icon
RIGGING_BUTTONS = (
    (
        "control_rig_builder",
        "show",
        "Open Control Rig Builder UI",
        "control_rig_builder.png",
    ),
    (
        "postprocess_builder",
        "show",
        "Open Postprocess Builder UI",
        "postprocess_builder.png",
    ),
    (
        "sdk_editor",
        "show",
        "Open SDK Editor UI",
        "sdk_editor.png",
    ),
    (
        "space_switch_editor",
        "show",
        "Open Space Switch Editor UI",
        "space_switch_builder.png",
    ),
    (
        "control_shape_mirror",
        "show",
        "Open Control Shape Mirror UI",
        "control_shape_mirror.png",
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

ANIMATION_BUTTONS = (
    (
        "reset_controls",
        "main",
        "Reset Controls",
        "reset_controls.png",
    ),
    (
        "match_ik_fk",
        "main",
        "Match Ik Fk",
        "match_ik_fk.png",
    ),
)

BUTTONS = RIGGING_BUTTONS + ANIMATION_BUTTONS

# Recognize untagged buttons created before the Space Switch rename.
LEGACY_BUTTONS = (
    (
        "space_switch_builder",
        "show",
        "Open Space Switch Builder UI",
        "space_switch_builder.png",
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

    for module, function, text, _ in BUTTONS + LEGACY_BUTTONS:
        if (
            annotation == text
            and command.strip() == _make_command(module, function)
        ):
            return True

    return False


def _is_managed_separator(control):
    return (
        cmds.separator(control, exists=True)
        and cmds.separator(control, query=True, docTag=True)
        == MANAGED_SEPARATOR_TAG
    )


def _delete_managed_items(shelf):

    children = cmds.shelfLayout(
        shelf, query=True, childArray=True
    ) or []

    for child in children:

        control = f"{shelf}|{child.split('|')[-1]}"

        if _is_managed_button(control) or _is_managed_separator(control):
            cmds.deleteUI(control)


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

    _delete_managed_items(shelf)

    for button in RIGGING_BUTTONS:
        _create_button(shelf, *button)

    cmds.separator(
        parent=shelf,
        style="shelf",
        horizontal=False,
        width=12,
        height=35,
        docTag=MANAGED_SEPARATOR_TAG,
    )

    for button in ANIMATION_BUTTONS:
        _create_button(shelf, *button)

    cmds.saveAllShelves(shelf_top)