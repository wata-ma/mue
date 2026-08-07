from pathlib import Path
import json

import unreal

import import_rig_module_data

NODE_SPACING_X = 512

CONSTRUCTION_Y = 0
FORWARDS_SOLVE_Y = 512
BACKWARDS_SOLVE_Y = 1024


def main(settings_dir: Path = Path("D:\mue-maya-scripts\samples\settings"), skm_object_path=""):
    #-------------------------------------------------------
    # Init
    #-------------------------------------------------------
    settings_ue_path = import_rig_module_data.main(settings_dir)
    skm_asset = unreal.load_asset(skm_object_path)
    rig = unreal.ControlRigBlueprintFactory.create_control_rig_from_skeletal_mesh_or_skeleton(
        selected_object=skm_asset
    )

    controller = rig.get_controller()
    cons_nodes = []
    forwards_nodes = []
    backwards_nodes = []
    construction_node = "PrepareForExecution"
    controller.add_unit_node_from_struct_path(
        '/Script/ControlRig.RigUnit_PrepareForExecution',
        'Execute',
        unreal.Vector2D(0, CONSTRUCTION_Y),
        construction_node)
    cons_nodes.append(construction_node)
    
    forwards_solve_node = 'BeginExecution'
    controller.add_unit_node_from_struct_path(
        '/Script/ControlRig.RigUnit_BeginExecution',
        'Execute',
        unreal.Vector2D(0, FORWARDS_SOLVE_Y),
        forwards_solve_node)
    forwards_nodes.append(forwards_solve_node)
    
    backwards_solve_node ='InverseExecution'
    controller.add_unit_node_from_struct_path(
        '/Script/ControlRig.RigUnit_InverseExecution',
        'Execute',
        unreal.Vector2D(0, BACKWARDS_SOLVE_Y),
        backwards_solve_node)
    backwards_nodes.append(backwards_solve_node)

    
    root_cons, root_forwards, root_backwards = mue_addControl(
        module_name="root",
        control_name="root_ctrl",
        target_name="root",
        parent_control_name=None,
        parent_target_name=None,
        controller=controller,
        column_index=1)
    
    cons_nodes.append(root_cons)
    forwards_nodes.append(root_forwards)
    backwards_nodes.append(root_backwards)
    
    #-------------------------------------------------------
    # ここから、json file を読み込む。
    #-------------------------------------------------------

    with open(settings_ue_path) as f:
        settings_ue_file = json.load(f)
    for i, module_name in enumerate(settings_ue_file["modules"]):
        rig_module = settings_ue_file["modules"][module_name]["rig_module"]
                
        if rig_module == "addControl":
            target = settings_ue_file["modules"][module_name]["target"]
            control_name = target + "_ctrl"
            parent_control = settings_ue_file["modules"][module_name]["parent_control"]
            parent_target = settings_ue_file["modules"][module_name]["parent_target"]

            hips_cons, hips_forwards, hips_backwards = mue_addControl(
                module_name,
                control_name,
                target,
                parent_control,
                parent_target,
                controller,
                i+1
            )
            cons_nodes.append(hips_cons)
            forwards_nodes.append(hips_forwards)
            backwards_nodes.append(hips_backwards)
        elif rig_module == "chain":
            targets = settings_ue_file["modules"][module_name]["targets"]
            parent_control = settings_ue_file["modules"][module_name]["parent_control"]
            control_name_list = settings_ue_file["modules"][module_name]["control_name_list"]
            parent_target = settings_ue_file["modules"][module_name]["parent_target"]
            
            hips_cons, hips_forwards, hips_backwards = mue_chain(
                module_name=module_name,
                control_name_list=control_name_list,
                root_target_name=targets[0],
                end_target_name=targets[-1],
                parent_control_name=parent_control,
                controller=controller,
                column_index=i+1)
            cons_nodes.append(hips_cons)
            forwards_nodes.append(hips_forwards)
            backwards_nodes.append(hips_backwards)


    for i, (cons, forwards, backwards) in enumerate(zip(cons_nodes[:-1], forwards_nodes[:-1], backwards_nodes[:-1])):
        controller.add_link(f'{cons}.ExecuteContext', f'{cons_nodes[i+1]}.ExecuteContext')
        controller.add_link(f'{forwards}.ExecuteContext', f'{forwards_nodes[i+1]}.ExecuteContext')
        controller.add_link(f'{backwards}.ExecuteContext', f'{backwards_nodes[i+1]}.ExecuteContext')


    finalize(rig)


