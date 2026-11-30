
import unreal

import constants


_FUNCTION_LIBRARY = (
    "/MUE_UE/FunctionLibrary.FunctionLibrary_C"
)

_CHANNELS = {
    "t": {
        "key": "keyTranslation",
        "blend": "mue_blendWeightedVector",
        "blendInput": "Vector",
        "blendOutput": "OutVector",
        "transformPin": "Translation",
        "default": "(X=0,Y=0,Z=0)",
    },
    "r": {
        "key": "keyRotation",
        "blend": "mue_blendWeightedRotate",
        "blendInput": "rotate",
        "blendOutput": "outRotate",
        "transformPin": "Rotation",
        "default": "(X=0,Y=0,Z=0,W=1)",
    },
    "s": {
        "key": "keyScale",
        "blend": "mue_blendWeightedScale",
        "blendInput": "Scale",
        "blendOutput": "OutScale",
        "transformPin": "Scale",
        "default": "(X=1,Y=1,Z=1)",
    },
}


def build(
    data,
    controller,
    column_index,
):
    aux_name = data["auxJoint"]

    forwards_nodes = []
    output_pins = {}

    # Translation / Rotation / Scale
    for attr in ("t", "r", "s"):
        sdk_data = [
            item
            for item in data["sdkNodes"]
            if item["drivenAttr"] == attr
        ]

        sdk_outputs = []
        weights = []

        for i, item in enumerate(sdk_data):
            prefix = f"{aux_name}_{attr}_{i}"

            driver_node = _build_driver(
                item,
                controller,
                prefix,
                column_index,
            )

            sdk_node, output_pin = _build_sdk(
                item,
                controller,
                prefix,
                column_index,
            )

            _link(
                controller,
                f"{driver_node}.Out Value",
                f"{sdk_node}.inputT",
            )

            forwards_nodes.append(sdk_node)
            sdk_outputs.append(output_pin)
            weights.append(item["weight"])

            column_index += 1

        # SDKなし
        if not sdk_outputs:
            continue

        # SDKが1個、Weightが1の場合
        if len(sdk_outputs) == 1 and weights[0] == 1.0:
            output_pins[attr] = sdk_outputs[0]
            continue

        # 複数SDK、またはWeightが1以外の場合
        blend_node, output_pin = _build_blend(
            attr,
            sdk_outputs,
            weights,
            controller,
            aux_name,
            column_index,
        )

        forwards_nodes.append(blend_node)
        output_pins[attr] = output_pin

        column_index += 1

    # 最終Transformの適用
    apply_node = _build_apply_transform(
        aux_name,
        output_pins,
        controller,
        column_index,
    )

    forwards_nodes.append(apply_node)
    column_index += 1

    return forwards_nodes, column_index


# --------------------------------------------------
# Driver
# --------------------------------------------------

def _build_driver(
    data,
    controller,
    prefix,
    column_index,
):
    driver_type = data["driverType"]

    if driver_type == "position":
        function_name = "mue_getPositionDriver"

    elif driver_type in (
        "oneAxisRot",
        "threeAxisRot",
    ):
        function_name = "mue_getBendDriver"

    else:
        raise ValueError(
            f"Unsupported driver type: {driver_type}"
        )

    node = _add_function(
        controller,
        function_name,
        f"{prefix}_driver",
        column_index,
        y_offset=-400,
    )

    _set_pin(
        controller,
        f"{node}.Driver Bone Name",
        data["driverNode"],
    )

    if driver_type == "position":
        _set_pin(
            controller,
            f"{node}.Driver Axis",
            _vector(data["driverAxis"]),
        )

    else:
        _set_pin(
            controller,
            f"{node}.Axis Orient",
            _quaternion(data["axisOrient"]),
        )

        _set_pin(
            controller,
            f"{node}.Bend H",
            _bool(data["driverAxis"] == "h"),
        )

        _set_pin(
            controller,
            f"{node}.Full Rotation",
            _bool(data["bendMode"] == 0),
        )

    return node


# --------------------------------------------------
# SDK
# --------------------------------------------------

