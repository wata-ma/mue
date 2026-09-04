import unreal

import constants


def build(
    module_name,
    root_target_name,
    end_target_name,
    parent_control_name,
    control_shape_name,
    control_shape_scale_array,
    control_shape_offset_array,
    control_shape_rgb,
    control_name_array,
    column_index,
    controller):
    # Construction
    spawn_node = f"{module_name}_spawn"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_spine_spawn',
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.CONSTRUCTION_Y),
        spawn_node)

    controller.set_pin_default_value(
        f'{spawn_node}.Root Bone Name', f'{root_target_name}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.End Bone Name', f'{end_target_name}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Parent Control Name', f'{parent_control_name}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Fk Control Shape Name', f'{control_shape_name}', False)
    for i, scale in enumerate(control_shape_scale_array):
        controller.insert_array_pin(f'{spawn_node}.Control Shape Scale Array', -1, '')
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Scale Array.{i}.X', f'{scale[0]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Scale Array.{i}.Y', f'{scale[1]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Scale Array.{i}.Z', f'{scale[2]}', False)
    for i, offset in enumerate(control_shape_offset_array):
        controller.insert_array_pin(
            f'{spawn_node}.Control Shape Offset Array', -1, '')
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Offset Array.{i}.X', f'{offset[0]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Offset Array.{i}.Y', f'{offset[1]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Offset Array.{i}.Z', f'{offset[2]}', False)

    for i, name in enumerate(control_name_array):
            controller.insert_array_pin(f'{spawn_node}.Fk Control Name Array', -1, '')
            controller.set_pin_default_value(
                f'{spawn_node}.Fk Control Name Array.{i}', f'{name}', False)

    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.R', f'{control_shape_rgb[0]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.G', f'{control_shape_rgb[1]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.B', f'{control_shape_rgb[2]}', False)
    # Forwards
    spine_forwards_node = f"{module_name}_forwards"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_spine',
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.FORWARDS_SOLVE_Y),
        spine_forwards_node)
    controller.set_pin_default_value(
        f'{spine_forwards_node}.Root Fk Control Name', f'{control_name_array[0]}', False)
    controller.set_pin_default_value(
        f'{spine_forwards_node}.End Fk Control Name', f'{control_name_array[-1]}', False)
    controller.set_pin_default_value(
        f'{spine_forwards_node}.Root Bone Name', f'{root_target_name}', False)
    controller.set_pin_default_value(
        f'{spine_forwards_node}.End Bone Name', f'{end_target_name}', False)

    # Backwards
    spine_backwards_node = f"{module_name}_backwards"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_spine_backwardsSolve',
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.BACKWARDS_SOLVE_Y),
        spine_backwards_node)
    controller.set_pin_default_value(
        f'{spine_backwards_node}.Root Fk Control Name', f'{control_name_array[0]}', False)
    controller.set_pin_default_value(
        f'{spine_backwards_node}.End Fk Control Name', f'{control_name_array[-1]}', False)
    controller.set_pin_default_value(
        f'{spine_backwards_node}.Root Bone Name', f'{root_target_name}', False)
    controller.set_pin_default_value(
        f'{spine_backwards_node}.End Bone Name', f'{end_target_name}', False)
    return spawn_node, spine_forwards_node, spine_backwards_node