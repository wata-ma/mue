import unreal


IMPORTER_PATH = "/MUE_UE/EUW_MueImporter"
MENU_NAME = "ContentBrowser.AssetContextMenu.SkeletalMesh"


def _get_selected_assets(context):
    asset_context = context.find_by_class(
        unreal.ContentBrowserAssetContextMenuContext
    )

    if asset_context is None:
        return []

    return asset_context.selected_assets


@unreal.uclass()
class MueImportRigEntry(unreal.ToolMenuEntryScript):

    @unreal.ufunction(override=True)
    def can_execute(self, context):
        return len(_get_selected_assets(context)) == 1

    @unreal.ufunction(override=True)
    def execute(self, context):
        assets = _get_selected_assets(context)

        if len(assets) != 1:
            return

        mesh = assets[0].get_asset()

        if not isinstance(mesh, unreal.SkeletalMesh):
            return

        blueprint = unreal.load_asset(IMPORTER_PATH)

        if blueprint is None:
            unreal.log_error("MUE Importer not found.")
            return

        subsystem = unreal.get_editor_subsystem(
            unreal.EditorUtilitySubsystem
        )

        widget = subsystem.spawn_and_register_tab(blueprint)

        if widget is not None:
            widget.call_method(
                "SetTargetSkeletalMesh",
                args=(mesh,),
            )


def register():
    menus = unreal.ToolMenus.get()

    menu = menus.extend_menu(MENU_NAME)

    submenu = menu.add_sub_menu(
        "MUE",
        "MUE",
        "MUE",
        "MUE",
        "MUE Rig Tools",
    )

    entry = MueImportRigEntry()

    entry.init_entry(
        owner_name="MUE",
        menu=submenu.menu_name,
        section="Import",
        name="MueImportRig",
        label="Import Rig...",
        tool_tip="Import MUE rig for the selected Skeletal Mesh.",
    )

    entry.register_menu_entry()

    menus.refresh_all_widgets()
    