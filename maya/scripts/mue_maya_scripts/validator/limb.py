import math

from maya import cmds

from . import joint_chain
from ..import utils
from ..constants import XYZ, Tolerance
from ..rigutils import transform


def validate(root, mid, end):
    """
    MUE Two Bone Rig 用のジョイント構造を検証する。

    すべての検証結果を蓄積し、最後にまとめて例外を送出する。

    Returns:
        None: 問題がなければ何も返さない。

    Raises:
        ValueError: 検証で見つかった問題をまとめたエラーメッセージ。
    """
    errors = []

    # ---------------------------------------------------------
    # rotate
    # ---------------------------------------------------------
    rotation_tolerance = Tolerance.POSITION
    tolerance_text = utils.format_values((rotation_tolerance,))
    for node in (root, mid, end):
        rotate = cmds.getAttr(f"{node}.rotate")[0]
        for axis, value in zip(("X", "Y", "Z"), rotate):
            if not _is_zero(value, tolerance=rotation_tolerance):
                value_text = utils.format_values((value,))
                errors.append(
                    f"{node}: Rotate{axis} must be within "
                    f"±{tolerance_text} of 0. "
                    f"Current: {value_text}"
                )

    # ---------------------------------------------------------
    # scale
    # ---------------------------------------------------------
    for node in (root, mid, end):
        scale = cmds.getAttr(f"{node}.scale")[0]
        if not all(_is_one(value) for value in scale):
            scale_text = utils.format_values(scale)
            errors.append(
                f"{node}: Scale must be (1, 1, 1). "
                f"Current: ({scale_text})"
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
                f"Current: {utils.format_values((ty,))}"
            )

        if not _is_zero(tz):
            errors.append(
                f"{node}: TranslateZ must be 0. "
                f"Current: {utils.format_values((tz,))}"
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
    if not (
        joint_chain.is_axis_pointing_to_child(root, mid)
        or joint_chain.is_axis_pointing_away_from_child(root, mid)
    ):
        errors.append(
            f"{root}: Local X axis must point toward "
            f"{mid}, or exactly opposite."
        )

    if not (
        joint_chain.is_axis_pointing_to_child(mid, end)
        or joint_chain.is_axis_pointing_away_from_child(mid, end)
    ):
        errors.append(
            f"{mid}: Local X axis must point toward "
            f"{end}, or exactly opposite."
        )

    # ---------------------------------------------------------
    # mid bend / twist
    # ---------------------------------------------------------
    if has_mid_twist(mid):
        errors.append(
            f"{mid}: Joint Orient X must be 0."
        )

    if not has_valid_mid_bend_axis(mid):
        errors.append(
            f"{mid}: Joint Orient must bend around a single Y or Z axis."
        )
    
    return errors


def _is_zero(value, tolerance=Tolerance.POSITION):
    return abs(value) <= tolerance


def _is_one(value, tolerance=Tolerance.SCALE):
    return abs(value - 1.0) <= tolerance


def has_mid_twist(mid):
    joint_orient_x = mid.jointOrientX.get()

    return not math.isclose(
        joint_orient_x,
        0.0,
        abs_tol=Tolerance.ROTATION,
    )


def has_valid_mid_bend_axis(mid):
    joint_orient_y = mid.jointOrientY.get()
    joint_orient_z = mid.jointOrientZ.get()

    y_is_zero = math.isclose(
        joint_orient_y,
        0.0,
        abs_tol=Tolerance.ROTATION,
    )
    z_is_zero = math.isclose(
        joint_orient_z,
        0.0,
        abs_tol=Tolerance.ROTATION,
    )

    return y_is_zero or z_is_zero