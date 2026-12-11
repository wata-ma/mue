import math

import maya.cmds as cmds

from . import main as sdk
from . import settings as sdk_settings
from ...constants import XYZ


def add(
    driver_node,
    driven_node,
    driver_type,
    driver_rot_axis: XYZ,
    driver_twist_axis: XYZ,
    s=False,
    r=False,
    t=False
):
    """既存のDriven NodeにSDKを追加する。"""

    validate_driver_node(driver_node)

    if not any((s, r, t)):
        raise ValueError(
            "Select at least one driven attribute."
        )

    rotation_driver_types = (
        sdk_settings.DriverType.ONE_AXIS_ROT,
        sdk_settings.DriverType.THREE_AXIS_ROT
    )

    if driver_type not in (
        sdk_settings.DriverType.POSITION,
        *rotation_driver_types
    ):
        raise ValueError(
            f"Unsupported driver type: {driver_type}"
        )

    if not isinstance(driver_rot_axis, XYZ):
        raise ValueError("Invalid Driver Axis.")

    if driver_type in rotation_driver_types:
        if not isinstance(driver_twist_axis, XYZ):
            raise ValueError("Invalid Twist Axis.")

        sdk.get_bend_driver_settings(
            driver_rot_axis,
            driver_twist_axis
        )

    axis = driver_rot_axis.name.lower()

    # 重複チェック
    for driven_attr, enabled in (
        ("t", t),
        ("r", r),
        ("s", s)
    ):
        if not enabled:
            continue

        existing_sdk = _find_existing_mapping(
            driver_node,
            driven_node,
            driver_type,
            driver_rot_axis,
            driver_twist_axis,
            driven_attr
        )

        if existing_sdk:
            twist_axis_info = (
                f"Twist Axis: {driver_twist_axis.name}\n"
                if driver_type in rotation_driver_types
                else ""
            )

            raise ValueError(
                "An SDK with the same settings already exists.\n"
                f"Driver: {driver_node.name()}\n"
                f"Driver Type: {driver_type.value}\n"
                f"Driver Axis: {axis.upper()}\n"
                f"{twist_axis_info}"
                f"Driven Attribute: {driven_attr.upper()}\n"
                f"SDK Node: {existing_sdk}"
            )

    # Position
    if driver_type == sdk_settings.DriverType.POSITION:
        return sdk.initialize_sdk(
            driver_node.plug("t" + axis),
            driven_node,
            driver_type,
            driven_attr_is_scale=s,
            driven_attr_is_rotate=r,
            driven_attr_is_translate=t
        )

    # One Axis Rotation
    if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT:
        return sdk.initialize_sdk_for_one_axis_rot(
            driver_node,
            driver_rot_axis,
            driver_twist_axis,
            driven_node,
            s=s,
            r=r,
            t=t
        )

    # Three Axis Rotation
    driver_input = sdk.initialize_bend_driver(
        driver_node,
        driver_axis=driver_rot_axis,
        twist_axis=driver_twist_axis
    )

    sdk_nodes = []

    for enabled, initialize in (
        (t, sdk.initialize_bend_pos_driven),
        (r, sdk.initialize_bend_rot_driven),
        (s, sdk.initialize_bend_scale_driven)
    ):
        if enabled:
            sdk_nodes.append(
                initialize(
                    driver_input,
                    driven_node
                )
            )

    return sdk_nodes


def _get_source_plug(destination):
    sources = cmds.listConnections(
        destination,
        source=True,
        destination=False,
        plugs=True,
        skipConversionNodes=True
    ) or []

    if len(sources) != 1:
        return None

    return sources[0]


def _is_same_position_driver(
    sdk_node,
    driver_node,
    driver_axis
):
    axis = driver_axis.name.lower()
    sdk_input = f"{sdk_node}.inputT"

    # 直接接続された旧形式にも対応する。
    if cmds.isConnected(
        driver_node.plug("t" + axis).name(),
        sdk_input,
        ignoreUnitConversion=True
    ):
        return True

    source = _get_source_plug(sdk_input)

    if source is None:
        return False

    dm_node, dm_attr = source.rsplit(".", 1)

    if cmds.nodeType(dm_node) != "decomposeMatrix":
        return False

    if dm_attr not in (
        "outputTranslate" + axis.upper(),
        "ot" + axis
    ):
        return False

    matrix_source = _get_source_plug(
        f"{dm_node}.inputMatrix"
    )

    if matrix_source is None:
        return False

    mm_node, _ = matrix_source.rsplit(".", 1)

    if cmds.nodeType(mm_node) != "multMatrix":
        return False

    return (
        cmds.isConnected(
            f"{mm_node}.matrixSum",
            f"{dm_node}.inputMatrix"
        )
        and cmds.isConnected(
            driver_node.matrix.name(),
            f"{mm_node}.matrixIn[0]"
        )
    )


def _is_same_driver(
    sdk_node,
    driver_node,
    driver_type,
    driver_axis,
    twist_axis
):
    if driver_type == sdk_settings.DriverType.POSITION:
        return _is_same_position_driver(
            sdk_node,
            driver_node,
            driver_axis
        )

    if driver_type not in (
        sdk_settings.DriverType.ONE_AXIS_ROT,
        sdk_settings.DriverType.THREE_AXIS_ROT
    ):
        return False

    expected_output, expected_orient = (
        sdk.get_bend_driver_settings(
            driver_axis,
            twist_axis
        )
    )

    sdk_input = f"{sdk_node}.inputT"

    source = _get_source_plug(sdk_input)

    if source is None:
        return False

    bend_node, _ = source.rsplit(".", 1)

    if cmds.nodeType(bend_node) != "mue_bendDriver":
        return False

    if not cmds.isConnected(
        f"{bend_node}.{expected_output}",
        sdk_input,
        ignoreUnitConversion=True
    ):
        return False

    if not cmds.isConnected(
        driver_node.r.name(),
        f"{bend_node}.r"
    ):
        return False

    current_orient = cmds.getAttr(
        f"{bend_node}.axisOrient"
    )[0]

    return all(
        math.isclose(
            current,
            expected,
            rel_tol=0.0,
            abs_tol=1e-5
        )
        for current, expected in zip(
            current_orient,
            expected_orient
        )
    )


def _find_existing_mapping(
    driver_node,
    driven_node,
    driver_type,
    driver_axis,
    twist_axis,
    driven_attr
):
    sdk_nodes = sdk.get_sdk_nodes(
        driven_node,
        driven_attr_t=driven_attr == "t",
        driven_attr_r=driven_attr == "r",
        driven_attr_s=driven_attr == "s"
    ) or []

    for sdk_node in sdk_nodes:
        if not cmds.attributeQuery(
            "driverType",
            node=sdk_node,
            exists=True
        ):
            continue

        if cmds.getAttr(
            f"{sdk_node}.driverType"
        ) != driver_type.value:
            continue

        if _is_same_driver(
            sdk_node,
            driver_node,
            driver_type,
            driver_axis,
            twist_axis
        ):
            return sdk_node

    return None


def validate_driver_node(driver_node):
    driver_name = (
        driver_node.name()
        if hasattr(driver_node, "name")
        else str(driver_node)
    )

    if not cmds.objExists(driver_name):
        raise ValueError(
            f'Driver node "{driver_name}" does not exist.'
        )

    if cmds.attributeQuery(
        "postprocess",
        node=driver_name,
        exists=True
    ):
        raise ValueError(
            "Postprocess joints cannot be used as SDK drivers."
        )
