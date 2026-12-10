from pathlib import Path

import maya.cmds as cmds
import maya.mel as mel




def create():

    SHELF_NAME = "MUE"

    ICONS_DIR = Path(__file__).resolve().parent / "icons"

    shelf_top = mel.eval("$tmp = $gShelfTopLevel")

    if not cmds.shelfLayout(SHELF_NAME, exists=True):
        cmds.shelfLayout(
            SHELF_NAME,
            parent=shelf_top,
        )

    # -------------------------------------------------------------------------
    # mue control rig builder
    # -------------------------------------------------------------------------
    cr_builder_button_name = "MUE_ControlRigBuilder"

    if cmds.shelfButton(cr_builder_button_name, exists=True):
        cmds.deleteUI(cr_builder_button_name)

    cmds.shelfButton(
        cr_builder_button_name,
        parent=SHELF_NAME,
        label="MUE",
        annotation="Open Control Rig Builder UI",
        image1=str(ICONS_DIR / "control_rig_builder.png"),
        sourceType="python",
        command="""
import mue_maya_scripts.tools.control_rig_builder as control_rig_builder
control_rig_builder.show()
"""
    )

    # -------------------------------------------------------------------------
    # Space Switch Builder
    # -------------------------------------------------------------------------
    match_btn_name = "MUE_SpaceSwitchBuilder"

    if cmds.shelfButton(match_btn_name, exists=True):
        cmds.deleteUI(match_btn_name)

    cmds.shelfButton(
        match_btn_name,
        parent=SHELF_NAME,
        label="MUE",
        annotation="Open Space Switch Builder UI",
        image1=str(ICONS_DIR / "space_switch_builder.png"),
        sourceType="python",
        command="""
import mue_maya_scripts.tools.space_switch_builder as space_switch_builder
space_switch_builder.show()
"""
    )


    # -------------------------------------------------------------------------
    # SDK Builder
    # -------------------------------------------------------------------------
    sdk_builder_button_name = "MUE_SdkBuilder"

    if cmds.shelfButton(sdk_builder_button_name, exists=True):
        cmds.deleteUI(sdk_builder_button_name)

    cmds.shelfButton(
        sdk_builder_button_name,
        parent=SHELF_NAME,
        label="MUE",
        annotation="Open SDK Builder UI",
        image1=str(ICONS_DIR / "sdk_builder.png"),
        sourceType="python",
        command="""
import mue_maya_scripts.tools.sdk_builder as sdk_builder
sdk_builder.show()
"""
    )

    # -------------------------------------------------------------------------
    # SDK Editor
    # -------------------------------------------------------------------------
    sdk_editor_button_name = "MUE_SdkEditor"

    if cmds.shelfButton(sdk_editor_button_name, exists=True):
        cmds.deleteUI(sdk_editor_button_name)

    cmds.shelfButton(
        sdk_editor_button_name,
        parent=SHELF_NAME,
        label="MUE",
        annotation="Open SDK Editor UI",
        image1=str(ICONS_DIR / "sdk_editor.png"),
        sourceType="python",
        command="""
import mue_maya_scripts.tools.sdk_editor as sdk_editor
sdk_editor.show()
"""
    )

    # -------------------------------------------------------------------------
    # Postprocess Builder
    # -------------------------------------------------------------------------
    pp_builder_button_name = "MUE_PostprocessBuilder"

    if cmds.shelfButton(pp_builder_button_name, exists=True):
        cmds.deleteUI(pp_builder_button_name)

    cmds.shelfButton(
        pp_builder_button_name,
        parent=SHELF_NAME,
        label="MUE",
        annotation="Open Postprocess Builder UI",
        image1=str(ICONS_DIR / "postprocess_builder.png"),
        sourceType="python",
        command="""
import mue_maya_scripts.tools.postprocess_builder as postprocess_builder
postprocess_builder.show()
"""
    )

    # -------------------------------------------------------------------------
    # Reset all controls
    # -------------------------------------------------------------------------
    reset_all_ctrls_btn_name = "MUE_ResetAllControls"

    if cmds.shelfButton(reset_all_ctrls_btn_name, exists=True):
        cmds.deleteUI(reset_all_ctrls_btn_name)

    cmds.shelfButton(
        reset_all_ctrls_btn_name,
        parent=SHELF_NAME,
        label="MUE",
        annotation="Reset All Controls",
        image1=str(ICONS_DIR / "reset_all_controls.png"),
        sourceType="python",
        command="""
import mue_maya_scripts.tools.reset_all_controls as reset_all_controls
reset_all_controls.main()
"""
    )

    # -------------------------------------------------------------------------
    # Match IK/FK
    # -------------------------------------------------------------------------
    match_btn_name = "MUE_MatchIkFk"

    if cmds.shelfButton(match_btn_name, exists=True):
        cmds.deleteUI(match_btn_name)

    cmds.shelfButton(
        match_btn_name,
        parent=SHELF_NAME,
        label="MUE",
        annotation="Match Ik Fk",
        image1=str(ICONS_DIR / "match_ik_fk.png"),
        sourceType="python",
        command="""
import mue_maya_scripts.tools.match_ik_fk as match_ik_fk
match_ik_fk.main()
"""
    )

    # -------------------------------------------------------------------------
    # Rig -> Inf
    # -------------------------------------------------------------------------
    match_btn_name = "MUE_ConnectRigToInf"

    if cmds.shelfButton(match_btn_name, exists=True):
        cmds.deleteUI(match_btn_name)

    cmds.shelfButton(
        match_btn_name,
        parent=SHELF_NAME,
        label="MUE",
        annotation="Connect Rig To Inf",
        image1=str(ICONS_DIR / "connect_rig_to_inf.png"),
        sourceType="python",
        command="""
import mue_maya_scripts.tools.connect_rig_to_inf as connect_rig_to_inf
connect_rig_to_inf.main()
"""
    )

    # -------------------------------------------------------------------------
    # Rig // Inf
    # -------------------------------------------------------------------------
    match_btn_name = "MUE_DisconnectRigFromInf"

    if cmds.shelfButton(match_btn_name, exists=True):
        cmds.deleteUI(match_btn_name)

    cmds.shelfButton(
        match_btn_name,
        parent=SHELF_NAME,
        label="MUE",
        annotation="Disconnect Rig From Inf",
        image1=str(ICONS_DIR / "disconnect_rig_from_inf.png"),
        sourceType="python",
        command="""
import mue_maya_scripts.tools.disconnect_rig_from_inf as disconnect_rig_from_inf
disconnect_rig_from_inf.main()
"""
    )

    # -------------------------------------------------------------------------
    # mue exporter
    # -------------------------------------------------------------------------
    exporter_button_name = "MUE_Exporter"

    if cmds.shelfButton(exporter_button_name, exists=True):
        cmds.deleteUI(exporter_button_name)

    cmds.shelfButton(
        exporter_button_name,
        parent=SHELF_NAME,
        label="MUE",
        annotation="Open MUE Exporter UI",
        image1=str(ICONS_DIR / "mue_exporter.png"),
        sourceType="python",
        command="""
import mue_maya_scripts.tools.mue_exporter as mue_exporter
mue_exporter.show()
"""
    )

    cmds.saveAllShelves(shelf_top)