import math

from maya import cmds

from ..constants import XYZ, Tolerance
from ..rigutils import transform


def validate_limb_targets(root, mid, end):
    """
    MUE Two Bone Rig 用のジョイント構造をvalidateする。

    Returns:
        list[str]:
            問題がなければ []。
            問題があればエラーメッセージのリスト。
    """
    errors = []

    # ---------------------------------------------------------
    # rotate
    # ---------------------------------------------------------

    for node in (root, mid, end):
        rotate = cmds.getAttr(f"{node}.rotate")[0]
        if not all(_is_zero(value) for value in rotate):
            errors.append(
                f"{node}: Rotate must be (0, 0, 0). "
                f"Current: {rotate}"
            )
    mid_jox = mid.jointOrientX.get()
    if not _is_zero(mid_jox):
        errors.append(
            f"{mid.name()}: JointOrientX must be 0. "
            f"Current: {math.degrees(mid_jox)}"
        )

    # ---------------------------------------------------------
    # scale
    # ---------------------------------------------------------

    for node in (root, mid, end):
        scale = cmds.getAttr(f"{node}.scale")[0]

        if not all(_is_one(value) for value in scale):
            errors.append(
                f"{node}: Scale must be (1, 1, 1). "
                f"Current: {scale}"
            )

    # ---------------------------------------------------------
    # translate
    # ---------------------------------------------------------

    for node in (mid, end):
        ty = cmds.getAttr(f"{node}.translateY")
        tz = cmds.getAttr(f"{node}.translateZ")

        if not _is_zero(ty):
            errors.append(
                f"{node}: TranslateY must be 0. "
                f"Current: {ty}"
            )

        if not _is_zero(tz):
            errors.append(
                f"{node}: TranslateZ must be 0. "
                f"Current: {tz}"
            )

    # ---------------------------------------------------------
    # bone length
    # ---------------------------------------------------------

    root_pos = transform.get_world_pos(root)
    mid_pos = transform.get_world_pos(mid)
    end_pos = transform.get_world_pos(end)

    if (mid_pos - root_pos).length() <= Tolerance.POSITION:
        errors.append(
            f"{root} -> {mid}: Bone length must not be 0."
        )

    if (end_pos - mid_pos).length() <= Tolerance.POSITION:
        errors.append(
            f"{mid} -> {end}: Bone length must not be 0."
        )

    # ---------------------------------------------------------
    # primary axis
    # ---------------------------------------------------------

    if not is_axis_aligned_to_child(root, mid):
        errors.append(
            f"{root}: Local X axis must point toward "
            f"{mid}, or exactly opposite."
        )

    if not is_axis_aligned_to_child(mid, end):
        errors.append(
            f"{mid}: Local X axis must point toward "
            f"{end}, or exactly opposite."
        )

    # ---------------------------------------------------------
    # mid bend / twist
    # ---------------------------------------------------------

    if not has_valid_mid_bend_axis(root, mid, end):
        errors.append(
            f"{mid}: Joint orientation contains an invalid twist. "
            f"The chain must bend around a single local Y or Z axis."
        )

    return errors


def is_axis_aligned_to_child(node, child):
    """
    node のローカルX軸が child の方向、
    またはその真逆を向いているか。
    """
    node_pos = transform.get_world_pos(node)
    child_pos = transform.get_world_pos(child)

    direction = child_pos - node_pos

    if direction.length() <= Tolerance.POSITION:
        return False

    direction.normalize()

    x_axis = transform.get_world_axis(node, XYZ.X)

    dot = abs(x_axis * direction)

    return dot >= 1.0 - Tolerance.AXIS_DOT


def _is_zero(value, tolerance=Tolerance.POSITION):
    return abs(value) <= tolerance


def _is_one(value, tolerance=Tolerance.SCALE):
    return abs(value - 1.0) <= tolerance


def has_valid_mid_bend_axis(root, mid, end):
    """
    mid が変に twist しておらず、
    Y または Z の一軸で bend できる状態か判定する。

    root -> mid と mid -> end が作る平面の法線が、
    mid のローカルY/Z軸のどちらかと一致すればOK。
    """
    root_pos = transform.get_world_pos(root)
    mid_pos = transform.get_world_pos(mid)
    end_pos = transform.get_world_pos(end)
    
    root_to_mid = mid_pos - root_pos
    mid_to_end = end_pos - mid_pos

    if root_to_mid.length() <= Tolerance.POSITION:
        return False

    if mid_to_end.length() <= Tolerance.POSITION:
        return False

    root_to_mid.normalize()
    mid_to_end.normalize()

    plane_normal = root_to_mid ^ mid_to_end

    # 完全に真っ直ぐな場合はbend平面を定義できない。
    # この場合は別途チェックする。
    if plane_normal.length() <= Tolerance.POSITION:
        return has_valid_straight_mid_orientation(root, mid)

    plane_normal.normalize()

    mid_y = transform.get_world_axis(mid, XYZ.Y)
    mid_z = transform.get_world_axis(mid, XYZ.Z)

    y_dot = abs(mid_y * plane_normal)
    z_dot = abs(mid_z * plane_normal)

    # mid のローカルY軸またはZ軸と plane_normal がほぼ平行、またはほぼ真逆かどうか。
    return (
        y_dot >= 1.0 - Tolerance.AXIS_DOT
        or z_dot >= 1.0 - Tolerance.AXIS_DOT
    )


def has_valid_straight_mid_orientation(root, mid):
    """
    root-mid-end が完全に真っ直ぐな場合は
    ベンド平面から twist を判定できない。

    そのため root と mid の secondary axis が
    0 / 90 / 180 / 270 度相当で揃っているかを見る。
    """
    root_y = transform.get_world_axis(root, XYZ.Y)
    root_z = transform.get_world_axis(root, XYZ.Z)
    
    mid_y = transform.get_world_axis(mid, XYZ.Y)
    mid_z = transform.get_world_axis(mid, XYZ.Z)

    dots = (
        abs(mid_y * root_y),
        abs(mid_y * root_z),
        abs(mid_z * root_y),
        abs(mid_z * root_z),
    )

    return max(dots) >= 1.0 - Tolerance.AXIS_DOT


def is_axis_aligned_to_child(node, child):
    """
    node のローカルX軸が child の方向、
    またはその真逆を向いているか。
    """
    node_pos = transform.get_world_pos(node)
    child_pos = transform.get_world_pos(child)

    direction = child_pos - node_pos

    if direction.length() <= Tolerance.POSITION:
        return False

    direction.normalize()

    x_axis = transform.get_world_axis(node, XYZ.X)

    dot = abs(x_axis * direction)

    return dot >= 1.0 - Tolerance.AXIS_DOT


def _is_zero(value, tolerance=Tolerance.POSITION):
    return abs(value) <= tolerance


def _is_one(value, tolerance=Tolerance.SCALE):
    return abs(value - 1.0) <= tolerance
