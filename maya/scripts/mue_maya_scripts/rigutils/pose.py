"""Temporarily override scalar Maya attributes without editing animation curves."""

from contextlib import contextmanager
from dataclasses import dataclass
import math

import maya.cmds as cmds
from maya.api import OpenMaya as om


_SCALAR_TYPES = {
    "double", "float", "doubleAngle", "doubleLinear",
    "long", "short", "byte", "bool", "enum",
}
_INTEGER_TYPES = {"long", "short", "byte", "bool", "enum"}
_TIME_CURVES = {"animCurveTA", "animCurveTL", "animCurveTT", "animCurveTU"}


@dataclass(frozen=True)
class _Entry:
    plug: str
    target: float
    original: float
    source: str
    hold_value: float


def _source(plug):
    return cmds.connectionInfo(plug, sourceFromDestination=True) or ""


def _canonical_plug(plug):
    """Resolve aliases and short attribute names before checking duplicates."""
    selection = om.MSelectionList()
    selection.add(plug)
    attr = selection.getPlug(0)

    # This utility intentionally supports scalar, non-array plugs only.
    current = attr
    while True:
        if current.isArray or current.isElement:
            raise ValueError(f"Array attributes are not supported: {plug}")
        if not current.isChild:
            break
        current = current.parent()

    if attr.isCompound:
        raise ValueError(f"Compound attributes are not supported: {plug}")

    node = attr.node()
    if node.hasFn(om.MFn.kDagNode):
        name = om.MFnDagNode(node).fullPathName()
    else:
        name = om.MFnDependencyNode(node).name()

    return name + "." + attr.partialName(useLongNames=True)


def _to_hold_value(attr_type, value):
    """Convert values expressed in Maya UI units to mute.hold units."""
    if attr_type == "doubleAngle":
        return om.MAngle(value, om.MAngle.uiUnit()).asRadians()
    if attr_type == "doubleLinear":
        return om.MDistance(value, om.MDistance.uiUnit()).asCentimeters()
    return value


def _equal(actual, expected):
    return math.isclose(actual, expected, rel_tol=1e-6, abs_tol=1e-6)


def _validate_plugs(targets):
    """Preflight every requested plug before making any scene changes."""
    entries = []
    seen = set()

    for requested, target in targets.items():
        plug = _canonical_plug(str(requested))
        if plug in seen:
            raise ValueError(f"Duplicate attribute: {plug}")
        seen.add(plug)

        attr_type = cmds.getAttr(plug, type=True)
        if attr_type not in _SCALAR_TYPES:
            raise ValueError(f"Unsupported attribute type: {plug} ({attr_type})")

        if not isinstance(target, (int, float)) or not math.isfinite(target):
            raise ValueError(f"Expected a finite scalar value: {plug}")
        if attr_type in _INTEGER_TYPES and int(target) != target:
            raise ValueError(f"Expected an integer value: {plug}")
        if attr_type == "bool" and target not in (0, 1):
            raise ValueError(f"Expected a boolean value: {plug}")

        if cmds.getAttr(plug, lock=True):
            raise ValueError(f"Locked attribute: {plug}")

        src = _source(plug)
        if src:
            node = src.rsplit(".", 1)[0]
            if cmds.nodeType(node) not in _TIME_CURVES:
                raise ValueError(f"Unsupported source: {plug} <- {src}")
            if cmds.mute(plug, query=True):
                raise ValueError(f"Already muted: {plug}")
        elif not cmds.getAttr(plug, settable=True):
            raise ValueError(f"Attribute is not settable: {plug}")

        entries.append(_Entry(
            plug=plug,
            target=target,
            original=cmds.getAttr(plug),
            source=src,
            hold_value=_to_hold_value(attr_type, target),
        ))

    return entries


def _mute_nodes():
    return set(cmds.ls(type="mute") or [])


def _direct_mute(plug):
    src = _source(plug)
    if src:
        node = src.rsplit(".", 1)[0]
        if cmds.nodeType(node) == "mute":
            return node
    return None


class RestoreError(RuntimeError):
    """One or more temporary changes could not be restored."""


