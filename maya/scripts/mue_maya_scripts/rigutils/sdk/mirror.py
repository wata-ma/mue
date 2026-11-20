from dataclasses import dataclass, fields, replace
from typing import Optional

import maya.cmds as cmds

from ...dependencies import cymel as cm

from . import main as sdk
from . import settings as sdk_settings
from .. import naming
from ... import control


@dataclass(frozen=True)
class SDKMatchKey:
    """SDKノードの左右対応を特定するための設定。"""

    driver_type: str
    driven_attr: str
    source_plug: str
    bend_output: str
    axis_orient: tuple
    bend_mode: Optional[int]

def mirror_sdk_control_offset(source_ctrl: control.Control):
    """SDK ControlのOffsetの位置・回転を反対側にミラーする。"""
    source_name = str(source_ctrl)
    target_name = naming.swap_side(source_name)
    if target_name == source_name:
        raise ValueError(
            f"No side token: {source_name}."
        )
    if not cmds.objExists(target_name):
        raise ValueError(
            f"Target SDK Control does not exist: {target_name}"
        )
    source_ctrl = control.Control(source_name)
    target_ctrl = control.Control(target_name)
    source_offset = source_ctrl.offset
    target_offset = target_ctrl.offset
    mirrored_mat = source_offset.worldMatrix.get().mirror()
    target_offset.setT(mirrored_mat.asT(), ws=True)
    target_offset.setQ(mirrored_mat.asQ(), ws=True)


def _get_driver_axis(match_key: SDKMatchKey):
    """SDKのDriver Axisを取得する。"""
    driver_type = match_key.driver_type
    source_plug = match_key.source_plug
    bend_output = match_key.bend_output
    if driver_type == sdk_settings.DriverType.POSITION.value:
        attr = source_plug.rsplit(".", 1)[1]
        axis_map = {
            "tx": "x",
            "ty": "y",
            "tz": "z",
            "translateX": "x",
            "translateY": "y",
            "translateZ": "z",
        }
        if attr not in axis_map:
            raise ValueError(
                f"Invalid position driver axis: {source_plug}"
            )
        return axis_map[attr]
    if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT.value:
        axis_map = {
            "outBendH": "y",
            "outBendV": "z",
        }
    elif driver_type == sdk_settings.DriverType.THREE_AXIS_ROT.value:
        axis_map = {
            "outBendH": "h",
            "outBendV": "v",
        }
    elif driver_type == sdk_settings.DriverType.ADD_ATTR_DOUBLE.value:
        return None
    else:
        raise ValueError(
            f"Unsupported driver type: {driver_type}"
        )
    if bend_output not in axis_map:
        raise ValueError(
            f"Invalid bend driver axis: {bend_output}"
        )
    return axis_map[bend_output]


def _get_sdk(driven, channel):
    return sdk.get_sdk_nodes(
        cm.O(driven),
        driven_attr_t=channel == "t",
        driven_attr_r=channel == "r",
        driven_attr_s=channel == "s",
    ) or []


def _get_source_plug(destination):
    sources = cmds.listConnections(
        destination,
        source=True,
        destination=False,
        plugs=True,
    ) or []
    if len(sources) != 1:
        raise ValueError(
            f"Expected one source connection: {destination}"
        )
    return sources[0]


def _split_plug(plug):
    return plug.rsplit(".", 1)


def _swap_plug_side(plug):
    node, attr = _split_plug(plug)
    return f"{naming.swap_side(node)}.{attr}"


