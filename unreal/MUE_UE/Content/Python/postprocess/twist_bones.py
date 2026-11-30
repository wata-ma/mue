import unreal

import constants


def build(
    source_bone_name,
    twist_bone_name_array,
    weights,
    controller,
    column_index
):
    if len(twist_bone_name_array) != len(weights):
        raise ValueError(
            "Twist bone and weight counts do not match."
        )

    if not all(0.0 <= weight <= 1.0 for weight in weights):
        raise ValueError("Invalid twist weight.")

    forwards_node = f"{source_bone_name}_twist"

    controller.add_external_function_reference_node(
        "/MUE_UE/FunctionLibrary.FunctionLibrary_C",
        "mue_buildTwistBones",
        unreal.Vector2D(
            column_index * constants.NODE_SPACING_X,
            constants.FORWARDS_SOLVE_Y
        ),
        forwards_node
    )

    controller.set_pin_default_value(
        f"{forwards_node}.Source Bone Name",
        source_bone_name,
        False
    )

    name_array_pin = f"{forwards_node}.Twist Bone Name Array"
    weight_array_pin = f"{forwards_node}.Weight Array"

    for i, (name, weight) in enumerate(
        zip(twist_bone_name_array, weights)
    ):
        controller.insert_array_pin(
            name_array_pin, -1, ""
        )
        controller.set_pin_default_value(
            f"{name_array_pin}.{i}",
            name,
            False
        )

        controller.insert_array_pin(
            weight_array_pin, -1, "0.0"
        )
        controller.set_pin_default_value(
            f"{weight_array_pin}.{i}",
            str(weight),
            False
        )

    return forwards_node