def mue_addControl(
        module_name,
        control_name,
        target_name,
        parent_control_name,
        parent_target_name,
        controller,
        column_index):

    # Construction Event
    # Create Node
    root_spawn_node = f"{module_name}_addControl_spawn"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_addControl_spawn',
        unreal.Vector2D(column_index*NODE_SPACING_X, CONSTRUCTION_Y),
        root_spawn_node)
    # Set Attr
    controller.set_pin_default_value(f'{root_spawn_node}.Target Name', f'{target_name}', False)
    controller.set_pin_default_value(f'{root_spawn_node}.Control Name', f'{control_name}', False)
    controller.set_pin_default_value(f'{root_spawn_node}.Parent Control Name', f'{parent_control_name}', False)
    # Connect Attr


    # Forwards Solve
    # Create Node
    root_forwards_node = f"{module_name}_addControl"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        "mue_addControl",
        unreal.Vector2D(column_index*NODE_SPACING_X, FORWARDS_SOLVE_Y),
        root_forwards_node
    )
    # Set Attr
    controller.set_pin_default_value(f'{root_forwards_node}.Target Name', f'{target_name}', False)
    controller.set_pin_default_value(f'{root_forwards_node}.Control Name', f'{control_name}', False)
    controller.set_pin_default_value(f'{root_forwards_node}.Parent Target Name', f'{parent_target_name}', False)
    # Connect Attr
    

    # Backwards Solve
    # Create Node
    root_node_backwards_node = f"{module_name}_addControl_backwards"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        "mue_addControl_backwardsSolve",
        unreal.Vector2D(column_index*NODE_SPACING_X, BACKWARDS_SOLVE_Y),
        root_node_backwards_node
    )
    # Set Attr
    controller.set_pin_default_value(f'{root_node_backwards_node}.Target Name', f'{target_name}', False)
    controller.set_pin_default_value(f'{root_node_backwards_node}.Control Name', f'{control_name}', False)
    # Connect Attr

    return root_spawn_node, root_forwards_node, root_node_backwards_node


def mue_chain(
        module_name,
        control_name_list,
        root_target_name,
        end_target_name,
        parent_control_name,
        column_index,
        controller):

    # Construction
    chain_spawn_node = f"{module_name}_chain_spawn"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_chain_spawn',
        unreal.Vector2D(column_index*NODE_SPACING_X, CONSTRUCTION_Y),
        chain_spawn_node)

    for i, control_name in enumerate(control_name_list):
        controller.insert_array_pin(f'{chain_spawn_node}.Control Name Array', -1, '')
        controller.set_pin_default_value(f'{chain_spawn_node}.Control Name Array.{i}', f'{control_name}', False)
    controller.set_pin_default_value(f'{chain_spawn_node}.Root Bone Name', f'{root_target_name}', False)
    controller.set_pin_default_value(f'{chain_spawn_node}.End Bone Name', f'{end_target_name}', False)
    controller.set_pin_default_value(f'{chain_spawn_node}.Parent Control Name', f'{parent_control_name}', False)

    # Forwards
    chain_forwards_node = f"{module_name}_chain_forwards"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_chain',
        unreal.Vector2D(column_index*NODE_SPACING_X, FORWARDS_SOLVE_Y),
        chain_forwards_node)
    controller.set_pin_default_value(f'{chain_forwards_node}.Root Control Name', f'{control_name_list[0]}', False)
    controller.set_pin_default_value(f'{chain_forwards_node}.End Control Name', f'{control_name_list[-1]}', False)
    controller.set_pin_default_value(f'{chain_forwards_node}.Root Bone Name', f'{root_target_name}', False)
    controller.set_pin_default_value(f'{chain_forwards_node}.End Bone Name', f'{end_target_name}', False)

    # Backwards
    chain_backwards_node = f"{module_name}_chain_backwards"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_chain_backwardsSolve',
        unreal.Vector2D(column_index*NODE_SPACING_X, BACKWARDS_SOLVE_Y),
        chain_backwards_node)
    controller.set_pin_default_value(f'{chain_backwards_node}.Root Control Name', f'{control_name_list[0]}', False)
    controller.set_pin_default_value(f'{chain_backwards_node}.End Control Name', f'{control_name_list[-1]}', False)
    controller.set_pin_default_value(f'{chain_backwards_node}.Root Bone Name', f'{root_target_name}', False)
    controller.set_pin_default_value(f'{chain_backwards_node}.End Bone Name', f'{end_target_name}', False)
    return chain_spawn_node, chain_forwards_node, chain_backwards_node

def finalize(rig):
    # Compile / Init / Blueprint Compile
    rig.recompile_vm()
    rig.request_rig_vm_init()
    unreal.BlueprintEditorLibrary.compile_blueprint(rig)