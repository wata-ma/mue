import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from . import transform
from .. import utils


def validate(root_inf: str):
    inf_skeleton: list = cmds.ls(root_inf, dagObjects=True, type="joint")
    errors = []
    for inf in inf_skeleton:
        if not transform.is_identity_scale(inf):
            errors.append(
                f"{inf}: Scale must be identity."
            )

        if not transform.is_identity_rotate(inf):
            joint_orient = cm.M(cm.O(inf).matrix.get()).asE().asD()
            errors.append(
                f"{inf}: Rotation must be identity.\n"
                f"Suggested Joint Orient: "
                f"({utils.format_values(joint_orient)}\n"
            )
    if errors:
        raise ValueError(
            "Influence Skeleton contains non-identity rotate or scale:\n"
            + "\n".join(errors)
        )


def validate_ssc(infs, inf_root):
    root = cmds.ls(str(inf_root), long=True)[0]

    errors = []

    for inf in infs:
        joint = cmds.ls(str(inf), long=True)[0]

        if cmds.nodeType(joint) != "joint":
            continue

        if joint == root:
            continue

        parent = cmds.listRelatives(
            joint,
            parent=True,
            fullPath=True,
        ) or []

        expected = not (parent and parent[0] == root)
        actual = bool(
            cmds.getAttr(f"{joint}.segmentScaleCompensate")
        )

        if actual != expected:
            errors.append(
                f"{joint}: Segment Scale Compensate "
                f"must be {'On' if expected else 'Off'}."
            )

    if errors:
        raise ValueError(
            "Invalid Segment Scale Compensate:\n"
            + "\n".join(errors)
        )
