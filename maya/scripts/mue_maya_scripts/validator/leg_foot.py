from . import limb
from ..constants import XYZ, Tolerance
from ..rigutils import transform


def validate(targets, reverse_foot=False):
    """_summary_
    LegFoot, LegRevFoot 共通。
    Args:
        targets (_type_): root, mid, end, ball
    """
    
    limb.validate(*targets[0:-1])
    if reverse_foot:
        validate_reverse_foot_ball(targets[3])


def validate_reverse_foot_ball(ball):
    """
    ball のいずれかの軸がワールドY軸と平行か検証する。
    上向き・下向きのどちらも許可する。
    """
    if not _is_axis_aligned_to_world_y(ball):
        raise ValueError(
            f"{ball}: One of the local X, Y, or Z axes "
            "must be parallel to the world Y axis."
        )


def _is_axis_aligned_to_world_y(node):
    for axis in (XYZ.X, XYZ.Y, XYZ.Z):
        world_axis = transform.get_world_axis(node, axis)

        if abs(world_axis.y) >= 1.0 - Tolerance.AXIS_DOT:
            return True

    return False