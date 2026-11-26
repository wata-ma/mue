import math

from dataclasses import dataclass, fields, replace
from typing import Optional

import maya.cmds as cmds
import maya.api.OpenMaya as om

from ...dependencies import cymel as cm

from . import main as sdk
from . import settings as sdk_settings
from .. import naming
from ... import control
from ...rigutils import transform
from ...constants import XYZ


@dataclass(frozen=True)
class SDKMatchKey:
    """SDKノードの左右対応を特定するための設定。"""

    driver_type: str
    driven_attr: str
    source_plug: str
    bend_output: str
    axis_orient: tuple
    bend_mode: Optional[int]


# =============================================================================
# Control Offset Mirror
# =============================================================================


def mirror_sdk_control_offset(
    source_ctrl: control.Control,
    behavior=True,
    primary_axis: XYZ = XYZ.X,
):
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

    source_offset = control.Control(source_name).offset
    target_offset = control.Control(target_name).offset

    mirrored_mat = transform.mirror_matrix(
        source_offset.worldMatrix.get(),
        behavior=behavior,
        primary_axis=primary_axis,
    )

    target_offset.setT(mirrored_mat.asT(), ws=True)
    target_offset.setQ(mirrored_mat.asQ(), ws=True)


# =============================================================================
# SDK Matching
# =============================================================================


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

    driver_type = cmds.getAttr(
        f"{sdk_node}.driverType"
    )

    driven_attr = cmds.getAttr(
        f"{sdk_node}.drivenAttr"
    )

    source_plug = _get_source_plug(
        f"{sdk_node}.inputT"
    )

    source_node, source_attr = _split_plug(
        source_plug
    )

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

        if axis not in ("x", "y", "z"):
            raise ValueError(
                f"Invalid position driver axis: {source_attr}"
            )

        source_plug = f"{driver_node}.t{axis}"

    # One Axis / Three Axis Rotation Driver
    elif cmds.nodeType(source_node) == "mue_bendDriver":
        bend_output = source_attr

        bend_mode = cmds.getAttr(
            f"{source_node}.bendMode"
        )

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
        source_plug=_swap_plug_side(
            match_key.source_plug
        ),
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

    candidates.sort(
        key=lambda item: item[0]
    )

    if not candidates:
        lines.append(
            "No target SDK candidates found."
        )

    for _, target_sdk, differences in candidates:
        lines.append(
            f"\nTarget SDK: {target_sdk}"
        )
        lines.extend(differences)

    return "\n".join(lines)


def _match_sdk_nodes(
    source_driven,
    target_driven,
):
    """左右のSDKノードを接続情報に基づいて対応付ける。"""

    pairs = []

    for channel in ("t", "r", "s"):

        source_nodes = _get_sdk(
            source_driven,
            channel,
        )

        target_nodes = _get_sdk(
            target_driven,
            channel,
        )

        target_map = {}

        for target_sdk in target_nodes:
            match_key = _get_sdk_match_key(
                target_sdk
            )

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

            source_match_key = _get_sdk_match_key(
                source_sdk
            )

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

            driver_axis = _get_driver_axis(
                source_match_key
            )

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
                + "\n".join(
                    f"  {node}" for node in unmatched
                )
            )

    return pairs


# =============================================================================
# Mirror Signs
# =============================================================================


def _get_value_signs(
    channel,
    axis_signs,
):
    """Driven Attributeに応じたミラー符号を取得する。"""

    if channel == "t":
        return axis_signs

    if channel == "r":
        return tuple(
            -sign for sign in axis_signs
        )

    if channel == "s":
        return (1, 1, 1)

    raise ValueError(
        f"Unsupported channel: {channel}"
    )


