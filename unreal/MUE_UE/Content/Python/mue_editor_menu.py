import unreal


EUW_PATH = "/MUE_UE/EUW_MueImporter.EUW_MueImporter"


def open_control_rig_importer():
    widget_bp = unreal.load_asset(EUW_PATH)

    if not widget_bp:
        unreal.log_error(
            f"Failed to load Editor Utility Widget: {EUW_PATH}"
        )
        return

    subsystem = unreal.get_editor_subsystem(
        unreal.EditorUtilitySubsystem
    )

    subsystem.spawn_and_register_tab(widget_bp)


def register_menu():
    menus = unreal.ToolMenus.get()

    tools_menu = menus.find_menu(
        "LevelEditor.MainMenu.Tools"
    )

    if not tools_menu:
        unreal.log_error("Tools menu not found.")
        return

    entry = unreal.ToolMenuEntry(
        name="MUE.OpenControlRigImporter",
        type=unreal.MultiBlockType.MENU_ENTRY,
    )

    entry.set_label("MUE Importer")
    entry.set_tool_tip("Import MUE Rig")

    entry.set_string_command(
        unreal.ToolMenuStringCommandType.PYTHON,
        "",
        (
            "import mue_editor_menu; "
            "mue_editor_menu.open_control_rig_importer()"
        ),
    )

    tools_menu.add_menu_entry(
        "MUE",
        entry,
    )

    menus.refresh_all_widgets()