import maya.cmds as cmds

from mue_maya_scripts.constants import XYZ, PrimaryAxis, SecondaryAxis


def create_valid_spine_skeleton(joint_count=4):
    root = create_joint("root")

    pelvis = create_joint(
        "pelvis",
        parent=root,
        translate=(0.0, 90.0, 0.0),
        ssc=False,
    )

    spine_joints = []
    parent = pelvis

    for i in range(joint_count):
        joint = create_joint(
            "spine_{}".format(i + 1),
            parent=parent,
            translate=(
                (0.0, 10.0, 0.0)
                if i == 0
                else (10.0, 0.0, 0.0)
            ),
            joint_orient=(
                (0.0, 0.0, 90.0)
                if i == 0
                else (0.0, 0.0, 0.0)
            ),
        )

        spine_joints.append(joint)
        parent = joint

    return {
        "root": root,
        "parent": pelvis,
        "spine": spine_joints,
    }


def create_valid_arm_skeleton(
    side="l",
    primary_axis=PrimaryAxis.POSITIVE_X,
    secondary_axis=SecondaryAxis.POSITIVE_Z,
):
    # Side
    side_sign = 1.0 if side == "l" else -1.0

    # Primary Axis
    primary_sign = (
        1.0
        if primary_axis == PrimaryAxis.POSITIVE_X
        else -1.0
    )

    # Secondary Axis
    secondary_settings = {
        SecondaryAxis.POSITIVE_Y: (XYZ.Y, 1.0),
        SecondaryAxis.NEGATIVE_Y: (XYZ.Y, -1.0),
        SecondaryAxis.POSITIVE_Z: (XYZ.Z, 1.0),
        SecondaryAxis.NEGATIVE_Z: (XYZ.Z, -1.0),
    }

    secondary_xyz, secondary_sign = secondary_settings[
        secondary_axis
    ]

    bend_angle = 30.0

    # Upper arm Joint Orient
    upperarm_jo = [0.0, 0.0, 0.0]

    if side_sign != primary_sign:
        upperarm_jo[secondary_xyz.value] = 180.0

    # Lower arm Joint Orient
    lowerarm_jo = [0.0, 0.0, 0.0]

    if secondary_xyz == XYZ.Y:
        lowerarm_jo[XYZ.Z.value] = (
            -bend_angle * primary_sign * secondary_sign
        )
    else:
        lowerarm_jo[XYZ.Y.value] = (
            bend_angle * primary_sign * secondary_sign
        )

    # Create skeleton
    root = create_joint("root")

    chest = create_joint(
        "chest",
        parent=root,
        translate=(0.0, 140.0, 0.0),
        ssc=False,
    )

    upperarm = create_joint(
        "upperarm_" + side,
        parent=chest,
        translate=(10.0 * side_sign, 0.0, 0.0),
        joint_orient=upperarm_jo,
    )

    lowerarm = create_joint(
        "lowerarm_" + side,
        parent=upperarm,
        translate=(30.0 * primary_sign, 0.0, 0.0),
        joint_orient=lowerarm_jo,
    )

    hand = create_joint(
        "hand_" + side,
        parent=lowerarm,
        translate=(25.0 * primary_sign, 0.0, 0.0),
    )

    return {
        "root": root,
        "parent": chest,
        "upperarm": upperarm,
        "lowerarm": lowerarm,
        "hand": hand,
    }


def create_joint(
    name,
    parent=None,
    translate=(0.0, 0.0, 0.0),
    joint_orient=(0.0, 0.0, 0.0),
    ssc=True,
):
    kwargs = {
        "name": name,
        "skipSelect": True,
    }

    if parent:
        kwargs["parent"] = parent

    joint = cmds.createNode("joint", **kwargs)

    cmds.setAttr(joint + ".translate", *translate)
    cmds.setAttr(joint + ".jointOrient", *joint_orient)
    cmds.setAttr(joint + ".rotate", 0.0, 0.0, 0.0)
    cmds.setAttr(joint + ".scale", 1.0, 1.0, 1.0)
    cmds.setAttr(joint + ".segmentScaleCompensate", ssc)

    if parent:
        source = parent + ".scale"
        destination = joint + ".inverseScale"

        if not cmds.isConnected(source, destination):
            cmds.connectAttr(source, destination)

    return joint
