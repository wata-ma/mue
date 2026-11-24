import math

import maya.cmds as cmds

from ...dependencies import cymel as cm

from ...constants import XYZ
from ...rigutils.sdk import main as sdk
from ...rigutils.sdk import settings as sdk_settings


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
    """_Add SDK node to the existing driven node._

    Args:
        driver_node (_type_): _description_
        driven_node (_type_): _description_
        driver_type (_type_): _description_
        driver_rot_axis (XYZ): _description_
        driver_twist_axis (XYZ): _description_
        s (bool, optional): _description_. Defaults to False.
        r (bool, optional): _description_. Defaults to False.
        t (bool, optional): _description_. Defaults to False.

    Raises:
        ValueError: _description_

    Returns:
        list[cm.O]: _mue_sdkVector, mue_sdkRotate_
    """
    validate_driver_node(driver_node)

    if not any((s, r, t)):
        raise ValueError(
            "Select at least one driven attribute."
        )

    axis = driver_rot_axis.name.lower()

    if driver_type == sdk_settings.DriverType.POSITION:
        if axis not in ("x", "y", "z"):
            raise ValueError("Invalid position driver axis.")
    elif driver_type in (
        sdk_settings.DriverType.ONE_AXIS_ROT,
        sdk_settings.DriverType.THREE_AXIS_ROT
    ):
        if axis not in ("x", "y", "z"):
            raise ValueError("Invalid rotation driver axis.")
    else:
        raise ValueError(f"Unsupported driver type: {driver_type}")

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
            axis,
            driven_attr
        )

        if existing_sdk:
            raise ValueError(

                "An SDK with the same settings already exists.\n"
                f"Driver: {driver_node.name()}\n"
                f"Driver Type: {driver_type.value}\n"
                f"Driver Axis: {axis.upper()}\n"
                f"Driven Attribute: {driven_attr.upper()}\n"
                f"SDK Node: {existing_sdk}"
            )

    if driver_type == sdk_settings.DriverType.POSITION or driver_type == sdk_settings.DriverType.ADD_ATTR_DOUBLE:
        if axis not in ("x", "y", "z"):
            raise ValueError("Invalid driver axis.")

        driver_attr = driver_node.plug("t" + axis)

        return sdk.initialize_sdk(
            driver_attr,
            driven_node,
            driver_type,
            driven_attr_is_scale=s,
            driven_attr_is_rotate=r,
            driven_attr_is_translate=t
        )

    if axis not in ("x", "y", "z"):
        raise ValueError("Invalid rotation driver axis.")

    if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT:
        driver_attr = driver_node.plug("r" + axis)

        return sdk.initialize_sdk_for_one_axis_rot(
            driver_node,
            driver_rot_axis,
            driver_twist_axis,
            driven_node,
            s=s,
            r=r,
            t=t
        )

    if driver_type == sdk_settings.DriverType.THREE_AXIS_ROT:
        driver_input = sdk.initialize_bend_driver(
            driver_node,
            driver_axis=driver_rot_axis,
            twist_axis=driver_twist_axis
        )

        sdk_nodes = []

        if t:
            sdk_nodes.append(
                sdk.initialize_bend_pos_driven(
                    driver_input,
                    driven_node
                )
            )

        if r:
            sdk_nodes.append(
                sdk.initialize_bend_rot_driven(
                    driver_input,
                    driven_node
                )
            )

        if s:
            sdk_nodes.append(
                sdk.initialize_bend_scale_driven(
                    driver_input,
                    driven_node
                )
            )

        return (
            sdk_nodes
        )

    raise ValueError(f"Unsupported driver type: {driver_type}")


def _is_same_driver(
    sdk_node,
    driver_node,
    driver_type,
    axis
):
    sdk_input = f"{sdk_node}.inputT"

    # Position
    if driver_type == sdk_settings.DriverType.POSITION:
        driver_attr = driver_node.plug("t" + axis)

        return cmds.isConnected(
            driver_attr.name(),
            sdk_input
        )

    # Rotation
    out_attr = "outBendH" if axis == "y" else "outBendV"

    bend_nodes = cmds.listConnections(
        sdk_input,
        source=True,
        destination=False,
        type="mue_bendDriver"
    ) or []

    for node in bend_nodes:
        if not cmds.isConnected(
            f"{node}.{out_attr}",
            sdk_input
        ):
            continue

        # One Axis
        if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT:
            driver_attr = driver_node.plug("r" + axis)

            if cmds.isConnected(
                driver_attr.name(),
                f"{node}.r{axis}"
            ):
                return True

        # Three Axis
        elif driver_type == sdk_settings.DriverType.THREE_AXIS_ROT:
            if not cmds.isConnected(
                driver_node.r.name(),
                f"{node}.r"
            ):
                continue

            expected_orient = (
                (0, 90, 0) if axis == "y"
                else (0, 0, 90)
            )

            current_orient = cm.O(node).axisOrient.getu()

            if all(
                math.isclose(a, b, abs_tol=1e-5)
                for a, b in zip(current_orient, expected_orient)
            ):
                return True

    return False


def _find_existing_mapping(
    driver_node,
    driven_node,
    driver_type,
    axis,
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
            axis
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
            "Bend joints, twist joints, and helper nodes "
            "cannot be used as SDK drivers."
        )
