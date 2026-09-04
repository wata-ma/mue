import unreal

import constants



def build(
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
        unreal.Vector2D(column_index*constants.NODE_SPACING_X, constants.CONSTRUCTION_Y),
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
        unreal.Vector2D(column_index*constants.NODE_SPACING_X, constants.FORWARDS_SOLVE_Y),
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
        unreal.Vector2D(column_index*constants.NODE_SPACING_X, constants.BACKWARDS_SOLVE_Y),
        chain_backwards_node)
    controller.set_pin_default_value(f'{chain_backwards_node}.Root Control Name', f'{control_name_list[0]}', False)
    controller.set_pin_default_value(f'{chain_backwards_node}.End Control Name', f'{control_name_list[-1]}', False)
    controller.set_pin_default_value(f'{chain_backwards_node}.Root Bone Name', f'{root_target_name}', False)
    controller.set_pin_default_value(f'{chain_backwards_node}.End Bone Name', f'{end_target_name}', False)
    return chain_spawn_node, chain_forwards_node, chain_backwards_node
