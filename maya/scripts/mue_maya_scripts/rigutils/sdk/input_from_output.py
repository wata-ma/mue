import math

import maya.cmds as cmds
from maya.api import OpenMaya as om

_EPSILON = 1e-5


def _angle_to_radians(value):
    """Maya の現在の Angle Unit → radians"""
    angle_unit = cmds.currentUnit(query=True, angle=True)

    if angle_unit == "rad":
        return value

    return math.radians(value)


def _euler_to_quaternion(rotation):
    """
    rotation:
        (rx, ry, rz)

    SDKRotate と同じ XYZ Euler として Quaternion 化する。
    """
    rx, ry, rz = rotation

    euler = om.MEulerRotation(
        _angle_to_radians(rx),
        _angle_to_radians(ry),
        _angle_to_radians(rz),
    )

    quaternion = euler.asQuaternion()
    quaternion.normalizeIt()

    return quaternion


def _quat_dot(q0, q1):
    return (
        q0.x * q1.x +
        q0.y * q1.y +
        q0.z * q1.z +
        q0.w * q1.w
    )


def _negate_quaternion(q):
    return om.MQuaternion(
        -q.x,
        -q.y,
        -q.z,
        -q.w,
    )


def _quaternion_angle(q0, q1):
    """
    2つの Quaternion の回転角差。
    q と -q は同じ回転なので abs(dot) を使う。
    """
    dot = abs(_quat_dot(q0, q1))
    dot = max(-1.0, min(1.0, dot))

    return 2.0 * math.acos(dot)


def _slerp(q0, q1, t):
    """
    SDKRotate と同じ shortest-path SLERP。
    """

    dot = _quat_dot(q0, q1)

    # C++側と同じ処理
    if dot < 0.0:
        q1 = _negate_quaternion(q1)
        dot = -dot

    dot = max(-1.0, min(1.0, dot))

    # ほぼ同じ Quaternion
    if dot > 0.999999:
        result = om.MQuaternion(
            q0.x + (q1.x - q0.x) * t,
            q0.y + (q1.y - q0.y) * t,
            q0.z + (q1.z - q0.z) * t,
            q0.w + (q1.w - q0.w) * t,
        )
        result.normalizeIt()
        return result

    theta = math.acos(dot)
    sin_theta = math.sin(theta)

    weight0 = math.sin((1.0 - t) * theta) / sin_theta
    weight1 = math.sin(t * theta) / sin_theta

    result = om.MQuaternion(
        q0.x * weight0 + q1.x * weight1,
        q0.y * weight0 + q1.y * weight1,
        q0.z * weight0 + q1.z * weight1,
        q0.w * weight0 + q1.w * weight1,
    )

    result.normalizeIt()

    return result


def _inverse_slerp(q0, q1, target):
    """
    q0 -> q1 の SLERP 上で target がどの位置にいるか求める。

    Returns:
        local_t
        error
    """

    # SDKRotate と同じ shortest path にする
    if _quat_dot(q0, q1) < 0.0:
        q1 = _negate_quaternion(q1)

    # target も q0 と同じ hemisphere に揃える
    if _quat_dot(q0, target) < 0.0:
        target = _negate_quaternion(target)

    dot_01 = max(
        -1.0,
        min(1.0, _quat_dot(q0, q1)),
    )

    theta_01 = math.acos(dot_01)

    # q0 == q1
    if theta_01 < _EPSILON:
        error = _quaternion_angle(q0, target)
        return 0.0, error

    dot_0_target = max(
        -1.0,
        min(1.0, _quat_dot(q0, target)),
    )

    theta_0_target = math.acos(dot_0_target)

    local_t = theta_0_target / theta_01

    # 本当にその位置が target と一致するか確認する
    check_t = max(0.0, min(1.0, local_t))
    result = _slerp(q0, q1, check_t)

    error = _quaternion_angle(result, target)

    return local_t, error


def calc_input_t_from_out_rot(
    sdk_node,
    target,
    tolerance=1e-4,
):
    """
    SDKRotate の出力回転から inputT を逆算する。

    Args:
        sdk_node:
            mue_sdkRotate node

        target:
            現在の回転を持っている transform / joint

        tolerance:
            Quaternion の角度誤差 [radian]

    Returns:
        float:
            inputT
    """

    sdk_node = str(sdk_node)
    target = str(target)

    indices = cmds.getAttr(
        f"{sdk_node}.keys",
        multiIndices=True,
    ) or []

    if len(indices) < 2:
        raise ValueError(
            f"{sdk_node}: SDK keys must contain at least 2 keys."
        )

    keys = []

    for index in indices:
        key_t = cmds.getAttr(
            f"{sdk_node}.keys[{index}].keyT"
        )

        key_rotation = cmds.getAttr(
            f"{sdk_node}.keys[{index}].keyRotate"
        )[0]

        quaternion = _euler_to_quaternion(key_rotation)

        keys.append(
            {
                "t": key_t,
                "q": quaternion,
            }
        )

    # 現在の driven rotation
    current_rotation = cmds.getAttr(
        f"{target}.rotate"
    )[0]
    current_rotation = [-r for r in current_rotation]
    target_q = _euler_to_quaternion(current_rotation)

    best_result = None

    for i in range(len(keys) - 1):
        key0 = keys[i]
        key1 = keys[i + 1]

        local_t, error = _inverse_slerp(
            key0["q"],
            key1["q"],
            target_q,
        )

        # この区間外なら除外
        if local_t < -tolerance or local_t > 1.0 + tolerance:
            continue

        local_t = max(
            0.0,
            min(1.0, local_t),
        )

        input_t = (
            key0["t"] +
            (key1["t"] - key0["t"]) * local_t
        )

        if best_result is None or error < best_result["error"]:
            best_result = {
                "input_t": input_t,
                "local_t": local_t,
                "error": error,
                "lower_index": i,
                "upper_index": i + 1,
            }

    if best_result is None:
        raise ValueError(
            "Current rotation does not belong to any SDK interval."
        )
    """
    if best_result["error"] > tolerance:
        raise ValueError(
            "Current rotation is not on the SDK SLERP curve. "
            f"error={best_result['error']}"
        )
    """
    return best_result["input_t"]
