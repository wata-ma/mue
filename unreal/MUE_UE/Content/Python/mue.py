from pathlib import Path
import json

import unreal


NODE_SPACING_X = 512

CONSTRUCTION_Y = 0
FORWARDS_SOLVE_Y = 512
BACKWARDS_SOLVE_Y = 1024


def main(settings_dir: Path = Path("D:\mue-maya-scripts\samples\settings"), skm_object_path="/Game/Characters/Miku/SKM_Miku.SKM_Miku"):
    #-------------------------------------------------------
    # Init
    #-------------------------------------------------------
    settings_ue_path = _import_rig_module_data(settings_dir)
    skm_asset = unreal.load_asset(skm_object_path)
    shape_lib = unreal.load_asset("/MUE_UE/Shapes/MUEGizmoLibrary.MUEGizmoLibrary")
    rig = unreal.ControlRigBlueprintFactory.create_control_rig_from_skeletal_mesh_or_skeleton(
        selected_object=skm_asset
    )
    rig.set_editor_property("shape_libraries", [shape_lib])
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
        column_index=1,
        control_shape_name="root",
        control_shape_scale=[1, 1, 1],
        control_shape_offset=[0, 0, 0])
    
    cons_nodes.append(root_cons)
    forwards_nodes.append(root_forwards)
    backwards_nodes.append(root_backwards)
    
    #-------------------------------------------------------
    # ここから、json file を読み込む。
    #-------------------------------------------------------

    with open(settings_ue_path) as f:
        settings_ue_file = json.load(f)
    for i, module_name in enumerate(settings_ue_file["modules"], start=1):
        rig_module = settings_ue_file["modules"][module_name]["rig_module"]
                
        if rig_module == "addControl":
            target = settings_ue_file["modules"][module_name]["target"]
            control_name = target + "_ctrl"
            parent_control = settings_ue_file["modules"][module_name]["parent_control"]
            parent_target = settings_ue_file["modules"][module_name]["parent_target"]
            control_shape = settings_ue_file["modules"][module_name]["control_shape"]
            control_scale = settings_ue_file["modules"][module_name]["control_scale"]
            control_offset = settings_ue_file["modules"][module_name]["control_offset"]
                        
            hips_cons, hips_forwards, hips_backwards = mue_addControl(
                module_name,
                control_name,
                target,
                parent_control,
                parent_target,
                controller,
                i+1,
                control_shape,
                control_scale,
                control_offset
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
        column_index,
        control_shape_name,
        control_shape_scale,
        control_shape_offset):

    # Construction Event
    # Create Node
    spawn_node = f"{module_name}_addControl_spawn"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_addControl_spawn',
        unreal.Vector2D(column_index*NODE_SPACING_X, CONSTRUCTION_Y),
        spawn_node)

    # Set Attr
    controller.set_pin_default_value(f'{spawn_node}.Target Name', f'{target_name}', False)
    controller.set_pin_default_value(f'{spawn_node}.Control Name', f'{control_name}', False)
    controller.set_pin_default_value(f'{spawn_node}.Parent Control Name', f'{parent_control_name}', False)

    controller.set_pin_default_value(f'{spawn_node}.Control Shape Name', f'MUEGizmoLibrary.{control_shape_name}', False)

    controller.set_pin_default_value(f'{spawn_node}.Control Shape Scale.X', f'{control_shape_scale[0]}', False)
    controller.set_pin_default_value(f'{spawn_node}.Control Shape Scale.Y', f'{control_shape_scale[1]}', False)
    controller.set_pin_default_value(f'{spawn_node}.Control Shape Scale.Z', f'{control_shape_scale[2]}', False)
    
    controller.set_pin_default_value(f'{spawn_node}.Control Shape Offset.X', f'{control_shape_offset[0]}', False)
    controller.set_pin_default_value(f'{spawn_node}.Control Shape Offset.Y', f'{control_shape_offset[1]}', False)
    controller.set_pin_default_value(f'{spawn_node}.Control Shape Offset.Z', f'{control_shape_offset[2]}', False)
    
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

    return spawn_node, root_forwards_node, root_node_backwards_node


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