def _build_sdk(
    data,
    controller,
    prefix,
    column_index,
):
    driven_attr = data["drivenAttr"]
    channel = _CHANNELS[driven_attr]

    key_t = data["keyT"]
    key_values = data[channel["key"]]

    if len(key_t) < 2:
        raise ValueError(
            "At least two SDK keys are required."
        )

    if len(key_t) != len(key_values):
        raise ValueError(
            "SDK key counts do not match."
        )

    if driven_attr == "r":
        function_name = "mue_sdkRotate"
        key_pin = "keyRotate"
        output_pin = "outRotate"
        formatter = _quaternion

    else:
        function_name = "mue_sdkVector"
        key_pin = "keyVector"
        output_pin = "outVector"
        formatter = _vector

    node = _add_function(
        controller,
        function_name,
        f"{prefix}_sdk",
        column_index,
    )

    _set_array(
        controller,
        f"{node}.keyT",
        key_t,
        str,
    )

    _set_array(
        controller,
        f"{node}.{key_pin}",
        key_values,
        formatter,
    )

    if driven_attr != "r":
        _set_pin(
            controller,
            f"{node}.Smooth Step",
            "True",
        )

    return node, f"{node}.{output_pin}"


# --------------------------------------------------
# Blend Weighted
# --------------------------------------------------

def _build_blend(
    driven_attr,
    sdk_outputs,
    weights,
    controller,
    aux_name,
    column_index,
):
    channel = _CHANNELS[driven_attr]

    node = _add_function(
        controller,
        channel["blend"],
        f"{aux_name}_{driven_attr}_blend",
        column_index,
    )

    value_array_pin = (
        f"{node}.{channel['blendInput']}"
    )

    weight_array_pin = f"{node}.weight"

    for i, (output_pin, weight) in enumerate(
        zip(sdk_outputs, weights)
    ):
        controller.insert_array_pin(
            value_array_pin,
            -1,
            channel["default"],
        )

        _link(
            controller,
            output_pin,
            f"{value_array_pin}.{i}",
        )

        controller.insert_array_pin(
            weight_array_pin,
            -1,
            "0.0",
        )

        _set_pin(
            controller,
            f"{weight_array_pin}.{i}",
            str(weight),
        )

    return node, f"{node}.{channel['blendOutput']}"


# --------------------------------------------------
# Apply Transform
# --------------------------------------------------

def _build_apply_transform(
    aux_name,
    output_pins,
    controller,
    column_index,
):
    node = _add_function(
        controller,
        "mue_applyAuxTransform",
        f"{aux_name}_apply",
        column_index,
    )

    _set_pin(
        controller,
        f"{node}.Aux Bone Name",
        aux_name,
    )

    for attr in ("t", "r", "s"):
        channel = _CHANNELS[attr]

        target_pin = (
            f"{node}.{channel['transformPin']}"
        )

        if attr in output_pins:
            _link(
                controller,
                output_pins[attr],
                target_pin,
            )

        else:
            _set_pin(
                controller,
                target_pin,
                channel["default"],
            )

    return node


# --------------------------------------------------
# RigVM utilities
# --------------------------------------------------

def _add_function(
    controller,
    function_name,
    node_name,
    column_index,
    y_offset=0,
):
    node = controller.add_external_function_reference_node(
        _FUNCTION_LIBRARY,
        function_name,
        unreal.Vector2D(
            column_index * constants.NODE_SPACING_X,
            constants.FORWARDS_SOLVE_Y + y_offset,
        ),
        node_name,
    )

    if node is None:
        raise RuntimeError(
            f"Failed to add function: {function_name}"
        )

    return node.get_node_path()


def _set_pin(controller, pin, value):
    controller.set_pin_default_value(
        pin,
        str(value),
        False,
    )


def _set_array(
    controller,
    pin,
    values,
    formatter,
):
    for i, value in enumerate(values):
        value = formatter(value)

        controller.insert_array_pin(
            pin,
            -1,
            value,
        )

        _set_pin(
            controller,
            f"{pin}.{i}",
            value,
        )


def _link(controller, source, target):
    if not controller.add_link(source, target):
        raise RuntimeError(
            f"Failed to connect: {source} -> {target}"
        )


def _vector(value):
    x, y, z = value
    return f"(X={x},Y={y},Z={z})"


def _quaternion(value):
    x, y, z, w = value
    return f"(X={x},Y={y},Z={z},W={w})"


def _bool(value):
    return "True" if value else "False"
