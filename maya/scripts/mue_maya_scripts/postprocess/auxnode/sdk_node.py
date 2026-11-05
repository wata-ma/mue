"""SDKノードの追加処理。SDKコントローラの生成には依存しない。"""

import maya.cmds as cmds

from ...dependencies import cymel as cm
from ...rigutils.sdk import main as sdk
from ...rigutils.sdk import settings as sdk_settings


def validate_driver_node(driver_node):
    """bend_joint はSDKのドライバーとして使用しない。"""
    name = driver_node.name() if hasattr(driver_node, "name") else str(driver_node)
    if not cmds.objExists(name):
        raise ValueError(f'Driver node "{name}" does not exist.')
    if cmds.attributeQuery("bendJoint", node=name, exists=True):
        raise ValueError(
            f'"{name}" is a bend joint and cannot be used as an SDK driver. '
            "Select its source joint instead."
        )


def add_sdk_node(driver_node, driven_node, driver_type, axis, driven_attr):
    """既存のSDKコントローラの _dst にSDKノードを追加する。

    Args:
        driver_node: 既存のドライバーノード。
        driven_node: SDKコントローラに対応する _dst ノード。
        driver_type: sdk_settings.DriverType。
        axis: "x", "y", "z" のいずれか。
        driven_attr: "t", "r", "s" のいずれか。
    """
    validate_driver_node(driver_node)
    driver_name = (
        driver_node.name() if hasattr(driver_node, "name")
        else str(driver_node)
    )
    driven_name = (
        driven_node.name() if hasattr(driven_node, "name")
        else str(driven_node)
    )
    driver_node = cm.O(driver_name)
    driven_node = cm.O(driven_name)
    axis = axis.lower()

    if driven_attr not in ("t", "r", "s"):
        raise ValueError("Driven attribute must be t, r, or s.")
    if driver_type not in (
        sdk_settings.DriverType.POSITION,
        sdk_settings.DriverType.ONE_AXIS_ROT,
        sdk_settings.DriverType.THREE_AXIS_ROT,
    ):
        raise ValueError(f"Unsupported driver type: {driver_type}")
    if axis not in ("x", "y", "z"):
        raise ValueError("Driver axis must be x, y, or z.")
    if driver_type != sdk_settings.DriverType.POSITION and axis == "x":
        raise ValueError("Rotation drivers support only Y and Z axes.")

    driven_t = driven_attr == "t"
    driven_r = driven_attr == "r"
    driven_s = driven_attr == "s"

    if driver_type == sdk_settings.DriverType.POSITION:
        return sdk.initialize_sdk(
            driver_node.plug("t" + axis),
            driven_node,
            driver_type,
            driven_s,
            driven_r,
            driven_t,
        )

    if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT:
        return sdk.initialize_sdk_for_one_axis_rot(
            driver_node.plug("r" + axis),
            driven_node,
            driven_s,
            driven_r,
            driven_t,
        )

    bend_plug = sdk.initialize_bend_driver(
        driver_node,
        ry=axis == "y",
        rz=axis == "z",
    )
    if driven_s:
        return sdk.initialize_bend_scale_driven(bend_plug, driven_node)
    if driven_r:
        return sdk.initialize_bend_rot_driven(bend_plug, driven_node)
    return sdk.initialize_bend_pos_driven(bend_plug, driven_node)
