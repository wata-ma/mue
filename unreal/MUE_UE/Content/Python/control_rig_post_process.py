from pathlib import Path
import json

import unreal


NODE_SPACING_X = 512

CONSTRUCTION_Y = 0
FORWARDS_SOLVE_Y = 512
BACKWARDS_SOLVE_Y = 1024

# BEND
# TWIST
# SDK
    # POS DRIVER
    # ROT DRIVER
        # ONE AXIS
        # THREE AXIS


def main(settings_dir: Path = Path("D:\mue-maya-scripts\samples\settings"), skm_object_path="/Game/Characters/Miku/SKM_Miku.SKM_Miku"):
    #-------------------------------------------------------
    # Init
    #-------------------------------------------------------
    settings_ue_path = _import_rig_module_data(settings_dir)
    skm_asset = unreal.load_asset(skm_object_path)
    rig_post_process = unreal.ControlRigBlueprintFactory.create_control_rig_from_skeletal_mesh_or_skeleton(
        selected_object=skm_asset
    )

    controller = rig_post_process.get_controller()
    forwards_nodes = []
    forwards_solve_node = 'BeginExecution'
    controller.add_unit_node_from_struct_path(
        '/Script/ControlRig.RigUnit_BeginExecution',
        'Execute',
        unreal.Vector2D(0, FORWARDS_SOLVE_Y),
        forwards_solve_node)
    forwards_nodes.append(forwards_solve_node)


    #-------------------------------------------------------
    # ここから、json file を読み込む。
    #-------------------------------------------------------

    with open(settings_ue_path) as f:
        settings_ue_file = json.load(f)
    for i, module_name in enumerate(settings_ue_file["modules"], start=1):
        driver_type = data["driverType"]
        driven_attr = data["drivenAttr"]
        if driver_type == "oneAxisRotDriver":
            if driven_attr == "t":
                
                target = settings_ue_file["modules"][module_name]["target"]
                control_name = target + "_ctrl"
                parent_control = settings_ue_file["modules"][module_name]["parent_control"]
                parent_target = settings_ue_file["modules"][module_name]["parent_target"]
                control_shape = settings_ue_file["modules"][module_name]["control_shape"]
                control_scale = settings_ue_file["modules"][module_name]["control_scale"]
                control_offset = settings_ue_file["modules"][module_name]["control_offset"]
                            
                hips_forwards = mue_sdkOneAxisRotDriverPosDriven(
                    driver_node_name=,
                    helper_node_name=,
                    key_translation=,
                    driver_axis=,
                    driven_node_name=,
                     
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

                forwards_nodes.append(hips_forwards)



    for i, (cons, forwards, backwards) in enumerate(zip(cons_nodes[:-1], forwards_nodes[:-1], backwards_nodes[:-1])):
        controller.add_link(f'{cons}.ExecuteContext', f'{cons_nodes[i+1]}.ExecuteContext')
        controller.add_link(f'{forwards}.ExecuteContext', f'{forwards_nodes[i+1]}.ExecuteContext')
        controller.add_link(f'{backwards}.ExecuteContext', f'{backwards_nodes[i+1]}.ExecuteContext')


    finalize(rig_post_process)


def mue_sdkOneAxisRotDriverPosDriven(        
        driver_node_name,
        helper_node_name,
        key_t,
        key_translation,
        driver_axis,
        driven_node_name,
        controller,
        column_index):

    # Forwards Solve
    # Create Node
    
    sdk_node_name = driven_node_name + "_pos_sdk"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        "mue_sdkOneAxisRotDriverPosDriven",
        unreal.Vector2D(column_index*NODE_SPACING_X, FORWARDS_SOLVE_Y),
        sdk_node_name
    )
    # Set Attr
    controller.set_pin_default_value(f'{sdk_node_name}.Driver Node Name', f'{driver_node_name}', False)
    controller.set_pin_default_value(f'{sdk_node_name}.Helper Node Name', f'{helper_node_name}', False)
    for i, key_t_value in enumerate(key_t):
        controller.set_pin_default_value(f'{sdk_node_name}.Key T.{i}', f'{key_t_value}', False)
    for i, key_translation_value in enumerate(key_translation):
        controller.set_pin_default_value(f'{sdk_node_name}.Key Translation.{i}.X', f'{key_translation_value[0]}', False)
        controller.set_pin_default_value(f'{sdk_node_name}.Key Translation.{i}.Y', f'{key_translation_value[1]}', False)
        controller.set_pin_default_value(f'{sdk_node_name}.Key Translation.{i}.Z', f'{key_translation_value[2]}', False)
    controller.set_pin_default_value(f'{sdk_node_name}.Driver Axis', f'{driver_axis}', False)
    controller.set_pin_default_value(f'{sdk_node_name}.Driven Node Name', f'{driven_node_name}', False)

    



    return sdk_node_name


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