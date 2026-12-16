import maya.cmds as cmds

from ..dependencies import cymel as cm

from . import transform
from .. import utils


def validate(infs, inf_root):
    root = cmds.ls(str(inf_root), long=True)[0]

    nodes = []
    visited = set()

    for inf in infs:
        current = cmds.ls(str(inf), long=True)[0]

        while current != root:
            if current not in visited:
                nodes.append(current)
                visited.add(current)

            parents = cmds.listRelatives(
                current,
                parent=True,
                fullPath=True
            ) or []

            if not parents:
                raise ValueError(
                    f"{inf}: Joint is not under Skeleton Root."
                )

            current = parents[0]

        if root not in visited:
            nodes.append(root)
            visited.add(root)

    errors = []

    for node in nodes:
        if not transform.is_identity_scale(node):
            errors.append(
                f"{node}: Scale must be identity."
            )

        if not transform.is_identity_rotate(node):
            message = f"{node}: Rotation must be identity."
            errors.append(message)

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

        # Root children are checked by the root validator.
        if parent and parent[0] == root:
            continue

        if not cmds.getAttr(
            f"{joint}.segmentScaleCompensate"
        ):
            errors.append(
                f"{joint}: Segment Scale Compensate "
                "must be On."
            )

    if errors:
        raise ValueError(
            "Invalid Segment Scale Compensate:\n"
            + "\n".join(errors)
        )