def _get_driven_axis_signs(
    driven,
    behavior,
    primary_axis,
):
    """SDK出力が適用される座標系のミラー符号を取得する。"""

    # SDKによる回転結果の影響を受けないように、
    # dstではなくoffsetのWorld Matrixを使用する。
    reference_matrix = cmds.getAttr(
        f"{driven}.parentMatrix[0]"
    )

    return transform.get_mirror_axis_signs(
        reference_matrix,
        behavior=behavior,
        primary_axis=primary_axis,
    )


def _get_auto_deform_driver_reference_matrix(driver_node):
    """Auto Deform Driverの回転値が属する基準座標系を取得する。"""

    suffix = "_autoDeformDriver"
    name = str(driver_node).rsplit("|", 1)[-1]

    if not name.endswith(suffix):
        return None

    root_name = name[:-len(suffix)]

    matches = cmds.ls(
        root_name,
        type="joint",
        long=True,
    ) or []

    if len(matches) != 1:
        raise ValueError(
            f"Invalid Auto Deform root: {root_name}"
        )

    root = cm.O(matches[0])

    joint_orient_matrix = cm.E(
        root.jointOrient.get()
    ).asM()

    parent_matrix = cm.Matrix(
        root.parentMatrix.get()
    )

    return joint_orient_matrix * parent_matrix


def _get_driver_reference_matrix(source_sdk):
    """ドライバーの評価基準となるWorld Matrixを取得する。"""

    match_key = _get_sdk_match_key(source_sdk)

    driver_node, _ = _split_plug(
        match_key.source_plug
    )

    # Auto Deform Rotation Driver
    reference_matrix = (
        _get_auto_deform_driver_reference_matrix(
            driver_node
        )
    )

    if reference_matrix is not None:
        return reference_matrix

    # Position Driver
    if match_key.driver_type == sdk_settings.DriverType.POSITION.value:

        source_plug = _get_source_plug(
            f"{source_sdk}.inputT"
        )

        source_node, _ = _split_plug(source_plug)

        parent_matrix = cm.Matrix(
            cmds.getAttr(
                f"{driver_node}.parentMatrix[0]"
            )
        )

        if cmds.nodeType(source_node) == "decomposeMatrix":

            matrix_plug = _get_source_plug(
                f"{source_node}.inputMatrix"
            )

            mm_node, _ = _split_plug(matrix_plug)

            inverse_matrix = cm.Matrix(
                cmds.getAttr(
                    f"{mm_node}.matrixIn[1]"
                )
            )

            return inverse_matrix.inverse() * parent_matrix

        return parent_matrix

    # Rotation Driver
    return cm.Matrix(
        cmds.getAttr(
            f"{driver_node}.worldMatrix[0]"
        )
    )


def _get_driver_axis_signs(
    source_sdk,
    target_sdk,
    behavior,
    primary_axis,
    tolerance=1e-4,
):
    """実際の左右のDriver座標系からミラー符号を取得する。"""

    source_matrix = _get_driver_reference_matrix(
        source_sdk
    )

    target_matrix = _get_driver_reference_matrix(
        target_sdk
    )

    # Behavior Mirrorを比較基準にする。
    mirrored_rotation = transform.mirror_matrix(
        source_matrix,
        behavior=True,
    ).asRM()

    target_rotation = target_matrix.asRM()

    signs = []
    alignments = []

    for axis in XYZ:
        index = axis.value

        dot = sum(
            mirrored_rotation.getElem(index, col)
            * target_rotation.getElem(index, col)
            for col in range(3)
        )

        alignments.append(dot)

        # 軸が平行または反平行でなければ、
        # 単純な符号反転ではミラーできない。
        if abs(abs(dot) - 1.0) > tolerance:
            raise ValueError(
                f"Driver mirror orientation mismatch:\n"
                f"Source: {source_sdk}\n"
                f"Target: {target_sdk}\n"
                f"Axis: {axis.name}\n"
                f"Alignment: {dot:.8f}"
            )

        # Behavior Mirrorでは鏡映後に
        # 全ローカル軸を反転しているため、符号を逆にする。
        signs.append(-1 if dot > 0 else 1)

    signs = tuple(signs)

    if signs[0] * signs[1] * signs[2] != -1:
        raise ValueError(
            f"Invalid driver mirror signs: {signs}"
        )

    return signs


