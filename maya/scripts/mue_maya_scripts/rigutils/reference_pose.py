"""Collect MUE reference-pose targets without changing the scene."""

from contextlib import contextmanager

import maya.cmds as cmds

from .. import control
from . import hierarchy, pose, rig_skeleton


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
    return _validate_values(_collect_direct_values(references))


def _collect_direct_values(references):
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
    return values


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


_TRS = tuple(group + axis for group in ('translate', 'rotate', 'scale')
             for axis in 'XYZ')


def _mapped_influence(rig_joint):
    attr = rig_skeleton.INFLUENCE_JOINT_ATTR
    if cmds.nodeType(rig_joint) != 'joint' or not _has_attr(rig_joint, attr):
        raise ValueError(f'Not a mapped Rig Joint: {rig_joint}')
    target = cmds.getAttr(f'{rig_joint}.{attr}')
    if not target:
        raise ValueError(f'Empty Influence mapping: {rig_joint}')
    return pose._get_unique_node(target)


def _rig_owner(rig_joint, inf_root):
    """Verify the connected rig belongs to the requested skeleton root."""
    cr_root = hierarchy.find_control_rig_root(rig_joint)
    current = rig_joint
    while current != cr_root:
        if (cmds.nodeType(current) == 'joint' and
                _has_attr(current, 'rigModule') and
                cmds.getAttr(current + '.rigModule') == 'root'):
            if _mapped_influence(current) != inf_root:
                raise ValueError(f'Rig root maps to a different Influence root: {current}')
            return cr_root
        parents = cmds.listRelatives(current, parent=True, fullPath=True) or []
        if not parents:
            break
        current = parents[0]
    raise ValueError(f'Mapped Root Rig Joint not found: {rig_joint}')


def inspect_reference_pose(inf_root):
    """Classify base-joint TRS by actual incoming connections, read-only.

    Only direct matching TRS connections from mapped Rig Joints belonging
    to the specified skeleton are recognized as Control Rig outputs.
    Static and direct time-curve channels are classified as Influence inputs.
    Does not validate reference values or editability; collection does that.
    """
    root = pose._get_unique_node(inf_root)
    joints = _get_base_joints(root)
    if _has_attr(root, rig_skeleton.INFLUENCE_JOINT_ATTR):
        raise ValueError(f'Expected an Influence root, not a Rig Joint: {root}')
    direct = []
    driven = {}
    owners = set()
    checked = {}
    blockers = []
    for joint in joints:
        for attr in _TRS:
            plug = f'{joint}.{attr}'
            source = pose._source(plug)
            if not source or _is_time_curve(source):
                direct.append(plug)
                continue
            try:
                driver = pose._canonical_plug(source)
                rig_joint, driver_attr = driver.rsplit('.', 1)
                if driver_attr != attr:
                    raise ValueError('Different source attribute')
                if rig_joint not in checked:
                    checked[rig_joint] = (_mapped_influence(rig_joint),
                                          _rig_owner(rig_joint, root))
                mapped, owner = checked[rig_joint]
                if mapped != joint:
                    raise ValueError('Rig Joint maps to a different Influence Joint')
                driven[plug] = driver
                owners.add(owner)
            except (ValueError, RuntimeError, TypeError) as exc:
                blockers.append(f'{plug} <- {source}: {exc}')
    if len(owners) > 1:
        blockers.append('Multiple Control Rigs drive the same Influence Skeleton: '
                        + ', '.join(sorted(owners)))
    _raise_blockers(blockers)
    cr_root = next(iter(owners), None)
    mode = ('mixed' if direct else 'control') if cr_root else 'influence'
    return dict(mode=mode, inf_root=root, control_rig_root=cr_root,
                direct_plugs=tuple(direct), driven_plugs=driven)


def get_reference_values(inf_root, pose_node=None):
    """Collect one atomic mapping of Control and/or Influence pose inputs.

    A dagPose is required whenever base-joint TRS is directly editable or
    directly animated. It is never guessed from bindPose names. Connected
    Influence channels are not written. For a mixed rig, only direct channels
    are read from the selected dagPose, with one member per affected joint.
    """
    plan = inspect_reference_pose(inf_root)
    direct = plan['direct_plugs']
    if direct and not pose_node:
        raise ValueError('An explicit reference dagPose is required for '
                         f"{plan['mode']} mode ({len(direct)} direct channels).")
    values = {}
    if plan['control_rig_root']:
        values.update(get_control_values(plan['control_rig_root']))
    if direct:
        joints = sorted({plug.rsplit('.', 1)[0] for plug in direct})
        references = pose.get_dag_pose_values(pose_node, joints)
        subset = {plug: references[plug] for plug in direct}
        direct_values = _collect_direct_values(subset)
        if values.keys() & direct_values.keys():
            raise ValueError('Overlapping Control and Influence targets.')
        values.update(direct_values)
    return _validate_values(values)


@contextmanager
def temporary_reference_pose(inf_root, pose_node=None):
    """Apply the detected input pose and restore it as one transaction."""
    with pose.temporary_values(get_reference_values(inf_root, pose_node)):
        yield
