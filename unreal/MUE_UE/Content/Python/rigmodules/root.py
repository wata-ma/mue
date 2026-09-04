import unreal

import constants


def build(
    target_name,    
    control_name_array,
    control_shape_name,
    control_shape_scale_array,
    control_shape_offset_array,
    control_shape_rgb,
    controller,
    column_index,
    ):

    # ---------------------------------------------------------------------------------
    # Construction Event
    # ---------------------------------------------------------------------------------
    # Create Node
    module_name = "root"
    spawn_node = f"{module_name}_spawn"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_root_spawn',
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.CONSTRUCTION_Y),
        spawn_node)

    # Set Attr
    controller.set_pin_default_value(
        f'{spawn_node}.Root Bone Name',
        target_name,
        False)

    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape Name',
        f'MUEGizmoLibrary.{control_shape_name}',
        False)

    for i, name in enumerate(control_name_array):
        controller.insert_array_pin(f'{spawn_node}.Control Name Array', -1, '')
        controller.set_pin_default_value(
            f'{spawn_node}.Control Name Array.{i}', name, False)

    for i, scale in enumerate(control_shape_scale_array):
        controller.insert_array_pin(f'{spawn_node}.Control Shape Scale Array', -1, '')
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Scale Array.{i}.X', str(scale[0]), False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Scale Array.{i}.Y', str(scale[1]), False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Scale Array.{i}.Z', str(scale[2]), False)
    for i, offset in enumerate(control_shape_offset_array):
        controller.insert_array_pin(f'{spawn_node}.Control Shape Offset Array', -1, '')
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Offset Array.{i}.X', str(offset[0]), False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Offset Array.{i}.Y', str(offset[1]), False)
        controller.set_pin_default_value(
            f'{spawn_node}.Control Shape Offset Array.{i}.Z', str(offset[2]), False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.R', f'{control_shape_rgb[0]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.G', f'{control_shape_rgb[1]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.B', f'{control_shape_rgb[2]}', False)
    # ---------------------------------------------------------------------------------
    # Forwards Solve
    # ---------------------------------------------------------------------------------
    # Create Node
    forwards_node = module_name
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        "mue_root",
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.FORWARDS_SOLVE_Y),
        forwards_node
    )
    # Set Attr
    controller.set_pin_default_value(
        f'{forwards_node}.Root Bone Name', target_name, False)
    for i, name in enumerate(control_name_array):
        controller.insert_array_pin(
            f'{forwards_node}.Control Name Array', -1, '')
        controller.set_pin_default_value(
            f'{forwards_node}.Control Name Array.{i}', name, False)

    # ---------------------------------------------------------------------------------
    # Backwards Solve
    # ---------------------------------------------------------------------------------
    # Create Node
    backwards_node = f"{module_name}_backwards"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        "mue_root_backwardsSolve",
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.BACKWARDS_SOLVE_Y),
        backwards_node
    )
    # Set Attr
    controller.set_pin_default_value(
        f'{backwards_node}.Root Bone Name', f'{target_name}', False)
    for i, name in enumerate(control_name_array):
        controller.insert_array_pin(
            f'{backwards_node}.Control Name Array', -1, '')
        controller.set_pin_default_value(
            f'{backwards_node}.Control Name Array.{i}', name, False)
    return spawn_node, forwards_node, backwards_node