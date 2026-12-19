import math

from maya import cmds

from ..constants import XYZ, Tolerance
from ..rigutils import transform


def is_axis_pointing_to_child(node, child):
    """
    node のローカルX軸が child の方向を向いているか。
    """
    node_pos = transform.get_world_pos(node)
    child_pos = transform.get_world_pos(child)

    direction = child_pos - node_pos

    if direction.length() <= Tolerance.POSITION:
        return False

    direction.normalize()

    x_axis = transform.get_world_axis(node, XYZ.X)

    dot = x_axis * direction

    return dot >= 1.0 - Tolerance.AXIS_DOT


def is_axis_pointing_away_from_child(node, child):
    """
    node のローカルX軸が child とは真逆の方向を向いているか。
    """
    node_pos = transform.get_world_pos(node)
    child_pos = transform.get_world_pos(child)

    direction = child_pos - node_pos

    if direction.length() <= Tolerance.POSITION:
        return False

    direction.normalize()

    x_axis = transform.get_world_axis(node, XYZ.X)

    dot = x_axis * direction

    return dot <= -1.0 + Tolerance.AXIS_DOT