from pathlib import Path
import json

import unreal

import constants
from postprocess import (
    bend_bone,
    twist_bones,
    helper_node,
    aux_bone,
)


def set_anim_blueprint_skeleton(anim_bp, skeletal_mesh):
    skeleton = skeletal_mesh.get_editor_property("skeleton")
    anim_bp.set_editor_property(
        "target_skeleton",
        skeleton,
    )


def set_postprocess_control_rig_to_control_rig_node(
    anim_bp,
    postprocess_control_rig_path):
      
    postprocess_control_rig = unreal.load_asset(postprocess_control_rig_path)

    control_rig_class = postprocess_control_rig.get_control_rig_class()

    nodes = anim_bp.get_nodes_of_class(
        unreal.AnimGraphNode_ControlRig,
        True,
    )
    control_rig_node = nodes[0]
    anim_node = control_rig_node.get_editor_property("node")
    anim_node.set_editor_property(
        "control_rig_class",
        control_rig_class,
    )
    control_rig_node.set_editor_property("node", anim_node)


def create_anim_blueprint(
    template_abp_path,
    destination_path,
    abp_name):

    asset_tools = unreal.AssetToolsHelpers.get_asset_tools()

    template_abp = unreal.load_asset(template_abp_path)
    # 2. テンプレートABPを複製
    anim_bp = asset_tools.duplicate_asset(
        abp_name,
        destination_path,
        template_abp)    
    return anim_bp


def build_anim_blueprint(
    template_abp_path,
    abp_name,
    skm_object_path,
    postprocess_rig_obj_path):
    
    dest_path = skm_object_path.rsplit("/", 1)[-2]
    anim_bp = create_anim_blueprint(template_abp_path, dest_path, abp_name)
    skm = unreal.load_asset(skm_object_path)
    skeleton = skm.get_editor_property("skeleton")
    anim_bp.set_editor_property(
        "target_skeleton",
        skeleton)
    set_postprocess_control_rig_to_control_rig_node(anim_bp, postprocess_rig_obj_path)
    unreal.BlueprintEditorLibrary.compile_blueprint(anim_bp)
    unreal.EditorAssetLibrary.save_loaded_asset(anim_bp)
    return anim_bp


def main(
    settings_path: str,
    skm_object_path: str,
    template_abp_obj_path = \
        "/MUE_UE/PPABP_Template.PPABP_Template",
    skeletal_mesh_prefix = "SKM_",
    ):
    
    #-------------------------------------------------------
    # Init
    # 1. Create Postprocess Control Rig Asset
    # 2. Create Postprocess Animation Blueprint Asset
    # 3. Set SKM property
    #-------------------------------------------------------
    
    # 1
    skm_asset = unreal.load_asset(skm_object_path)
    postprocess_rig = \
        unreal.ControlRigBlueprintFactory.create_control_rig_from_skeletal_mesh_or_skeleton(
        selected_object=skm_asset)
    
    controller = postprocess_rig.get_controller()
    forwards_solve_node = 'BeginExecution'
    controller.add_unit_node_from_struct_path(
        '/Script/ControlRig.RigUnit_BeginExecution',
        'Execute',
        unreal.Vector2D(0, constants.FORWARDS_SOLVE_Y),
        forwards_solve_node)
    forwards_nodes = []
    forwards_nodes.append(forwards_solve_node)
    
    # 2
    skm_name = skm_object_path.rsplit(".", 1)[-1]
    abp_name = skm_name.replace(skeletal_mesh_prefix, "PPABP_")
    abp = build_anim_blueprint(
        template_abp_obj_path,
        abp_name,
        skm_object_path,
        postprocess_rig.get_path_name())

    # 3
    abp_class = unreal.BlueprintEditorLibrary.generated_class(abp)
    skm_asset.set_editor_property(
        "post_process_anim_blueprint",
        abp_class)


    settings_path = Path(settings_path.strip('"'))
    with open(settings_path, encoding="utf-8") as f:
        settings_file = json.load(f)
    #-------------------------------------------------------
    # Build bend.
    #-------------------------------------------------------    
    bend_index = 1
    for data in settings_file["bendNodes"]:
        forwards = bend_bone.build(
            data["bendJoint"],
            data["sourceJoint"],
            data["twistAxis"],
            controller,
            bend_index
        )
        forwards_nodes.append(forwards)
        bend_index += 1
    #-------------------------------------------------------
    # Build twist.
    #-------------------------------------------------------

    twist_index = bend_index

    for data in settings_file["twistNodes"]:
        forwards = twist_bones.build(
            source_bone_name=data["sourceJoint"],
            twist_bone_name_array=data["twistJoints"],
            weights=data["weights"],
            driver_twist_axis=data["driverTwistAxis"],
            driven_twist_axis=data["drivenTwistAxis"],
            controller=controller,
            column_index=twist_index
        )

        forwards_nodes.append(forwards)
        twist_index += 1
    #-------------------------------------------------------
    # Build helper.
    #-------------------------------------------------------
    helper_index = twist_index

    for data in settings_file["helperNodes"]:
        forwards = helper_node.build(
            helper_bone_name=data["helperNode"],
            driver_bone_name=data["driverNode"],
            driver_type=data["driverType"],
            controller=controller,
            column_index=helper_index,
            twist=data.get("twist", False),
            twist_axis=data.get("twistAxis")
        )

        forwards_nodes.append(forwards)
        helper_index += 1
    #-------------------------------------------------------
    # Build aux.
    #-------------------------------------------------------
    aux_index = helper_index

    for data in settings_file["sdk"]:
        aux_nodes, aux_index = aux_bone.build(
            data=data,
            controller=controller,
            column_index=aux_index,
        )

        forwards_nodes.extend(aux_nodes)
    #-------------------------------------------------------
    # Connect attr.
    #-------------------------------------------------------
    for i, forwards in enumerate(forwards_nodes[:-1]):
        controller.add_link(
            f'{forwards}.ExecuteContext', f'{forwards_nodes[i+1]}.ExecuteContext')

    postprocess_rig.recompile_vm()
    postprocess_rig.request_rig_vm_init()
    unreal.BlueprintEditorLibrary.compile_blueprint(postprocess_rig)

    old_path = postprocess_rig.get_path_name()
    new_path = old_path.replace(skeletal_mesh_prefix, "PPCR_").replace("_CtrlRig", "")
    unreal.EditorAssetLibrary.rename_asset(old_path, new_path)