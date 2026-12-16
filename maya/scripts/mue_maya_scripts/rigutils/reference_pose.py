"""Collect MUE reference-pose targets without changing the scene."""

from contextlib import contextmanager

import maya.cmds as cmds

from .. import control
from . import pose


_POSTPROCESS_TAGS = ("postprocess", "helperNode", "bendJoint", "twistJoints")


def _has_attr(node, attr):
    return cmds.attributeQuery(attr, node=node, exists=True)


def _leaf(node):
    return node.rsplit("|", 1)[-1]


def _is_time_curve(source):
    return bool(source) and cmds.nodeType(source.rsplit(".", 1)[0]) in pose._TIME_CURVES


def _raise_blockers(blockers):
    if blockers:
        raise ValueError("Cannot collect reference pose targets:\n" + "\n".join(blockers))


def _validate_values(values):
    if not values:
        raise ValueError("No reference pose targets found.")
    # Reuse the same read-only preflight as temporary_values().
    pose._validate_plugs(values)
    return values


def get_control_values(control_rig_root):
    """Return editable animation-channel defaults for one MUE Control Rig.

    SDK editing controls (the existing _sdk_ctrl naming convention), visibility,
    non-keyable channels, locked channels and mueNoReset attributes are excluded.
    Direct followers of selected channels are left connected. Other incoming
    connections are rejected rather than silently ignored.
    """
    root = pose._get_unique_node(control_rig_root)
    if not _has_attr(root, "controlRigRoot"):
        raise ValueError(f"Not a Control Rig root: {root}")

    candidates = set()
    connected = {}
    blockers = []

    for node in sorted(set(control.get_controls_under(root))):
        node = pose._get_unique_node(node)
        # SDK editing controls and SDK animation drivers share mueControlTag.
        # Exclude only the existing editing-control naming convention, not
        # e.g. left_hand_sdk_driver_ctrl and its animation channels.
        if _leaf(node).endswith("_sdk_ctrl"):
            continue

        no_reset = set(cmds.listAttr(node, category=control.NO_RESET_CATEGORY) or [])
        for attr in cmds.listAttr(node, keyable=True, scalar=True) or []:
            if attr in no_reset or attr in ("v", "visibility"):
                continue
            plug = pose._canonical_plug(f"{node}.{attr}")
            if plug.rsplit(".", 1)[1] in no_reset:
                continue
            if cmds.getAttr(plug, type=True) not in pose._SCALAR_TYPES:
                continue
            if cmds.getAttr(plug, lock=True):
                continue

            source = pose._source(plug)
            if source and not _is_time_curve(source):
                connected[plug] = source
            elif not source and not cmds.getAttr(plug, settable=True):
                blockers.append(f"Not settable: {plug}")
            else:
                candidates.add(plug)

    values = pose.get_default_values(sorted(candidates))

    # A directly connected FK/IK switch (or any other same-type follower)
    # is already driven by a selected target. Do not override its connection.
    for plug, source in sorted(connected.items()):
        try:
            driver = pose._canonical_plug(source)
        except (RuntimeError, ValueError, TypeError):
            driver = None
        if (driver in values and
                cmds.getAttr(plug, type=True) == cmds.getAttr(driver, type=True)):
            continue
        blockers.append(f"Unsupported incoming driver: {plug} <- {source}")

    _raise_blockers(blockers)
    return _validate_values(values)


def _get_base_joints(inf_root):
    root = pose._get_unique_node(inf_root)
    if cmds.nodeType(root) != "joint":
        raise ValueError(f"Influence root must be a joint: {root}")

    joints = sorted(set(cmds.ls(root, dag=True, type="joint", long=True) or []))
    postprocess = {node for node in joints
                   if any(_has_attr(node, tag) for tag in _POSTPROCESS_TAGS)}
    if root in postprocess:
        raise ValueError(f"Influence root is a postprocess joint: {root}")

    # Old skeleton offsets are not migrated by the new Aux builder. Diagnose
    # the old hierarchy instead of treating its offset as an animation joint.
    legacy = set()
    for node in postprocess:
        if not _has_attr(node, "postprocess"):
            continue
        parents = cmds.listRelatives(node, parent=True, fullPath=True) or []
        if parents and _leaf(parents[0]) == _leaf(node) + "_offset":
            legacy.add(parents[0])
    if legacy:
        raise ValueError("Legacy skeleton SDK offsets are not supported:\n" +
                         "\n".join(sorted(legacy)))

    return [node for node in joints if node not in postprocess]


def get_influence_values(inf_root, pose_node):
    """Return base-joint reference TRS for a directly posed Influence Skeleton.

    The caller explicitly selects the reference dagPose. Postprocess joints
    are evaluated by the DG. A base joint driven by a Control Rig, animation
    layer, existing mute or other unsupported source causes an error.
    Locked static channels are allowed only when already at reference.
    """
    joints = _get_base_joints(inf_root)
    references = pose.get_dag_pose_values(pose_node, joints)
    values = {}
    blockers = []

    for plug, value in references.items():
        source = pose._source(plug)
        if source and not _is_time_curve(source):
            blockers.append(f"Unsupported incoming driver: {plug} <- {source}")
        elif cmds.getAttr(plug, lock=True):
            if source or not pose._equal(cmds.getAttr(plug), value):
                blockers.append(f"Locked channel is animated or differs from reference: {plug}")
        elif not source and not cmds.getAttr(plug, settable=True):
            blockers.append(f"Not settable: {plug}")
        else:
            values[plug] = value

    _raise_blockers(blockers)
    return _validate_values(values)


@contextmanager
def temporary_control_pose(control_rig_root):
    """Temporarily reset one explicitly selected Control Rig."""
    with pose.temporary_values(get_control_values(control_rig_root)):
        yield


@contextmanager
def temporary_influence_pose(inf_root, pose_node):
    """Temporarily apply an explicitly selected Influence reference pose."""
    with pose.temporary_values(get_influence_values(inf_root, pose_node)):
        yield
