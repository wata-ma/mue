"""Display management for postprocess SDK controls."""

import maya.cmds as cmds
from maya.api import OpenMaya as om

from ...dependencies import cymel as cm
from ... import control, control_shape


SDK_GROUP_TAG = "sdkGrp"
ROOT_ATTR = "sdkRoot"
CONTROLS_ATTR = "sdkControlsGroup"
VIS_CONTROL_ATTR = "sdkVisControl"
VISIBILITY_ATTR = "sdkVisibility"

# Single-stroke letters, independent of installed fonts.
LETTER_STROKES = (
    ((0.6, 1), (0, 1), (0, 0.5), (0.6, 0.5), (0.6, 0), (0, 0)),
    ((0.85, 0), (0.85, 1), (1.25, 1), (1.45, 0.8),
     (1.45, 0.2), (1.25, 0), (0.85, 0)),
    ((1.7, 0), (1.7, 1)),
    ((2.3, 1), (1.7, 0.5), (2.3, 0)),
)


def _long_name(node):
    matches = cmds.ls(str(node), long=True) or []
    if len(matches) != 1:
        raise ValueError(f"Expected a unique node: {node}")
    return matches[0]


def _get_root(node):
    root = _long_name(node)
    if cmds.nodeType(root) != "joint":
        raise ValueError(f"Expected a skeleton joint: {root}")

    while True:
        parents = cmds.listRelatives(
            root, parent=True, type="joint", fullPath=True
        ) or []
        if not parents:
            return root
        root = parents[0]


def _message_source(node, attr):
    if not cmds.attributeQuery(attr, node=node, exists=True):
        return None
    sources = cmds.listConnections(
        f"{node}.{attr}", source=True, destination=False
    ) or []
    return _long_name(sources[0]) if sources else None


def _link(source, target, attr):
    if not cmds.attributeQuery(attr, node=target, exists=True):
        cmds.addAttr(target, longName=attr, attributeType="message", hidden=True)
    cmds.connectAttr(f"{source}.message", f"{target}.{attr}")


def _create_transform(name, parent=None):
    kwargs = {"name": name, "skipSelect": True}
    if parent is not None:
        kwargs["parent"] = parent
    node = cmds.createNode("transform", **kwargs)
    if parent is not None:
        node = parent + "|" + node.rsplit("|", 1)[-1]
    return _long_name(node)


def _direct_spaces(group):
    return cmds.listRelatives(
        group, children=True, type="joint", fullPath=True
    ) or []


def _legacy_roots(group):
    """Identify old SDK spaces from their existing matrix inputs."""
    roots = set()
    for space in _direct_spaces(group):
        nodes = cmds.listConnections(
            space + ".translateX", source=True, destination=False,
            type="decomposeMatrix", skipConversionNodes=True
        ) or []
        if len(nodes) != 1:
            roots.add(None)
            continue
        sources = cmds.listConnections(
            nodes[0] + ".inputMatrix", source=True, destination=False,
            type="joint"
        ) or []
        roots.add(_get_root(sources[0]) if len(sources) == 1 else None)
    return roots


def _find_group(root, existing_control=None):
    groups = [
        node for node in cmds.ls(type="transform", long=True) or []
        if cmds.attributeQuery(SDK_GROUP_TAG, node=node, exists=True)
    ]
    if existing_control is not None:
        path = _long_name(existing_control)
        groups = [g for g in groups if path.startswith(g + "|")]
        if len(groups) != 1:
            raise ValueError(f"Cannot identify SDK group for {path}")

    matches = []
    for group in groups:
        owner = _message_source(group, ROOT_ATTR)
        if owner is not None:
            if owner == root:
                matches.append(group)
            continue
        roots = _legacy_roots(group)
        if root in roots:
            if roots != {root}:
                raise ValueError(f"SDK group contains mixed skeletons: {group}")
            matches.append(group)

    if len(matches) > 1 or (existing_control is not None and not matches):
        raise ValueError(f"Cannot identify a unique SDK group for {root}")
    return matches[0] if matches else None


def _lock_transform(node, visibility=False):
    attrs = ["tx", "ty", "tz", "rx", "ry", "rz", "sx", "sy", "sz"]
    if visibility:
        attrs.append("v")
    for attr in attrs:
        cmds.setAttr(
            f"{node}.{attr}", keyable=False, channelBox=False, lock=True
        )


def _follow_root(ctrl, root, sdk_group):
    # Keep the SDK container independent of the skeleton transform.
    # Only the display control follows the skeleton root.
    mm = cmds.createNode("multMatrix", name="sdk_vis_ctrl_local_mm", skipSelect=True)
    dm = cmds.createNode("decomposeMatrix", name="sdk_vis_ctrl_local_dm", skipSelect=True)
    cmds.connectAttr(root + ".worldMatrix[0]", mm + ".matrixIn[0]")
    cmds.connectAttr(sdk_group + ".worldInverseMatrix[0]", mm + ".matrixIn[1]")
    cmds.connectAttr(mm + ".matrixSum", dm + ".inputMatrix")
    for source, target in (
        ("outputTranslate", "translate"),
        ("outputRotate", "rotate"),
        ("outputScale", "scale"),
        ("outputShear", "shear"),
    ):
        cmds.connectAttr(f"{dm}.{source}", f"{ctrl}.{target}")


