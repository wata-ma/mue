import unreal

import constants


def build(
    bend_bone_name,
    src_bone_name,
    controller,
    column_index):

    
    # Forwards Solve
    # Create Node
    forwards_node = f"{src_bone_name}_bend"
    controller.add_external_function_reference_node(
        '/MUE_UE/FunctionLibrary.FunctionLibrary_C',
        "mue_buildBendBone",
        unreal.Vector2D(column_index*constants.NODE_SPACING_X, constants.FORWARDS_SOLVE_Y),
        forwards_node
    )
    # Set Attr
    controller.set_pin_default_value(
        f'{forwards_node}.Source Bone Name', f'{src_bone_name}', False)
    controller.set_pin_default_value(
        f'{forwards_node}.Bend Bone Name', f'{bend_bone_name}', False)
    

    return forwards_node