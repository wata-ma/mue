from dataclasses import dataclass
from typing import Optional

import maya.cmds as cmds

from . import settings as sdk_settings


@dataclass(frozen=True)
class DriverInfo:
    """SDKノードのドライバー接続情報。"""

    driver_type: str
    source_plug: str
    input_plug: str

    bend_output: str = ""
    axis_orient: tuple = ()
    bend_mode: Optional[int] = None

    matrix_node: Optional[str] = None


def get_source_plug(destination):
    """入力元のPlugを取得する。"""

    sources = cmds.listConnections(
        destination,
        source=True,
        destination=False,
        plugs=True,
        skipConversionNodes=True
    ) or []

    if len(sources) != 1:
        raise ValueError(
            f"Expected one source connection: {destination}"
        )

    return sources[0]


def split_plug(plug):
    return plug.rsplit(".", 1)


def _get_position_driver_info(input_plug):
    """Position Driverの接続経路を解析する。"""

    source_node, source_attr = split_plug(input_plug)

    # 直接接続された旧形式
    if cmds.nodeType(source_node) != "decomposeMatrix":
        return DriverInfo(
            driver_type=sdk_settings.DriverType.POSITION.value,
            source_plug=input_plug,
            input_plug=input_plug
        )

    # 行列経由のPosition Driver
    axis_map = {
        "outputTranslateX": "x",
        "outputTranslateY": "y",
        "outputTranslateZ": "z",
        "otx": "x",
        "oty": "y",
        "otz": "z",
    }

    if source_attr not in axis_map:
        raise ValueError(
            f"Unexpected position driver output: {input_plug}"
        )

    matrix_plug = get_source_plug(
        f"{source_node}.inputMatrix"
    )

    matrix_node, _ = split_plug(matrix_plug)

    if cmds.nodeType(matrix_node) != "multMatrix":
        raise ValueError(
            f"Unexpected position driver matrix: {matrix_node}"
        )

    driver_plug = get_source_plug(
        f"{matrix_node}.matrixIn[0]"
    )

    driver_node, _ = split_plug(driver_plug)

    axis = axis_map[source_attr]

    return DriverInfo(
        driver_type=sdk_settings.DriverType.POSITION.value,
        source_plug=f"{driver_node}.t{axis}",
        input_plug=input_plug,
        matrix_node=matrix_node
    )


def _get_bend_driver_info(
    input_plug,
    driver_type
):
    """Bend Driverの接続と設定を取得する。"""

    bend_node, bend_output = split_plug(input_plug)

    source_plug = get_source_plug(
        f"{bend_node}.r"
    )

    axis_orient = tuple(
        float(value)
        for value in cmds.getAttr(
            f"{bend_node}.axisOrient"
        )[0]
    )

    bend_mode = cmds.getAttr(
        f"{bend_node}.bendMode"
    )

    return DriverInfo(
        driver_type=driver_type,
        source_plug=source_plug,
        input_plug=input_plug,
        bend_output=bend_output,
        axis_orient=axis_orient,
        bend_mode=bend_mode
    )


def get(sdk_node) -> DriverInfo:
    """SDKノードからドライバー接続情報を取得する。"""

    driver_type = cmds.getAttr(
        f"{sdk_node}.driverType"
    )

    input_plug = get_source_plug(
        f"{sdk_node}.inputT"
    )

    source_node, _ = split_plug(input_plug)

    if driver_type == sdk_settings.DriverType.POSITION.value:
        return _get_position_driver_info(
            input_plug
        )

    if cmds.nodeType(source_node) == "mue_bendDriver":
        if driver_type not in (
            sdk_settings.DriverType.ONE_AXIS_ROT.value,
            sdk_settings.DriverType.THREE_AXIS_ROT.value
        ):
            raise ValueError(
                f"Unexpected driver type: {driver_type}"
            )

        return _get_bend_driver_info(
            input_plug,
            driver_type
        )

    # Custom Attributeなどの直接接続
    return DriverInfo(
        driver_type=driver_type,
        source_plug=input_plug,
        input_plug=input_plug
    )
