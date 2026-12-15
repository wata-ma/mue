import maya.cmds as cmds
import maya.api.OpenMaya as om


def validate(
    driver_node,
    helper_joint,
    require_same_parent=False
):
    """Helper機構を構築可能なJointか検証する。"""

    driver_path = get_joint_path(driver_node)
    helper_path = get_joint_path(helper_joint)

    # --------------------------------------------------
    # Hierarchy
    # --------------------------------------------------

    if (
        driver_path == helper_path
        or driver_path.startswith(helper_path + "|")
    ):
        raise ValueError(
            "Invalid Helper Joint hierarchy."
        )

    driver_parent = cmds.listRelatives(
        driver_path,
        parent=True,
        fullPath=True
    ) or []

    helper_parent = cmds.listRelatives(
        helper_path,
        parent=True,
        fullPath=True
    ) or []

    if not helper_parent:
        raise ValueError(
            "Helper Joint must have a parent."
        )

    if require_same_parent:
        if driver_parent != helper_parent:
            raise ValueError(
                "Driver and Helper Joint must have "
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
        "driverType",
        "driverNode",
        "sourceJoint",
        "twist",
        "twistAxis",
        "twistWeight",
        "driverTwistAxis",
        "drivenTwistAxis",
    ):
        if helper_joint.hasAttr(attr):
            raise ValueError(
                f'Already configured: "{helper_path}.{attr}"'
            )

    # --------------------------------------------------
    # Initial Rotation
    # --------------------------------------------------

    for path in (driver_path, helper_path):

        for attr in ("rx", "ry", "rz"):

            plug = f"{path}.{attr}"

            if abs(cmds.getAttr(plug)) > 1e-3:
                raise ValueError(
                    f'Non-zero rotation: "{plug}"'
                )

    # --------------------------------------------------
    # Driven Attributes
    # --------------------------------------------------

    for attr in (
        "rx", "ry", "rz",
        "tx", "ty", "tz",
        "sx", "sy", "sz",
    ):
        plug = f"{helper_path}.{attr}"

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

    _validate_same_values(
        driver_path,
        helper_path,
        "translate"
    )

    _validate_same_values(
        driver_path,
        helper_path,
        "scale"
    )

    _validate_world_matrix(
        driver_path,
        helper_path
    )


def get_joint_path(node):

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


def _validate_same_values(
    driver_path,
    helper_path,
    attr
):
    driver_values = cmds.getAttr(
        f"{driver_path}.{attr}"
    )[0]

    helper_values = cmds.getAttr(
        f"{helper_path}.{attr}"
    )[0]

    if any(
        abs(driver - helper) > 1e-6
        for driver, helper in zip(
            driver_values,
            helper_values
        )
    ):
        raise ValueError(
            f"Driver and Helper Joint must have "
            f"the same {attr} values."
        )


def _validate_world_matrix(
    driver_path,
    helper_path
):
    driver_matrix = om.MMatrix(
        cmds.xform(
            driver_path,
            query=True,
            worldSpace=True,
            matrix=True
        )
    )

    helper_matrix = om.MMatrix(
        cmds.xform(
            helper_path,
            query=True,
            worldSpace=True,
            matrix=True
        )
    )

    if not driver_matrix.isEquivalent(
        helper_matrix,
        1e-5
    ):
        raise ValueError(
            "Driver and Helper Joint must have "
            "the same initial world matrix."
        )
