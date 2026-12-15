import maya.cmds as cmds


def validate(
    src_jnt,
    twist_joints
):
    """Twist機構を構築可能なJointか検証する。"""

    if not twist_joints:
        raise ValueError(
            "Select at least one Twist Joint."
        )

    src_paths = cmds.ls(
        src_jnt.name(),
        long=True
    ) or []

    if len(src_paths) != 1:
        raise ValueError(
            "Invalid or ambiguous Source Joint."
        )

    src_path = src_paths[0]

    paths = set()

    for jnt in twist_joints:

        name = jnt.name()

        matches = cmds.ls(
            name,
            long=True
        ) or []

        if len(matches) != 1:
            raise ValueError(
                f'Invalid or ambiguous Joint: "{name}"'
            )

        path = matches[0]

        if cmds.nodeType(path) != "joint":
            raise ValueError(
                f'Not a Joint: "{name}"'
            )

        if path in paths:
            raise ValueError(
                f'Duplicate Twist Joint: "{name}"'
            )

        paths.add(path)

        if (
            src_path == path
            or src_path.startswith(path + "|")
        ):
            raise ValueError(
                f'Invalid Twist Joint hierarchy: "{name}"'
            )

        for attr in (
            "postprocess",
            "helperNode",
            "bendJoint",
            "twistJoints",
            "twistWeight",
            "sourceJoint",
            "driverTwistAxis",
            "drivenTwistAxis",
        ):
            if jnt.hasAttr(attr):
                raise ValueError(
                    f'Already configured: "{name}.{attr}"'
                )

        for attr in ("rx", "ry", "rz"):

            plug = f"{path}.{attr}"

            if not cmds.getAttr(
                plug,
                settable=True
            ):
                raise ValueError(
                    f'Attribute is not editable: "{plug}"'
                )

            if cmds.listConnections(
                plug,
                source=True,
                destination=False
            ):
                raise ValueError(
                    f'Already connected: "{plug}"'
                )

            if abs(cmds.getAttr(plug)) > 1e-6:
                raise ValueError(
                    f'Non-zero rotation: "{plug}"'
                )

        for attr in ("sx", "sy", "sz"):

            plug = f"{path}.{attr}"

            if not cmds.getAttr(plug, settable=True):
                raise ValueError(
                    f'Attribute is not editable: "{plug}"'
                )

            if cmds.listConnections(
                plug,
                source=True,
                destination=False
            ):
                raise ValueError(
                    f'Already connected: "{plug}"'
                )

            if abs(cmds.getAttr(plug) - 1.0) > 1e-6:
                raise ValueError(
                    f'Non-identity scale: "{plug}"'
                )