@contextmanager
def temporary_values(targets):
    """Apply {plug: reference_value} temporarily, then restore on exit.

    Values use Maya's current UI units. Supports unlocked scalar attributes
    with no incoming connection or a direct time-based animation curve.
    Existing mutes, animation layers and other drivers are rejected.

    The caller chooses the attributes and reference values and owns the
    undo chunk (if needed). The body must not change the supplied plugs'
    connections, delete their nodes, or change scene units. This context
    does not manage time, selection, or unrelated changes made by the body.
    """
    entries = _validate_plugs(targets)
    if not entries:
        yield
        return

    original_mutes = _mute_nodes()
    auto_key = cmds.autoKeyframe(query=True, state=True)
    animated = [entry for entry in entries if entry.source]
    attempted = []
    static = []
    owned_mutes = set()

    try:
        cmds.autoKeyframe(state=False)

        if animated:
            # Record all attempts before the command in case it partially fails.
            attempted.extend(animated)
            cmds.mute([entry.plug for entry in animated])

        for entry in animated:
            node = _direct_mute(entry.plug)
            if not node or node in original_mutes:
                raise RuntimeError(f"Expected a new mute node: {entry.plug}")
            owned_mutes.add(node)
            cmds.setAttr(node + ".hold", entry.hold_value)

        for entry in entries:
            if not entry.source:
                static.append(entry)
                cmds.setAttr(entry.plug, entry.target)

        for entry in entries:
            if not _equal(cmds.getAttr(entry.plug), entry.target):
                raise RuntimeError(f"Temporary value not reached: {entry.plug}")

        yield

    finally:
        errors = []

        for entry in reversed(static):
            try:
                if _source(entry.plug):
                    raise RuntimeError("Unexpected incoming connection")
                cmds.setAttr(entry.plug, entry.original)
                if not _equal(cmds.getAttr(entry.plug), entry.original):
                    raise RuntimeError("Original value not restored")
            except Exception as exc:
                errors.append(f"{entry.plug}: {exc}")

        for entry in reversed(attempted):
            try:
                node = _direct_mute(entry.plug)
                if node and node not in original_mutes:
                    owned_mutes.add(node)
                    cmds.mute(entry.plug, disable=True)
                if _source(entry.plug) != entry.source:
                    raise RuntimeError("Original connection not restored")
            except Exception as exc:
                errors.append(f"{entry.plug}: {exc}")

        try:
            remaining = owned_mutes & _mute_nodes()
            if remaining:
                errors.append(f"Remaining mute nodes: {sorted(remaining)}")
        except Exception as exc:
            errors.append(f"Checking mute nodes: {exc}")

        try:
            cmds.autoKeyframe(state=auto_key)
        except Exception as exc:
            errors.append(f"Auto Key: {exc}")

        if errors:
            # Python retains the original body/setup exception as context.
            raise RestoreError("Failed to restore temporary values:\n" + "\n".join(errors))


def get_default_values(plugs):
    """Return scalar attribute defaults as a plug-to-value mapping."""

    values = {}

    for requested in plugs:
        plug = _canonical_plug(str(requested))

        attr_type = cmds.getAttr(plug, type=True)

        if attr_type not in _SCALAR_TYPES:
            raise ValueError(
                f"Unsupported attribute type: {plug}"
            )

        node, attr = plug.rsplit(".", 1)

        defaults = cmds.attributeQuery(
            attr,
            node=node,
            listDefault=True
        )

        if defaults is None or len(defaults) != 1:
            raise ValueError(
                f"Scalar default value not found: {plug}"
            )

        values[plug] = defaults[0]

    return values


def _get_unique_node(node):
    matches = cmds.ls(str(node), long=True) or []

    if len(matches) != 1:
        raise ValueError(
            f"Invalid or ambiguous node: {node}"
        )

    return matches[0]


def _get_pose_member_transform(pose_node, node):
    """Read the stored transformation data for a dagPose member."""

    indices = cmds.getAttr(
        f"{pose_node}.members",
        multiIndices=True
    ) or []

    for index in indices:
        member_plug = f"{pose_node}.members[{index}]"
        source = _source(member_plug)

        if not source:
            continue

        member = source.rsplit(".", 1)[0]

        if node not in (cmds.ls(member, long=True) or []):
            continue

        selection = om.MSelectionList()
        selection.add(
            f"{pose_node}.xformMatrix[{index}]"
        )

        plug = selection.getPlug(0)

        data = om.MFnMatrixData(
            plug.asMObject()
        )

        if not data.isTransformation():
            raise ValueError(
                f"Raw transformation data unavailable: {node}"
            )

        return data.transformation()

    raise ValueError(
        f"Node is not a dagPose member: {node}"
    )


def get_dag_pose_values(pose_node, nodes):
    """Return stored local TRS in current Maya UI units without restoring the pose.

    The caller selects the reference dagPose and its members. The members'
    reference coordinate systems (including jointOrient and rotateOrder)
    are assumed to be unchanged since the pose was saved.
    """

    pose_node = _get_unique_node(pose_node)

    if cmds.nodeType(pose_node) != "dagPose":
        raise ValueError(
            f"Not a dagPose node: {pose_node}"
        )

    attrs = (
        "tx", "ty", "tz",
        "rx", "ry", "rz",
        "sx", "sy", "sz"
    )

    values = {}

    for requested in nodes:
        node = _get_unique_node(requested)

        tm = _get_pose_member_transform(
            pose_node,
            node
        )

        translate = tm.translation(
            om.MSpace.kTransform
        )

        rotate = tm.rotation()

        rotate.reorderIt(
            cmds.getAttr(node + ".rotateOrder")
        )

        scale = tm.scale(
            om.MSpace.kTransform
        )

        t = tuple(
            om.MDistance(
                value,
                om.MDistance.kCentimeters
            ).asUnits(om.MDistance.uiUnit())
            for value in translate
        )

        r = tuple(
            om.MAngle(
                value,
                om.MAngle.kRadians
            ).asUnits(om.MAngle.uiUnit())
            for value in (
                rotate.x,
                rotate.y,
                rotate.z
            )
        )

        trs = t + r + tuple(scale)

        for attr, value in zip(attrs, trs):
            plug = _canonical_plug(
                f"{node}.{attr}"
            )

            values[plug] = value

    return values