def _get_bend_sign(
    bend_driver,
    bend_output,
    rotation_signs,
    tolerance=1e-6,
):
    """axisOrientを考慮したBend出力のミラー符号を取得する。"""

    bend_axes = {
        "outBendH": om.MVector(0, 1, 0),
        "outBendV": om.MVector(0, 0, 1),
    }

    if bend_output not in bend_axes:
        raise ValueError(
            f"Unsupported bend output: {bend_output}"
        )

    axis_orient = cmds.getAttr(
        f"{bend_driver}.axisOrient"
    )[0]

    if cmds.currentUnit(
        query=True,
        angle=True,
    ) != "rad":
        axis_orient = tuple(
            math.radians(value)
            for value in axis_orient
        )

    orient_matrix = om.MEulerRotation(
        *axis_orient
    ).asMatrix()

    axis = (
        bend_axes[bend_output]
        * orient_matrix
    )

    signs = {
        rotation_signs[i]
        for i in range(3)
        if abs(axis[i]) > tolerance
    }

    if len(signs) != 1:
        raise ValueError(
            "Bend axis cannot be mirrored by a single sign: "
            f"{bend_driver}.{bend_output}"
        )

    return signs.pop()


def _get_key_t_sign(
    source_sdk,
    target_sdk,
    behavior,
    primary_axis,
):
    """ドライバーのミラー方式からKey Tの符号を取得する。"""

    match_key = _get_sdk_match_key(
        source_sdk
    )

    driver_type = match_key.driver_type

    # Custom Attribute
    if driver_type == sdk_settings.DriverType.ADD_ATTR_DOUBLE.value:
        return 1

    axis_signs = _get_driver_axis_signs(
        source_sdk,
        target_sdk,
        behavior,
        primary_axis,
    )

    # Position Driver
    if driver_type == sdk_settings.DriverType.POSITION.value:

        axis = _get_driver_axis(
            match_key
        )

        return axis_signs[
            "xyz".index(axis)
        ]

    # Rotation Driver
    rotation_signs = tuple(
        -sign for sign in axis_signs
    )

    if driver_type in (
        sdk_settings.DriverType.ONE_AXIS_ROT.value,
        sdk_settings.DriverType.THREE_AXIS_ROT.value,
    ):
        source_plug = _get_source_plug(
            f"{source_sdk}.inputT"
        )

        source_node, source_attr = _split_plug(
            source_plug
        )

        if cmds.nodeType(source_node) == "mue_bendDriver":
            return _get_bend_sign(
                source_node,
                source_attr,
                rotation_signs,
            )

        _, driver_attr = _split_plug(
            match_key.source_plug
        )

        axis = driver_attr[-1].lower()

        if axis in ("x", "y", "z"):
            return rotation_signs[
                "xyz".index(axis)
            ]

    raise ValueError(
        f"Unsupported driver settings: {match_key}"
    )


# =============================================================================
# Auto Deform Translation Mirror
# =============================================================================


def _get_auto_deform_root(driven):
    """Auto DeformのSDK destinationに対応するRootを取得する。"""

    name = str(driven).rsplit("|", 1)[-1]

    suffix = "_sdk_ctrl_dst"

    if not name.endswith(suffix):
        return None

    root = name[:-len(suffix)]

    matches = cmds.ls(
        root,
        long=True,
    ) or []

    if not matches:
        return None

    if len(matches) != 1:
        raise ValueError(
            f"Ambiguous Auto Deform root: {root}"
        )

    root = matches[0]

    if not cmds.attributeQuery(
        "autoDeformEnabled",
        node=root,
        exists=True,
    ):
        return None

    return root