def _get_sdk_match_key(sdk_node):
    """SDKの対応付けに必要な設定を取得する。"""
    driver_type = cmds.getAttr(f"{sdk_node}.driverType")
    driven_attr = cmds.getAttr(f"{sdk_node}.drivenAttr")
    source_plug = _get_source_plug(f"{sdk_node}.inputT")
    source_node, source_attr = _split_plug(source_plug)
    bend_output = ""
    axis_orient = ()
    bend_mode = None
    # Position Driver
    if (
        driver_type == sdk_settings.DriverType.POSITION.value
        and cmds.nodeType(source_node) == "decomposeMatrix"
    ):
        if not source_attr.startswith("outputTranslate"):
            raise ValueError(
                f"Unexpected position driver output: {source_plug}"
            )
        # decomposeMatrix -> multMatrix -> Driver
        mm_plug = _get_source_plug(
            f"{source_node}.inputMatrix"
        )
        mm_node, _ = _split_plug(mm_plug)
        if cmds.nodeType(mm_node) != "multMatrix":
            raise ValueError(
                f"Unexpected position driver matrix: {mm_node}"
            )
        matrix_plug = _get_source_plug(
            f"{mm_node}.matrixIn[0]"
        )
        driver_node, _ = _split_plug(matrix_plug)
        axis = source_attr[-1].lower()
        if axis not in "xyz":
            raise ValueError(
                f"Invalid position driver axis: {source_attr}"
            )
        source_plug = f"{driver_node}.t{axis}"
    # One Axis / Three Axis Rotation Driver
    elif cmds.nodeType(source_node) == "mue_bendDriver":
        bend_output = source_attr
        bend_mode = cmds.getAttr(f"{source_node}.bendMode")

        if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT.value:
            if bend_output == "outBendH":
                driver_attr = "ry"
            elif bend_output == "outBendV":
                driver_attr = "rz"
            else:
                raise ValueError(
                    f"Unexpected bend output: {source_plug}"
                )

            source_plug = _get_source_plug(
                f"{source_node}.{driver_attr}"
            )

        elif driver_type == sdk_settings.DriverType.THREE_AXIS_ROT.value:
            source_plug = _get_source_plug(
                f"{source_node}.r"
            )

            axis_orient = tuple(
                round(float(value), 6)
                for value in cmds.getAttr(
                    f"{source_node}.axisOrient"
                )[0]
            )

        else:
            raise ValueError(
                f"Unexpected driver type: {driver_type}"
            )
    return SDKMatchKey(
        driver_type=driver_type,
        driven_attr=driven_attr,
        source_plug=source_plug,
        bend_output=bend_output,
        axis_orient=axis_orient,
        bend_mode=bend_mode,
    )


def _get_mirrored_match_key(match_key):
    return replace(
        match_key,
        source_plug=_swap_plug_side(match_key.source_plug),
    )


def _format_sdk_match_error(
    source_sdk,
    source_match_key,
    expected_match_key,
    target_map,
):
    """SDKの対応付けに失敗した原因を表示する。"""
    lines = [
        "=== SDK Match Failed ===",
        f"Source SDK: {source_sdk}",
        f"Source settings: {source_match_key}",
        f"Expected target: {expected_match_key}",
    ]
    candidates = []
    for target_match_key, target_sdk in target_map.items():
        differences = []
        for field in fields(SDKMatchKey):
            name = field.name
            expected = getattr(expected_match_key, name)
            actual = getattr(target_match_key, name)
            if expected != actual:
                differences.append(
                    f"  {name}: "
                    f"expected={expected!r}, actual={actual!r}"
                )
        candidates.append((
            len(differences),
            str(target_sdk),
            differences,
        ))
    # 一致している項目が多いSDKから表示する。
    candidates.sort(key=lambda item: item[0])
    if not candidates:
        lines.append("No target SDK candidates found.")
    for _, target_sdk, differences in candidates:
        lines.append(f"\nTarget SDK: {target_sdk}")
        lines.extend(differences)
    return "\n".join(lines)


def _match_sdk_nodes(source_driven, target_driven):
    """左右のSDKノードを接続情報に基づいて対応付ける。"""
    pairs = []
    for channel in ("t", "r", "s"):
        source_nodes = _get_sdk(source_driven, channel)
        target_nodes = _get_sdk(target_driven, channel)
        target_map = {}
        for target_sdk in target_nodes:
            match_key = _get_sdk_match_key(target_sdk)
            if match_key.driven_attr != channel:
                raise ValueError(
                    f"Invalid driven attribute: {target_sdk}"
                )
            if match_key in target_map:
                raise ValueError(
                    f"Duplicate SDK settings: {target_sdk}"
                )
            target_map[match_key] = target_sdk
        matched = set()
        for source_sdk in source_nodes:
            source_match_key = _get_sdk_match_key(source_sdk)
            if source_match_key.driven_attr != channel:
                raise ValueError(
                    f"Invalid driven attribute: {source_sdk}"
                )
            target_match_key = _get_mirrored_match_key(
                source_match_key
            )
            if target_match_key not in target_map:
                raise ValueError(
                    _format_sdk_match_error(
                        source_sdk,
                        source_match_key,
                        target_match_key,
                        target_map,
                    )
                )
            if target_match_key in matched:
                raise ValueError(
                    f"Duplicate source SDK settings: {source_sdk}"
                )
            matched.add(target_match_key)
            driver_axis = _get_driver_axis(source_match_key)
            pairs.append((
                source_sdk,
                target_map[target_match_key],
                channel,
                driver_axis,
            ))
        unmatched = [
            target_sdk
            for match_key, target_sdk in target_map.items()
            if match_key not in matched
        ]
        if unmatched:
            raise ValueError(
                "Unmatched target SDKs:\n"
                + "\n".join(f"  {node}" for node in unmatched)
            )
    return pairs


