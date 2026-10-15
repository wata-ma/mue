import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from . import transform
from .. import utils


def validate(root_inf: str):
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