def _get_input_node(
    destination,
    node_type,
):
    nodes = cmds.listConnections(
        destination,
        source=True,
        destination=False,
        skipConversionNodes=True,
        type=node_type,
    ) or []

    nodes = list(
        dict.fromkeys(nodes)
    )

    if len(nodes) != 1:
        raise ValueError(
            f"Expected one {node_type} source: "
            f"{destination}; found {nodes}"
        )

    return nodes[0]


def _get_auto_deform_world_matrix(root):
    """SDKの移動補正に実際に使用する行列を取得する。"""

    # root.translateX
    # <- math_AddVector
    # <- mue_choiceTransform
    # <- vectorProduct

    add = _get_input_node(
        root + ".translateX",
        "math_AddVector",
    )

    choice = _get_input_node(
        add + ".input2",
        "mue_choiceTransform",
    )

    vector_product = _get_input_node(
        choice + ".translate[1]",
        "vectorProduct",
    )

    rotation = om.MMatrix(
        cmds.getAttr(
            vector_product + ".matrix"
        )
    )

    parent = om.MMatrix(
        cmds.getAttr(
            root + ".parentMatrix[0]"
        )
    )

    return rotation * parent


def _get_auto_deform_mirror_matrix(
    source_driven,
    target_driven,
):
    source_root = _get_auto_deform_root(
        source_driven
    )

    target_root = _get_auto_deform_root(
        target_driven
    )

    if source_root is None and target_root is None:
        return None

    if source_root is None or target_root is None:
        raise ValueError(
            "Auto Deform must exist on both sides."
        )

    source_matrix = _get_auto_deform_world_matrix(
        source_root
    )

    target_matrix = _get_auto_deform_world_matrix(
        target_root
    )

    if target_matrix.isSingular():
        raise ValueError(
            f"Singular Auto Deform matrix: {target_root}"
        )

    reflection = om.MMatrix((
        -1, 0, 0, 0,
         0, 1, 0, 0,
         0, 0, 1, 0,
         0, 0, 0, 1,
    ))

    return (
        source_matrix
        * reflection
        * target_matrix.inverse()
    )


# =============================================================================
# SDK Keys Mirror
# =============================================================================


