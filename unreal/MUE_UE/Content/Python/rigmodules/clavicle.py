import unreal

import constants


def build(
    module_name,

    target_name,
    root_control_name,
    end_target_name,
    end_control_name,
    parent_control_name,
    parent_target_name,
    
    control_shape_name,
    control_shape_scale,
    control_shape_offset,
    
    end_control_shape_name,
    end_control_shape_scale,
    end_control_shape_offset,
    
    control_shape_rgb,
        
    controller,
    column_index
):
    # ---------------------------------------------------
    # Construction Event
    # ---------------------------------------------------
    # Create Node
    spawn_node = f"{module_name}_spawn"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_clavicle_spawn',
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.CONSTRUCTION_Y),
        spawn_node)

    # Set Attr
    controller.set_pin_default_value(
        f'{spawn_node}.Target Name', f'{target_name}', False)

    controller.set_pin_default_value(
        f'{spawn_node}.Root Control Name', f'{root_control_name}', False)

    controller.set_pin_default_value(
            f'{spawn_node}.End Control Name', f'{end_control_name}', False)

    controller.set_pin_default_value(
            f'{spawn_node}.End Target Name', f'{end_target_name}', False)

    controller.set_pin_default_value(
        f'{spawn_node}.Parent Control Name', f'{parent_control_name}', False)

    #----------------------------------------------
    # Root
    #----------------------------------------------

    controller.set_pin_default_value(
        f'{spawn_node}.Root Control Shape Name',
        f'MUEGizmoLibrary.{control_shape_name}', False)

    controller.set_pin_default_value(
        f'{spawn_node}.Root Control Shape Scale.X', f'{control_shape_scale[0]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Root Control Shape Scale.Y', f'{control_shape_scale[1]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Root Control Shape Scale.Z', f'{control_shape_scale[2]}', False)
    
    controller.set_pin_default_value(
        f'{spawn_node}.Root Control Shape Offset.X', f'{control_shape_offset[0]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Root Control Shape Offset.Y', f'{control_shape_offset[1]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Root Control Shape Offset.Z', f'{control_shape_offset[2]}', False)

    #----------------------------------------------
    # End
    #----------------------------------------------

    controller.set_pin_default_value(
        f'{spawn_node}.End Control Shape Name',
        f'MUEGizmoLibrary.{end_control_shape_name}', False)

    controller.set_pin_default_value(
        f'{spawn_node}.End Control Shape Scale.X', f'{end_control_shape_scale[0]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.End Control Shape Scale.Y', f'{end_control_shape_scale[1]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.End Control Shape Scale.Z', f'{end_control_shape_scale[2]}', False)
    
    controller.set_pin_default_value(
        f'{spawn_node}.End Control Shape Offset.X', f'{end_control_shape_offset[0]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.End Control Shape Offset.Y', f'{end_control_shape_offset[1]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.End Control Shape Offset.Z', f'{end_control_shape_offset[2]}', False)
    
    #----------------------------------------------
    # Common RGB
    #----------------------------------------------
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.R', f'{control_shape_rgb[0]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.G', f'{control_shape_rgb[1]}', False)
    controller.set_pin_default_value(
        f'{spawn_node}.Control Shape RGB.B', f'{control_shape_rgb[2]}', False)
    # ---------------------------------------------------
    # Forwards Solve
    # ---------------------------------------------------
    # Create Node
    forwards_node = module_name
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        "mue_clavicle",
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.FORWARDS_SOLVE_Y),
        forwards_node
    )
    # Set Attr
    controller.set_pin_default_value(
        f'{forwards_node}.Root Control Name', f'{root_control_name}', False)
    controller.set_pin_default_value(
        f'{forwards_node}.End Control Name', f'{end_control_name}', False)
        
    controller.set_pin_default_value(
        f'{forwards_node}.Target Name', f'{target_name}', False)

    # ---------------------------------------------------
    # Backwards Solve
    # ---------------------------------------------------
    # Create Node
    backwards_node = f"{module_name}_backwards"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        "mue_clavicle_backwardsSolve",
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.BACKWARDS_SOLVE_Y),
        backwards_node
    )
    # Set Attr
    controller.set_pin_default_value(
        f'{backwards_node}.Root Control Name', f'{root_control_name}', False)
    controller.set_pin_default_value(
        f"{backwards_node}.End Control Name",
        f"{end_control_name}",
        False,
    )
    controller.set_pin_default_value(
        f'{backwards_node}.Target Name', f'{target_name}', False)
    controller.set_pin_default_value(
        f"{backwards_node}.End Target Name",
        f"{end_target_name}",
        False,
    )

    return spawn_node, forwards_node, backwards_node
