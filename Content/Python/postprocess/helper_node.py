import unreal

import constants


def build(
    helper_bone_name,
    driver_bone_name,
    driver_type,
    controller,
    column_index,
    twist=False,
    twist_axis=None
):
    if driver_type == "oneAxisRot":
        function_name = "mue_buildHalfRotJoint"

    elif driver_type == "threeAxisRot":
        function_name = "mue_buildHalfBendJoint"

        if twist_axis not in (0, 1, 2):
            raise ValueError(f"Invalid twist axis: {twist_axis}")

    else:
        raise ValueError(
            f"Unsupported helper driver type: {driver_type}"
        )

    forwards_node = helper_bone_name

    controller.add_external_function_reference_node(
        "/MUE_UE/FunctionLibrary.FunctionLibrary_C",
        function_name,
        unreal.Vector2D(
            column_index * constants.NODE_SPACING_X,
            constants.FORWARDS_SOLVE_Y
        ),
        forwards_node
    )

    # Driver Bone
    controller.set_pin_default_value(
        f"{forwards_node}.Driver Bone Name",
        driver_bone_name,
        False
    )

    # Helper Bone
    controller.set_pin_default_value(
        f"{forwards_node}.Helper Bone Name",
        helper_bone_name,
        False
    )

    # Half Bend
    if driver_type == "threeAxisRot":
        twist_axis_vectors = {
            0: "(X=1,Y=0,Z=0)",
            1: "(X=0,Y=1,Z=0)",
            2: "(X=0,Y=0,Z=1)"
        }

        controller.set_pin_default_value(
            f"{forwards_node}.Twist Axis",
            twist_axis_vectors[twist_axis],
            False
        )

        controller.set_pin_default_value(
            f"{forwards_node}.Twist",
            "True" if twist else "False",
            False
        )

    return forwards_node