def mue_hand(
    controller,
    module_name,
    root_target_name_ls,
    end_target_name_ls,
    parent_control,
    column_index,
    control_shape_scale_ls: list[list]):
    i = column_index
    hand_spawn = []
    for root_target, end_target in zip(root_target_name_ls, end_target_name_ls, control_shape_scale_ls):
        # Construction
        chain_spawn_node = f"{module_name}_spawn{i}"
        controller.add_external_function_reference_node(
            '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
            'mue_chain_spawn',
            unreal.Vector2D(i*NODE_SPACING_X, CONSTRUCTION_Y),
            chain_spawn_node)
        hand_spawn.append(chain_spawn_node)
        controller.set_pin_default_value(f'{chain_spawn_node}.Root Bone Name', f'{root_target}', False)
        controller.set_pin_default_value(f'{chain_spawn_node}.End Bone Name', f'{end_target}', False)
        controller.set_pin_default_value(f'{chain_spawn_node}.Parent Control Name', f'{parent_control}', False)
        controller.set_pin_default_value(f'{chain_spawn_node}.Control Suffix', '_ctrl', False)
        controller.set_pin_default_value(f'{chain_spawn_node}.Control Suffix', '_ctrl', False)
                
        
    controller.collapse_nodes(hand_spawn, '')

def finalize(rig):
    # Compile / Init / Blueprint Compile
    rig.recompile_vm()
    rig.request_rig_vm_init()
    unreal.BlueprintEditorLibrary.compile_blueprint(rig)
    
import json
from pathlib import Path

# import from maya
def _import_rig_module_data(settings_dir = Path("D:/mue-maya-scripts/samples/settings")):
    """
    全ての json ファイルの parent_target をもとにソートして、
    output_path に出力する。

    Args:
        settings_dir (_type_, optional): _description_. Defaults to Path("D:/mue-maya-scripts/samples/settings").

    Raises:
        RuntimeError: _description_
        RuntimeError: _description_

    Returns:
        _type_: _description_
    """
    rig_module_settings_dir = settings_dir / "rig_modules_ue"
    rig_module_settings_dir.mkdir(parents=True, exist_ok=True)

    output_path = rig_module_settings_dir / ("rig_modules_ue.json")
    output_path.touch(exist_ok=True)
    _clear_export_file(output_path)
    rig_module_settings_dir_maya = settings_dir / "rig_modules"

    # convert_rig_modules_settings()
    def targets(module):
        """targetをlist化して返す"""
        t = module.get("target") or module["targets"]
        return t if isinstance(t, list) else [t]


    # 全モジュールを集める
    all_modules = {}

    for json_path in rig_module_settings_dir_maya.glob("*.json"):

        # 出力ファイルは入力から除外
        if json_path == output_path:
            continue

        with open(json_path, encoding="utf-8") as f:
            file = json.load(f)

        for module in file["modules"]:
            all_modules[name] = module

    if len(all_modules) == 1:
        output = {
            "modules": all_modules
        }

        
        with open(output_path, "w", encoding="utf-8") as f:
            json.dump(
                output,
                f,
                indent=4,
                ensure_ascii=False
            )
        print(f"Saved: {output_path}")
    else:
        # parent依存順にソート
        sorted_modules = {}
        created_targets = set()
        
        
        while len(sorted_modules) < len(all_modules):
        
            progress = False
        
            for name, module in all_modules.items():
        
                if name in sorted_modules:
                    continue
        
                parent = module["parent_target"]
        
                # 親が生成済み、またはroot
                if parent == "root" or parent in created_targets:
        
                    sorted_modules[name] = module
        
                    # targetを登録
                    created_targets.update(targets(module))
        
                    progress = True
        
        
            if not progress:
                missing = {
                    name: module["parent_target"]
                    for name, module in all_modules.items()
                    if name not in sorted_modules
                }
        
                raise RuntimeError(
                    f"循環参照または存在しない親があります:\n{missing}"
                )
        
        
        # 保存
        output = {
            "modules": sorted_modules
        }
        
        
        with open(output_path, "w", encoding="utf-8") as f:
            json.dump(
                output,
                f,
                indent=4,
                ensure_ascii=False
            )
        
        
        return output_path
    
def _clear_export_file(path):
    with open(path, "w", encoding="utf-8") as f:
        json.dump({"modules": {}}, f, indent=4)