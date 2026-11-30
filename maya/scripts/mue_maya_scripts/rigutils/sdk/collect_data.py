import maya.cmds as cmds
from maya.api import OpenMaya as om

from .settings import DriverType


_CHANNELS = {
    "t": (
        "mue_sdkVector",
        "mue_blendWeightedVector",
        "inputVector",
        "keyTranslation",
    ),
    "r": (
        "mue_sdkRotate",
        "mue_blendWeightedRotate",
        "inputRotate",
        "keyRotation",
    ),
    "s": (
        "mue_sdkVector",
        "mue_blendWeightedScale",
        "inputScale",
        "keyScale",
    ),
}

_POSITION_AXES = {
    "outputTranslateX": [1, 0, 0],
    "outputTranslateY": [0, -1, 0],
    "outputTranslateZ": [0, 0, 1],
}


def main(root_inf):
    joints = cmds.ls(
        root_inf,
        dag=True,
        type="joint",
        long=True,
    ) or []

    bone_names = {
        joint: joint.rsplit("|", 1)[-1]
        for joint in joints
    }

    if len(set(bone_names.values())) != len(joints):
        raise ValueError(
            "Duplicate bone names are not supported."
        )

    result = []

    for joint in joints:
        aux_name = bone_names[joint]
        ctrl_name = aux_name + "_sdk_ctrl"

        if not cmds.objExists(ctrl_name):
            continue

        dst = _get_sdk_dst(joint, ctrl_name)
        sdk_data = []

        for attr in ("t", "r", "s"):
            for sdk_node, weight in _collect_sdk_nodes(dst, attr):

                if len(_array_indices(f"{sdk_node}.keys")) < 2:
                    continue

                sdk_data.append(
                    _create_sdk_data(
                        sdk_node,
                        attr,
                        weight,
                        bone_names,
                    )
                )

        if sdk_data:
            _validate_control(ctrl_name)

            result.append({
                "auxJoint": aux_name,
                "sdkNodes": sdk_data,
            })

    return _sort_aux_joints(result)


# --------------------------------------------------
# Connections
# --------------------------------------------------

def _source(plug, required=True):
    sources = cmds.listConnections(
        plug,
        source=True,
        destination=False,
        plugs=True,
        skipConversionNodes=True,
    ) or []

    sources = list(dict.fromkeys(sources))

    if not sources and not required:
        return None

    if len(sources) != 1:
        raise ValueError(
            f"Unexpected source connections: {plug}"
        )

    return sources[0]


def _node(plug):
    return plug.split(".", 1)[0]


def _api_plug(plug):
    selection = om.MSelectionList()
    selection.add(plug)
    return selection.getPlug(0)


def _attr_name(plug):
    return om.MFnAttribute(
        _api_plug(plug).attribute()
    ).name


def _array_indices(plug):
    """Mayaの配列を物理インデックス順で取得する。"""

    cmds.getAttr(plug, multiIndices=True)
    array = _api_plug(plug)

    return [
        array.elementByPhysicalIndex(i).logicalIndex()
        for i in range(array.numElements())
    ]


def _matrix(plug):
    return om.MMatrix(cmds.getAttr(plug))


def _get_sdk_dst(aux_joint, ctrl_name):
    """aux <- decomposeMatrix <- multMatrix <- SDK Ctrl."""

    dm = _node(_source(f"{aux_joint}.tx"))

    if cmds.nodeType(dm) != "decomposeMatrix":
        raise ValueError(
            f"Invalid aux connection: {aux_joint}"
        )

    mm = _node(_source(f"{dm}.inputMatrix"))

    if cmds.nodeType(mm) != "multMatrix":
        raise ValueError(
            f"Invalid aux matrix: {aux_joint}"
        )

    ctrl = _node(_source(f"{mm}.matrixIn[0]"))
    dst = _node(_source(f"{mm}.matrixIn[1]"))

    expected_ctrl = cmds.ls(ctrl_name, long=True)
    actual_ctrl = cmds.ls(ctrl, long=True)

    if expected_ctrl != actual_ctrl:
        raise ValueError(
            f"Unexpected SDK Control: {aux_joint}"
        )

    return dst