def _get_mirrored_keys(
    source_sdk,
    channel,
    key_sign,
    value_signs,
    translate_matrix=None,
):
    """SDKキーを取得し、ミラー後の値を計算する。"""

    value_attr = (
        "keyRotate" if channel == "r"
        else "keyVector"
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

        # Auto DeformのTranslateは実際の座標系を使用する。
        if (
            channel == "t"
            and translate_matrix is not None
        ):
            vector = (
                om.MVector(*values)
                * translate_matrix
            )

            values = (
                vector.x,
                vector.y,
                vector.z,
            )

        else:
            values = tuple(
                value * sign
                for value, sign in zip(
                    values,
                    value_signs,
                )
            )

        keys.append((
            key_t,
            values,
        ))

    keys.sort(
        key=lambda item: item[0]
    )

    return keys


def _set_mirrored_keys(
    target_sdk,
    keys,
):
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


def mirror_driven_sdk(
    source_driven,
    behavior=True,
    primary_axis: XYZ = XYZ.X,
    driver_primary_axis: Optional[XYZ] = None,
):
    """
    SDKキーを反対側のSDKノードにミラーする。

    Args:
        source_driven:
            ミラー元のDriven Node。

        behavior:
            True: Behavior Mirror
            False: Primary Axis Mirror

        primary_axis:
            Driven側のPrimary Axis。

        driver_primary_axis:
            Driver側のPrimary Axis。
            Noneの場合はprimary_axisを使用する。
    """

    source_driven = str(source_driven)

    target_driven = naming.swap_side(
        source_driven
    )

    if target_driven == source_driven:
        raise ValueError(
            f"No side token: {source_driven}."
        )

    if not cmds.objExists(target_driven):
        raise ValueError(
            f"Target node does not exist: {target_driven}"
        )

    if driver_primary_axis is None:
        driver_primary_axis = primary_axis

    # SDK Matching
    pairs = _match_sdk_nodes(
        source_driven,
        target_driven,
    )

    # Driven側のミラー符号
    driven_axis_signs = _get_driven_axis_signs(
        source_driven,
        behavior,
        primary_axis,
    )

    # Auto DeformのTranslateのみ実際の座標系でミラーする。
    translate_matrix = None

    if any(
        channel == "t"
        for _, _, channel, _ in pairs
    ):
        translate_matrix = _get_auto_deform_mirror_matrix(
            source_driven,
            target_driven,
        )

    # すべてのキーを先に計算する。
    jobs = []

    for source_sdk, target_sdk, channel, _ in pairs:

        key_sign = _get_key_t_sign(
            source_sdk,
            target_sdk,
            behavior,
            driver_primary_axis,
        )

        value_signs = _get_value_signs(
            channel,
            driven_axis_signs,
        )

        keys = _get_mirrored_keys(
            source_sdk,
            channel,
            key_sign,
            value_signs,
            translate_matrix=(
                translate_matrix
                if channel == "t"
                else None
            ),
        )

        jobs.append((
            target_sdk,
            keys,
        ))

    # 検証と計算が終わってから書き込む。
    for target_sdk, keys in jobs:

        _set_mirrored_keys(
            target_sdk,
            keys,
        )

# =============================================================================
# Batch Mirror
# =============================================================================


def _get_sdk_controls(
    root,
    left_to_right=True,
):
    """指定階層以下のミラー元SDK Controlを取得する。"""

    roots = cmds.ls(str(root), long=True) or []

    if len(roots) != 1:
        raise ValueError(f"Invalid root node: {root}")

    nodes = cmds.listRelatives(
        roots[0],
        allDescendents=True,
        type="transform",
        fullPath=True,
    ) or []

    is_source_side = (
        naming.is_left
        if left_to_right
        else naming.is_right
    )

    controls = []

    for node in nodes:
        name = node.rsplit("|", 1)[-1]

        if not name.endswith("_sdk_ctrl"):
            continue

        if not cmds.attributeQuery(
            "mueControlTag",
            node=node,
            exists=True,
        ):
            continue

        if not is_source_side(name):
            continue

        if len(cmds.ls(name, long=True) or []) != 1:
            raise ValueError(f"Ambiguous SDK Control: {name}")

        controls.append(control.Control(name))

    return controls


def _mirror_sdk_controls(
    root,
    mirror_func,
    behavior,
    primary_axis,
    left_to_right,
):
    """SDK Controlの一括ミラー処理を実行する。"""

    controls = _get_sdk_controls(
        root,
        left_to_right=left_to_right,
    )

    mirrored = []

    cmds.undoInfo(
        openChunk=True,
        chunkName="Mirror SDK Controls",
    )

    try:
        for ctrl in controls:
            mirror_func(
                ctrl,
                behavior=behavior,
                primary_axis=primary_axis,
            )

            mirrored.append(ctrl.name())

    finally:
        cmds.undoInfo(closeChunk=True)

    return mirrored


def mirror_sdk_offsets(
    root,
    behavior=True,
    primary_axis: XYZ = XYZ.X,
    left_to_right=True,
):
    """指定階層以下のSDK Control Offsetを一括ミラーする。"""

    return _mirror_sdk_controls(
        root,
        mirror_sdk_control_offset,
        behavior,
        primary_axis,
        left_to_right,
    )


def mirror_sdk_keys(
    root,
    behavior=True,
    primary_axis: XYZ = XYZ.X,
    left_to_right=True,
):
    """指定階層以下のSDKキーを一括ミラーする。"""

    return _mirror_sdk_controls(
        root,
        lambda ctrl, **kwargs: mirror_driven_sdk(
            ctrl.dst,
            **kwargs,
        ),
        behavior,
        primary_axis,
        left_to_right,
    )
