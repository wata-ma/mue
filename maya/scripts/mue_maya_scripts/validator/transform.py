import math

import maya.cmds as cmds

from ..constants import Tolerance


def is_identity_scale(node: str):
    scale = cmds.getAttr(node + ".scale")[0]
    return all(
        math.isclose(
            v,
            1.0,
            rel_tol=0.0,
            abs_tol=Tolerance.SCALE,
        )
        for v in scale
    )


def is_identity_rotate(node: str):
    rotate = cmds.getAttr(node + ".rotate")[0]
    return all(
        math.isclose(
            v,
            0.0,
            rel_tol=0.0,
            abs_tol=Tolerance.ROTATION,
        )
        for v in rotate
    )