import maya.cmds as cmds


def validate(inf_root: str):
    if cmds.upAxis(query=True, axis=True) != "y":
        raise ValueError(
            "MUE requires Maya's Up Axis to be Y."
        )
    if cmds.nodeType(inf_root) != "joint":
        raise RuntimeError(
            f"{inf_root}: Skeleton Root must be a joint."
        )

    child_joints = cmds.listRelatives(
        inf_root,
        children=True,
        type="joint",
    ) or []

    invalid_joints = [
        joint for joint in child_joints
        if cmds.getAttr(joint + ".segmentScaleCompensate")
    ]

    if invalid_joints:
        cmds.warning(
            "Global scaling may not work correctly unless "
            "Segment Scale Compensate is disabled on joints "
            "directly below the Skeleton Root.\n"
            "Affected joints: {}".format(
                ", ".join(invalid_joints)
            )
        )