def _validate_control(ctrl):
    """
    現在のUE実装ではSDK Controlの手動Transformを
    合成しないため、Identityであることを確認する。
    """

    if not _matrix(f"{ctrl}.matrix").isEquivalent(
        om.MMatrix(),
        1e-6,
    ):
        raise ValueError(
            f"Reset SDK Control before export: {ctrl}"
        )


# --------------------------------------------------
# SDK collection
# --------------------------------------------------

def _collect_sdk_nodes(dst, driven_attr):
    sdk_type, blend_type, input_attr, _ = (
        _CHANNELS[driven_attr]
    )

    source = _source(
        f"{dst}.{driven_attr}x",
        required=False,
    )

    if source is None:
        return []

    source_node = _node(source)
    node_type = cmds.nodeType(source_node)

    # SDKが1個の場合
    if node_type == sdk_type:
        return [(source_node, 1.0)]

    # Blend Weightedが接続されている場合
    if node_type != blend_type:
        raise ValueError(
            f"Unsupported SDK connection: {source_node}"
        )

    result = []

    for index in _array_indices(f"{source_node}.inputs"):
        input_plug = f"{source_node}.inputs[{index}]"

        sdk_node = _node(
            _source(f"{input_plug}.{input_attr}")
        )

        if cmds.nodeType(sdk_node) != sdk_type:
            raise ValueError(
                f"Unsupported blend input: {sdk_node}"
            )

        weight_plug = f"{input_plug}.weight"

        if _source(weight_plug, required=False):
            raise ValueError(
                f"Dynamic SDK weight is not supported: "
                f"{weight_plug}"
            )

        weight = cmds.getAttr(weight_plug)

        result.append((sdk_node, weight))

    return result


# --------------------------------------------------
# Driver
# --------------------------------------------------

def _get_bone_name(node, bone_names):
    paths = cmds.ls(node, long=True) or []

    if len(paths) != 1 or paths[0] not in bone_names:
        raise ValueError(
            f"Driver is not an exported bone: {node}"
        )

    return bone_names[paths[0]]


def _get_driver_data(sdk_node, bone_names):
    driver_type = cmds.getAttr(
        f"{sdk_node}.driverType"
    )

    if driver_type == DriverType.POSITION.value:
        return _get_position_driver(
            sdk_node,
            bone_names,
        )

    if driver_type in (
        DriverType.ONE_AXIS_ROT.value,
        DriverType.THREE_AXIS_ROT.value,
    ):
        return _get_bend_driver(
            sdk_node,
            driver_type,
            bone_names,
        )

    raise ValueError(
        f"Unsupported driver type: {driver_type}"
    )


def _get_position_driver(sdk_node, bone_names):
    source = _source(f"{sdk_node}.inputT")
    dm = _node(source)
    axis = _attr_name(source)

    if (
        cmds.nodeType(dm) != "decomposeMatrix"
        or axis not in _POSITION_AXES
    ):
        raise ValueError(
            f"Invalid position driver: {sdk_node}"
        )

    mm = _node(_source(f"{dm}.inputMatrix"))

    if cmds.nodeType(mm) != "multMatrix":
        raise ValueError(
            f"Invalid position driver matrix: {mm}"
        )

    driver = _node(
        _source(f"{mm}.matrixIn[0]")
    )

    # MayaではSDK作成時のInverse Matrixを使用する。
    # UEではInitial TransformのInverseを使用するため、
    # Export時の初期姿勢との一致を確認する。
    reference_inverse = _matrix(
        f"{mm}.matrixIn[1]"
    )

    current_inverse = _matrix(
        f"{driver}.inverseMatrix"
    )

    if not reference_inverse.isEquivalent(
        current_inverse,
        1e-6,
    ):
        raise ValueError(
            f"Position driver reference mismatch: {driver}"
        )

    return {
        "driverNode": _get_bone_name(
            driver, bone_names
        ),
        "driverType": DriverType.POSITION.value,
        "driverAxis": _POSITION_AXES[axis],
    }, 1.0


