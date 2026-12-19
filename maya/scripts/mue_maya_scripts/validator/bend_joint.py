import maya.cmds as cmds
import maya.api.OpenMaya as om


def validate(
    src_jnt,
    bend_jnt,
    connect_to_t=True,
    connect_to_s=True
):
    """Bend機構を構築可能なJointか検証する。"""

    src_path = _get_joint_path(src_jnt)
    bend_path = _get_joint_path(bend_jnt)

    # --------------------------------------------------
    # Hierarchy
    # --------------------------------------------------

    if src_path == bend_path:
        raise ValueError(
            "Source Joint and Bend Joint must be different."
        )

    src_parent = cmds.listRelatives(
        src_path,
        parent=True,
        fullPath=True
    ) or []

    bend_parent = cmds.listRelatives(
        bend_path,
        parent=True,
        fullPath=True
    ) or []

    if not src_parent or src_parent != bend_parent:
        raise ValueError(
            "Source Joint and Bend Joint must have "
            "the same parent."
        )

    # --------------------------------------------------
    # Postprocess Attributes
    # --------------------------------------------------

    for attr in (
        "postprocess",
        "helperNode",
        "bendJoint",
        "twistJoints",
        "sourceJoint",
        "twistAxis",
        "twistWeight",
        "driverTwistAxis",
        "drivenTwistAxis",
    ):
        if bend_jnt.hasAttr(attr):
            raise ValueError(
                f'Already configured: "{bend_path}.{attr}"'
            )

    # --------------------------------------------------
    # Rotation
    # --------------------------------------------------

    for path in (src_path, bend_path):

        for attr in ("rx", "ry", "rz"):

            plug = f"{path}.{attr}"

            if abs(cmds.getAttr(plug)) > 1e-3:
                raise ValueError(
                    f'Non-zero rotation: "{plug}"'
                )

    _validate_orientation(
        src_path,
        bend_path
    )

    # --------------------------------------------------
    # Driven Attributes
    # --------------------------------------------------

    channels = ["rx", "ry", "rz"]

    if connect_to_t:
        channels.extend(("tx", "ty", "tz"))

    if connect_to_s:
        channels.extend(("sx", "sy", "sz"))

    for attr in channels:

        plug = f"{bend_path}.{attr}"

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

    # --------------------------------------------------
    # Initial Transform
    # --------------------------------------------------

    if connect_to_t:
        _validate_same_values(
            src_path,
            bend_path,
            "translate"
        )

    if connect_to_s:
        _validate_same_values(
            src_path,
            bend_path,
            "scale"
        )


def _get_joint_path(node):

    matches = cmds.ls(
        node.name(),
        long=True
    ) or []

    if len(matches) != 1:
        raise ValueError(
            f'Invalid or ambiguous Joint: "{node.name()}"'
        )

    path = matches[0]

    if cmds.nodeType(path) != "joint":
        raise ValueError(
            f'Not a Joint: "{path}"'
        )

    return path


def _validate_orientation(
    src_path,
    bend_path
):
    """両Jointの各軸が同じ方向を向いているか確認する。"""

    src_matrix = cmds.xform(
        src_path,
        query=True,
        worldSpace=True,
        matrix=True
    )

    bend_matrix = cmds.xform(
        bend_path,
        query=True,
        worldSpace=True,
        matrix=True
    )

    for index in (0, 4, 8):

        src_axis = om.MVector(
            *src_matrix[index:index + 3]
        )

        bend_axis = om.MVector(
            *bend_matrix[index:index + 3]
        )

        if (
            src_axis.length() < 1e-8
            or bend_axis.length() < 1e-8
        ):
            raise ValueError(
                "Invalid Joint orientation."
            )

        src_axis.normalize()
        bend_axis.normalize()

        dot = src_axis * bend_axis

        if abs(1.0 - dot) > 1e-6:
            raise ValueError(
                "Source Joint and Bend Joint must "
                "have the same orientation."
            )


def _validate_same_values(
    src_path,
    bend_path,
    attr
):
    src_values = cmds.getAttr(
        f"{src_path}.{attr}"
    )[0]

    bend_values = cmds.getAttr(
        f"{bend_path}.{attr}"
    )[0]

    if any(
        abs(src - bend) > 1e-6
        for src, bend in zip(
            src_values,
            bend_values
        )
    ):
        raise ValueError(
            f"Source Joint and Bend Joint must "
            f"have the same {attr} values "
            f"before connecting."
        )