def _create_letter_shapes(ctrl, root):
    # Layout once, in the build pose; subsequent root motion moves the label.
    joints = cmds.ls(root, dag=True, type="joint", long=True) or []
    positions = [
        cmds.xform(j, query=True, worldSpace=True, translation=True)
        for j in joints
    ]
    xs = [p[0] for p in positions]
    is_y_up = cmds.upAxis(query=True, axis=True) == "y"
    up = 1 if is_y_up else 2
    depth = 2 if is_y_up else 1
    heights = [p[up] for p in positions]
    extent = max(max(xs) - min(xs), max(heights) - min(heights), 1.0)
    size = extent * 0.055
    margin = extent * 0.08
    root_pos = cmds.xform(root, query=True, worldSpace=True, translation=True)
    inverse = om.MMatrix(cmds.getAttr(ctrl + ".worldInverseMatrix[0]"))

    for index, stroke in enumerate(LETTER_STROKES, 1):
        points = []
        for x, y in stroke:
            position = [0.0, 0.0, 0.0]
            position[0] = max(xs) + margin + x * size
            position[up] = min(heights) + margin + y * size
            position[depth] = root_pos[depth]
            local = om.MPoint(*position) * inverse
            points.append((local.x, local.y, local.z))

        curve = cmds.curve(degree=1, point=points)
        shape = cmds.listRelatives(curve, shapes=True, fullPath=True)[0]
        shape = cmds.parent(shape, ctrl, shape=True, relative=True)[0]
        shape = cmds.rename(shape, ctrl.rsplit("|", 1)[-1] + f"Shape{index}")
        control_shape.set_shapes_color(control_shape.OverrideColor.LIGHT_BLUE, cm.O(shape))
        cmds.delete(curve)


def _create_visibility_control(group, controls, root, visible):
    ctrl = _create_transform("sdk_vis_ctrl", parent=group)
    _follow_root(ctrl, root, group)
    _create_letter_shapes(ctrl, root)
    cmds.addAttr(
        ctrl, longName=VISIBILITY_ATTR, niceName="SDK Visibility",
        attributeType="bool", defaultValue=False, keyable=False,
        category=control.NO_RESET_CATEGORY
    )
    plug = f"{ctrl}.{VISIBILITY_ATTR}"
    cmds.setAttr(plug, channelBox=True)
    cmds.setAttr(plug, bool(visible))
    cmds.connectAttr(plug, controls + ".visibility")
    _link(ctrl, group, VIS_CONTROL_ATTR)
    _lock_transform(ctrl, visibility=True)
    for attr in ("shearXY", "shearXZ", "shearYZ"):
        cmds.setAttr(f"{ctrl}.{attr}", keyable=False, channelBox=False, lock=True)
    return ctrl


def get_or_create_sdk_group(node, existing_control=None):
    """Return the SDK spaces container for the given skeleton.

    The top-level sdk group remains visible. Its child sdk_controls owns
    visibility of all SDK spaces, leaving sdk_vis_ctrl always accessible.
    """
    root = _get_root(node)
    group = _find_group(root, existing_control)

    if group is None:
        group = _create_transform("sdk")
        cmds.addAttr(group, longName=SDK_GROUP_TAG, attributeType="message", hidden=True)
        _link(root, group, ROOT_ATTR)
        _lock_transform(group)
        visible = False
        spaces = []
    else:
        controls = _message_source(group, CONTROLS_ATTR)
        ctrl = _message_source(group, VIS_CONTROL_ATTR)
        if controls is not None or ctrl is not None:
            if (
                controls is None or ctrl is None
                or controls.rsplit("|", 1)[0] != group
                or ctrl.rsplit("|", 1)[0] != group
                or not cmds.isConnected(
                    f"{ctrl}.{VISIBILITY_ATTR}", controls + ".visibility"
                )
            ):
                raise ValueError(f"Incomplete SDK visibility setup: {group}")
            if existing_control is not None and not _long_name(existing_control).startswith(controls + "|"):
                raise ValueError(f"SDK control is outside its controls group: {existing_control}")
            return cm.O(controls)

        if not cmds.getAttr(group + ".visibility", settable=True):
            raise ValueError(f"SDK group visibility is not editable: {group}")
        visible = cmds.getAttr(group + ".visibility")
        spaces = _direct_spaces(group)
        if _message_source(group, ROOT_ATTR) is None:
            _link(root, group, ROOT_ATTR)

    controls = _create_transform("sdk_controls", parent=group)
    _lock_transform(controls)
    _link(controls, group, CONTROLS_ATTR)

    # The new container is identity. Relative reparenting preserves the
    # connected local TRS of old spaces (and therefore their world matrices).
    for space in spaces:
        cmds.parent(space, controls, relative=True)

    _create_visibility_control(group, controls, root, visible)
    cmds.setAttr(group + ".visibility", True)
    return cm.O(controls)