def _get_bend_driver(
    sdk_node,
    driver_type,
    bone_names,
):
    source = _source(f"{sdk_node}.inputT")
    bend_driver = _node(source)
    output_attr = _attr_name(source)

    if cmds.nodeType(bend_driver) != "mue_bendDriver":
        raise ValueError(
            f"Invalid bend driver: {sdk_node}"
        )

    axes = {
        "outBendH": ("h", 1.0),
        "outBendV": ("v", -1.0),
    }

    if output_attr not in axes:
        raise ValueError(
            f"Unsupported bend output: {source}"
        )

    axis, sign = axes[output_attr]

    driver = _node(
        _source(f"{bend_driver}.rotate")
    )

    axis_orient = _get_quaternion_for_ue(
        f"{bend_driver}.axisOrient"
    )

    bend_mode = cmds.getAttr(
        f"{bend_driver}.bendMode"
    )

    return {
        "driverNode": _get_bone_name(
            driver, bone_names
        ),
        "driverType": driver_type,
        "driverAxis": axis,
        "axisOrient": axis_orient,
        "bendMode": bend_mode,
    }, sign


# --------------------------------------------------
# SDK data
# --------------------------------------------------

def _create_sdk_data(
    sdk_node,
    driven_attr,
    weight,
    bone_names,
):
    data, sign = _get_driver_data(
        sdk_node,
        bone_names,
    )

    keys = _get_keys(sdk_node, driven_attr)

    # 元のMayaキーが昇順であることを確認する。
    if len(keys) < 2:
        raise ValueError(
            f"At least two SDK keys required: {sdk_node}"
        )

    if any(
        a[0] >= b[0]
        for a, b in zip(keys, keys[1:])
    ):
        raise ValueError(
            f"SDK keys must be strictly ascending: "
            f"{sdk_node}"
        )

    # BendVの場合、Key Tを反転する。
    # キーと値の対応を維持したまま並べ直す。
    keys = sorted(
        [(key_t * sign, value) for key_t, value in keys],
        key=lambda item: item[0],
    )

    value_key = _CHANNELS[driven_attr][3]

    data.update({
        "drivenAttr": driven_attr,
        "weight": weight,
        "keyT": [key_t for key_t, _ in keys],
        value_key: [value for _, value in keys],
    })

    return data


def _get_keys(sdk_node, driven_attr):
    result = []

    for i in _array_indices(f"{sdk_node}.keys"):
        key = f"{sdk_node}.keys[{i}]"
        key_t = cmds.getAttr(f"{key}.keyT")

        if driven_attr == "r":
            value = _get_quaternion_for_ue(
                f"{key}.keyRotate"
            )

        else:
            x, y, z = cmds.getAttr(
                f"{key}.keyVector"
            )[0]

            if driven_attr == "t":
                value = [x, -y, z]
            else:
                value = [x, y, z]

        result.append((key_t, value))

    return result


def _get_quaternion_for_ue(plug):
    """
    Maya XYZ Euler -> Quaternion -> UE Quaternion.

    Mayaの現在の角度表示単位に依存しないよう、
    MAngleから直接radianを取得する。
    """

    compound = _api_plug(plug)

    angles = [
        compound.child(i).asMAngle().asRadians()
        for i in range(3)
    ]

    quaternion = om.MEulerRotation(
        *angles,
        om.MEulerRotation.kXYZ,
    ).asQuaternion()

    quaternion.normalizeIt()

    return [
        -quaternion.x,
        quaternion.y,
        -quaternion.z,
        quaternion.w,
    ]


# --------------------------------------------------
# Evaluation order
# --------------------------------------------------

def _sort_aux_joints(data):
    """Auxが別のAuxを駆動する場合の評価順序を保持する。"""

    pending = {
        item["auxJoint"]: item
        for item in data
    }

    result = []

    while pending:
        ready = [
            name
            for name, item in pending.items()
            if not any(
                sdk["driverNode"] in pending
                for sdk in item["sdkNodes"]
            )
        ]

        if not ready:
            raise ValueError(
                "Circular aux SDK dependency."
            )

        for name in ready:
            result.append(pending.pop(name))

    return result
