import maya.cmds as cmds


def warn_if_disabled(joints):
    """SSCがOffのJointを通知する。既存の属性値は変更しない。"""

    affected_joints = [
        joint for joint in dict.fromkeys(joints)
        if not cmds.getAttr(f"{joint}.segmentScaleCompensate")
    ]

    if affected_joints:
        cmds.warning(
            "Segment Scale Compensate is Off on the following joints.\n"
            "Scaling may produce unexpected results, including shear.\n"
            "Affected joints: {}".format(", ".join(affected_joints))
        )
