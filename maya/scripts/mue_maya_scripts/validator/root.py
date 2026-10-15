import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from . import transform
from .. import utils


def validate(inf_root: str):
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