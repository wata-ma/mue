import unreal

import constants


def build(
    module_name,
    leg_root_target_name,
    leg_end_target_name,
    parent_control_name,
    leg_control_shape_name,
    leg_control_shape_scale_array,
    leg_control_shape_offset_array,
    leg_control_name_array,
    
    ball_target_name,
    ball_control_name,
    ball_control_shape_name,
    ball_control_scale,
    ball_control_offset,

    control_shape_rgb,

    column_index,
    controller
):

    # Construction
    spawn_node = f"{module_name}_spawn"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_legFoot_spawn',
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.CONSTRUCTION_Y),
        spawn_node)

    # Leg
    controller.set_pin_default_value(
        f'{spawn_node}.Leg Root Bone Name', leg_root_target_name, False)
    controller.set_pin_default_value(
        f'{spawn_node}.Leg End Bone Name', leg_end_target_name, False)
    controller.set_pin_default_value(
        f'{spawn_node}.Parent Control Name', parent_control_name, False)
    controller.set_pin_default_value(
        f'{spawn_node}.Leg Fk Control Shape Name', leg_control_shape_name, False)
    for i, scale in enumerate(leg_control_shape_scale_array):
        controller.insert_array_pin(f'{spawn_node}.Leg Fk Control Shape Scale Array', -1, '')
        controller.set_pin_default_value(
            f'{spawn_node}.Leg Fk Control Shape Scale Array.{i}.X', f'{scale[0]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Leg Fk Control Shape Scale Array.{i}.Y', f'{scale[1]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Leg Fk Control Shape Scale Array.{i}.Z', f'{scale[2]}', False)
    for i, offset in enumerate(leg_control_shape_offset_array):
        controller.insert_array_pin(
            f'{spawn_node}.Leg Fk Control Shape Offset Array', -1, '')
        controller.set_pin_default_value(
            f'{spawn_node}.Leg Fk Control Shape Offset Array.{i}.X', f'{offset[0]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Leg Fk Control Shape Offset Array.{i}.Y', f'{offset[1]}', False)
        controller.set_pin_default_value(
            f'{spawn_node}.Leg Fk Control Shape Offset Array.{i}.Z', f'{offset[2]}', False)
    for i, name in enumerate(leg_control_name_array):
        controller.insert_array_pin(f'{spawn_node}.Leg Fk Control Name Array', -1, '')
        controller.set_pin_default_value(
            f'{spawn_node}.Leg Fk Control Name Array.{i}', name, False)

    # Ball
    controller.set_pin_default_value(
        f'{spawn_node}.Ball Bone Name', ball_target_name, False)
    controller.set_pin_default_value(
        f'{spawn_node}.Ball Fk Control Name', ball_control_name, False)
    controller.set_pin_default_value(
        f'{spawn_node}.Ball Fk Control Shape Name', ball_control_shape_name, False)
    controller.set_pin_default_value(
        f'{spawn_node}.Ball Fk Control Shape Scale.X', f'{ball_control_scale[0]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Ball Fk Control Shape Scale.Y', f'{ball_control_scale[1]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Ball Fk Control Shape Scale.Z', f'{ball_control_scale[2]}', False)    
    controller.set_pin_default_value(
        f'{spawn_node}.Ball Fk Control Shape Offset.X', f'{ball_control_offset[0]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Ball Fk Control Shape Offset.Y', f'{ball_control_offset[1]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Ball Fk Control Shape Offset.Z', f'{ball_control_offset[2]}', False)

    # Color
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.R', f'{control_shape_rgb[0]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.G', f'{control_shape_rgb[1]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.B', f'{control_shape_rgb[2]}', False)
    
    # Forwards
    forwards_node = f"{module_name}_forwards"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_legFoot',
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.FORWARDS_SOLVE_Y),
        forwards_node)
    controller.set_pin_default_value(
        f'{forwards_node}.Root Fk Control Name', leg_control_name_array[0], False)
    controller.set_pin_default_value(
        f'{forwards_node}.End Fk Control Name', leg_control_name_array[-1], False)
    controller.set_pin_default_value(
        f'{forwards_node}.Root Bone Name', leg_root_target_name, False)
    controller.set_pin_default_value(
        f'{forwards_node}.End Bone Name', leg_end_target_name, False)

    controller.set_pin_default_value(
        f'{forwards_node}.Ball Bone Name', ball_target_name, False)
    controller.set_pin_default_value(
        f'{forwards_node}.Ball Control Name', ball_control_name, False)

    # Backwards
    backwards_node = f"{module_name}_backwards"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_legFoot_backwardsSolve',
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.BACKWARDS_SOLVE_Y),
        backwards_node)
    controller.set_pin_default_value(
        f'{backwards_node}.Root Fk Control Name', leg_control_name_array[0], False)
    controller.set_pin_default_value(
        f'{backwards_node}.End Fk Control Name', leg_control_name_array[-1], False)
    controller.set_pin_default_value(
        f'{backwards_node}.Root Bone Name', leg_root_target_name, False)
    controller.set_pin_default_value(
        f'{backwards_node}.End Bone Name', leg_end_target_name, False)

    controller.set_pin_default_value(
        f'{backwards_node}.Ball Fk Control Name', ball_target_name, False)
    controller.set_pin_default_value(
        f'{backwards_node}.Ball Bone Name', ball_control_name, False)
    
    return spawn_node, forwards_node, backwards_node
