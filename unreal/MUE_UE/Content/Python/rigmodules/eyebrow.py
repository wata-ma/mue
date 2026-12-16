import unreal

import constants


def build(
    module_name,
    target_name_array,
    control_name_array,
    parent_control_name,
    control_shape_name,
    control_shape_scale_array,
    control_shape_offset_array,
    control_shape_rgb_array,
    
    column_index,
    controller):
    # Construction
    spawn_node = f"{module_name}_spawn"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_eyebrow_spawn',
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.CONSTRUCTION_Y),
        spawn_node)

    for i, target in enumerate(target_name_array):
        controller.insert_array_pin(f'{spawn_node}.Target Name Array', -1, '')
        controller.set_pin_default_value(
            f'{spawn_node}.Target Name Array.{i}', f'{target}', False)
        
    for i, ctrl in enumerate(control_name_array):
        controller.insert_array_pin(f'{spawn_node}.Control Name Array', -1, '')
        controller.set_pin_default_value(
            f'{spawn_node}.Control Name Array.{i}', f'{ctrl}', False)

    controller.set_pin_default_value(
        f'{spawn_node}.Parent Control Name', f'{parent_control_name}', False)

    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape Name', f'{control_shape_name}', False)

    for i, scale in enumerate(control_shape_scale_array):
        controller.insert_array_pin(f'{spawn_node}.Control Shape Scale Array', -1, '')
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Scale Array.{i}.X', f'{scale[0]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Scale Array.{i}.Y', f'{scale[1]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Scale Array.{i}.Z', f'{scale[2]}', False)

    for i, offset in enumerate(control_shape_offset_array):
        controller.insert_array_pin(f'{spawn_node}.Control Shape Offset Array', -1, '')
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Offset Array.{i}.X', f'{offset[0]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Offset Array.{i}.Y', f'{offset[1]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Offset Array.{i}.Z', f'{offset[2]}', False)

    for i, rgb in enumerate(control_shape_rgb_array):
        controller.insert_array_pin(f'{spawn_node}.Control Shape RGB Array', -1, '')
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape RGB Array.{i}.R', f'{rgb[0]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape RGB Array.{i}.G', f'{rgb[1]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape RGB Array.{i}.B', f'{rgb[2]}', False)
    
    # -------------------------------------------------------------------------------------
    # Forwards
    # -------------------------------------------------------------------------------------
    forwards_node = f"{module_name}_forwards"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_eyebrow',
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.FORWARDS_SOLVE_Y),
        forwards_node)

    for i, target in enumerate(target_name_array):
            controller.insert_array_pin(f'{forwards_node}.Target Name Array', -1, '')
            controller.set_pin_default_value(
                f'{forwards_node}.Target Name Array.{i}', f'{target}', False)
            
    for i, ctrl in enumerate(control_name_array):
        controller.insert_array_pin(f'{forwards_node}.Control Name Array', -1, '')
        controller.set_pin_default_value(
            f'{forwards_node}.Control Name Array.{i}', f'{ctrl}', False)


    # -------------------------------------------------------------------------------------
    # Backwards
    # -------------------------------------------------------------------------------------
    backwards_node = f"{module_name}_backwards"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_eyebrow_backwardsSolve',
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.BACKWARDS_SOLVE_Y),
        backwards_node)

    for i, target in enumerate(target_name_array):
            controller.insert_array_pin(f'{backwards_node}.Target Name Array', -1, '')
            controller.set_pin_default_value(
                f'{backwards_node}.Target Name Array.{i}', f'{target}', False)
            
    for i, ctrl in enumerate(control_name_array):
        controller.insert_array_pin(f'{backwards_node}.Control Name Array', -1, '')
        controller.set_pin_default_value(
            f'{backwards_node}.Control Name Array.{i}', f'{ctrl}', False)

    return spawn_node, forwards_node, backwards_node
