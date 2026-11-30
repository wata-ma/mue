import unreal

import constants


def _axis_to_ue(axis):
    """Mayaのローカル軸ベクトルをUEの座標系へ変換する。"""
    x, y, z = axis
    return x, -y, z


def build(
    source_bone_name,
    twist_bone_name_array,
    weights,
    driver_twist_axis,
    driven_twist_axis,
    controller,
    column_index
):
    if len(twist_bone_name_array) != len(weights):
        raise ValueError(
            "Twist bone and weight counts do not match."
        )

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

    # Source Bone
    controller.set_pin_default_value(
        f"{forwards_node}.Source Bone Name",
        source_bone_name,
        False
    )

    # Twist Axis
    driver_axis = _axis_to_ue(driver_twist_axis)
    driven_axis = _axis_to_ue(driven_twist_axis)

    for pin_name, axis in (
        ("Driver Twist Axis", driver_axis),
        ("Driven Twist Axis", driven_axis)
    ):
        x, y, z = axis

        controller.set_pin_default_value(
            f"{forwards_node}.{pin_name}",
            f"(X={x},Y={y},Z={z})",
            False
        )

    # Twist Bone Names / Weights
    name_array_pin = (
        f"{forwards_node}.Twist Bone Name Array"
    )
    weight_array_pin = (
        f"{forwards_node}.Weight Array"
    )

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
