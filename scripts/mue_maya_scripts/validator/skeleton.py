import maya.cmds as cmds

import cymel.main as cm

from . import transform
from .. import utils


def validate(root_inf: str):
    _validate_root_scale_inheritance(root_inf)
    inf_skeleton: list = cmds.ls(root_inf, dagObjects=True, type="joint")
    if cmds.nodeType(root_inf) == "transform":
        inf_skeleton.insert(0, root_inf)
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


def _validate_root_scale_inheritance(inf_root: str):
    if cmds.nodeType(inf_root) != "joint":
        return

    child_joints = cmds.listRelatives(
        inf_root,
        children=True,
        type="joint",
    ) or []

    invalid_joints = []

    for joint in child_joints:
        if cmds.getAttr(joint + ".segmentScaleCompensate"):
            invalid_joints.append(joint)

    if invalid_joints:
        raise RuntimeError(
            "MUE Rig requires segmentScaleCompensate to be disabled "
            "on joints directly below a joint-type skeleton root.\n"
            "Invalid joints: {}".format(", ".join(invalid_joints))
        )