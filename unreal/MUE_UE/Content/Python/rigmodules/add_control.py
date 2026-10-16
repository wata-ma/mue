import unreal

import constants


def build(
    module_name,
    control_name,
    target_name,
    parent_control_name,
    controller,
    column_index,
    control_shape_name,
    control_shape_scale,
    control_shape_offset,
    control_shape_rgb):

    # -------------------------------------------------------------------------
    # Construction Event
    # -------------------------------------------------------------------------
    spawn_node = f"{module_name}_addControl_spawn"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_addControl_spawn',
        unreal.Vector2D(column_index*constants.NODE_SPACING_X, constants.CONSTRUCTION_Y),
        spawn_node)

    controller.set_pin_default_value(
        f'{spawn_node}.Target Name', f'{target_name}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Name', f'{control_name}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Parent Control Name', f'{parent_control_name}', False)

    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape Name', f'MUEGizmoLibrary.{control_shape_name}', False)

    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape Scale.X', f'{control_shape_scale[0]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape Scale.Y', f'{control_shape_scale[1]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape Scale.Z', f'{control_shape_scale[2]}', False)
    
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape Offset.X', f'{control_shape_offset[0]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape Offset.Y', f'{control_shape_offset[1]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape Offset.Z', f'{control_shape_offset[2]}', False)

    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.R', f'{control_shape_rgb[0]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.G', f'{control_shape_rgb[1]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.B', f'{control_shape_rgb[2]}', False)

    # -------------------------------------------------------------------------
    # Forwards Solve
    # -------------------------------------------------------------------------
    root_forwards_node = f"{module_name}_addControl"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        "mue_addControl",
        unreal.Vector2D(column_index*constants.NODE_SPACING_X, constants.FORWARDS_SOLVE_Y),
        root_forwards_node
    )
    # Set Attr
    controller.set_pin_default_value(
        f'{root_forwards_node}.Target Name', f'{target_name}', False)
    controller.set_pin_default_value(
        f'{root_forwards_node}.Control Name', f'{control_name}', False)
    controller.set_pin_default_value(
        f'{root_forwards_node}.Parent Control Name', f'{parent_control_name}', False)


    # -------------------------------------------------------------------------
    # Backwards Solve
    # -------------------------------------------------------------------------
    root_node_backwards_node = f"{module_name}_addControl_backwards"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        "mue_addControl_backwardsSolve",
        unreal.Vector2D(column_index*constants.NODE_SPACING_X, constants.BACKWARDS_SOLVE_Y),
        root_node_backwards_node
    )
    controller.set_pin_default_value(
        f'{root_node_backwards_node}.Target Name', f'{target_name}', False)
    controller.set_pin_default_value(
        f'{root_node_backwards_node}.Control Name', f'{control_name}', False)
    
    return spawn_node, root_forwards_node, root_node_backwards_node