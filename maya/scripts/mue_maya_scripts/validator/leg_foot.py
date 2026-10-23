from . import limb
from ..constants import XYZ, Tolerance
from ..rigutils import transform


def validate(targets, reverse_foot: bool):
    errors = limb.validate(targets[0], targets[1], targets[2])

    if errors:
        raise ValueError(
            "Leg validation failed:\n"
            + "\n".join(errors)
        )
    if reverse_foot:
        # TODO
        #validate_reverse_foot_ball(targets[3])
        return None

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
