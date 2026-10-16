import unreal

import constants


def build(
    
    source_bone_name,
    twist_bone_name_array,
    controller,
    column_index):

    # Forwards
    forwards_node = f"{source_bone_name}_twist"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        'mue_buildTwistBones',
        unreal.Vector2D(
            column_index*constants.NODE_SPACING_X,
            constants.FORWARDS_SOLVE_Y),
        forwards_node)

    controller.set_pin_default_value(
        f'{forwards_node}.Source Bone Name', f'{source_bone_name}', False)

    for i, name in enumerate(twist_bone_name_array):
        controller.insert_array_pin(f'{forwards_node}.Twist Bone Name Array', -1, '')
        controller.set_pin_default_value(
            f'{forwards_node}.Twist Bone Name Array.{i}', f'{name}', False)
    return forwards_node