def _get_key_t_sign(driver_type, behavior, driver_axis):
    """Driver Type、Driver Axis、ミラー方式からKey Tの符号を取得する。"""
    if behavior:
        if driver_type in (
            sdk_settings.DriverType.ONE_AXIS_ROT.value,
            sdk_settings.DriverType.THREE_AXIS_ROT.value,
            sdk_settings.DriverType.ADD_ATTR_DOUBLE.value,
        ):
            return 1
        if driver_type == sdk_settings.DriverType.POSITION.value:
            return -1
    else:
        if driver_type in (
            sdk_settings.DriverType.ONE_AXIS_ROT.value,
            sdk_settings.DriverType.THREE_AXIS_ROT.value,
        ):
            return -1
        if driver_type == sdk_settings.DriverType.POSITION.value:
            if driver_axis in ("x", "y"):
                return 1
            if driver_axis == "z":
                return -1
        if driver_type == sdk_settings.DriverType.ADD_ATTR_DOUBLE.value:
            return 1
    raise ValueError(
        f"Unsupported mirror settings: "
        f"{driver_type}, {driver_axis}, behavior={behavior}"
    )


def _get_value_signs(channel, behavior):
    """Driven Attributeとミラー方式から符号を取得する。"""
    if behavior:
        if channel == "t":
            return (-1, 1, 1)
        if channel == "r":
            return (1, -1, 1)
        if channel == "s":
            return (1, 1, 1)
    if channel == "t":
        return (-1, 1, 1)
    if channel == "r":
        return (1, -1, -1)
    if channel == "s":
        return (1, 1, 1)


def _get_mirrored_keys(source_sdk, channel, behavior, driver_axis):
    """SDKキーを取得し、ミラー後の値を計算する。"""
    driver_type = cmds.getAttr(f"{source_sdk}.driverType")
    key_sign = _get_key_t_sign(driver_type, behavior, driver_axis)
    value_signs = _get_value_signs(channel, behavior)
    value_attr = (
        "keyRotate" if channel == "r" else "keyVector"
    )
    keys = []
    indices = cmds.getAttr(
        f"{source_sdk}.keys",
        multiIndices=True,
    ) or []
    for index in indices:
        base = f"{source_sdk}.keys[{index}]"
        key_t = cmds.getAttr(
            f"{base}.keyT"
        ) * key_sign
        values = cmds.getAttr(
            f"{base}.{value_attr}"
        )[0]
        values = tuple(
            value * sign
            for value, sign in zip(values, value_signs)
        )
        keys.append((key_t, values))
    keys.sort(key=lambda item: item[0])
    return keys


def _set_mirrored_keys(target_sdk, keys):
    """既存キーを削除し、ミラーしたキーを設定する。"""
    indices = cmds.getAttr(
        f"{target_sdk}.keys",
        multiIndices=True,
    ) or []
    for index in indices:
        cmds.removeMultiInstance(
            f"{target_sdk}.keys[{index}]",
            b=True,
        )
    target = cm.O(target_sdk)
    for index, (key_t, values) in enumerate(keys):
        sdk.set_key_value(
            target,
            index,
            key_t,
            values,
        )


def mirror_driven_sdk(source_driven, behavior=True):
    source_driven = str(source_driven)
    target_driven = naming.swap_side(source_driven)
    if target_driven == source_driven:
        raise ValueError(
            f"No side token: {source_driven}."
        )
    if not cmds.objExists(target_driven):
        raise ValueError(
            f"Target node does not exist: {target_driven}"
        )
    # キーを変更する前に、すべてのSDKの対応を検証する。
    pairs = _match_sdk_nodes(
        source_driven,
        target_driven,
    )
    # すべてのキーを先に計算する。
    jobs = []
    for source_sdk, target_sdk, channel, driver_axis in pairs:
        keys = _get_mirrored_keys(
            source_sdk,
            channel,
            behavior,
            driver_axis,
        )
        jobs.append((target_sdk, keys))
    # 検証と計算が終わってから書き込む。
    for target_sdk, keys in jobs:
        _set_mirrored_keys(target_sdk, keys)
