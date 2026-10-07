import math

from . import limb

def validate(targets, reverse_foot=False):
    """_summary_
    LegFoot, LegRevFoot 共通。
    Args:
        targets (_type_): root, mid, end, ball
    """
    
    error_ls = limb.validate(*targets[0:-1])
    if reverse_foot:
        b = _is_valid_rotation(targets[0].matrix.get().asE().asD())
    else:
        b = None
    return error_ls + [b]


def _is_multiple_of_90(angle, tolerance=1e-4):
    remainder = angle % 90.0

    return (
        math.isclose(remainder, 0.0, abs_tol=tolerance)
        or math.isclose(remainder, 90.0, abs_tol=tolerance)
    )


def _is_valid_rotation(rot, tolerance=1e-4):
    x, y, z = rot

    # X twist は90度単位のみ許可
    if not _is_multiple_of_90(x, tolerance):
        return False

    y_has_rotation = not math.isclose(y, 0.0, abs_tol=tolerance)
    z_has_rotation = not math.isclose(z, 0.0, abs_tol=tolerance)

    # YとZの両方が回転していたらNG
    if y_has_rotation and z_has_rotation:
        return False

    return True