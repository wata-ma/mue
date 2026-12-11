import traceback

import maya.cmds as cmds
from maya.api import OpenMaya as om

from .. import control as mue_control
from ..rigutils import attribute, matrix


ATTR_NAME_ROT = "spaceSwitchRotate"
ATTR_NAME_POS = "spaceSwitchTranslate"


def _long_name(node):
    name = node.name() if hasattr(node, "name") else str(node)
    matches = cmds.ls(name, long=True) or []
    if len(matches) != 1:
        raise ValueError(f"Expected one node: {name}")
    return matches[0]


def _destination(control):
    name = _long_name(control)
    if not cmds.attributeQuery("mueControlTag", node=name, exists=True):
        raise ValueError(f"{name}: Select a MUE Control with a dst joint.")
    parents = cmds.listRelatives(name, parent=True, fullPath=True) or []
    if len(parents) != 1 or cmds.nodeType(parents[0]) != "joint":
        raise ValueError(f"{name}: dst joint not found.")
    return parents[0]


def _channels(attr_name):
    if attr_name == ATTR_NAME_POS:
        return (("translate", "outputTranslate", "outTranslate"),)
    if attr_name == ATTR_NAME_ROT:
        return (("rotate", "outputRotate", "outRotate"),
                ("scale", "outputScale", "outScale"))
    raise ValueError(f"Unknown space switch: {attr_name}")


def _get_space_label(node):
    return _long_name(node).rsplit("|", 1)[-1].rsplit(":", 1)[-1]


def _labels(spaces):
    labels = ["defaultSpace"] + [_get_space_label(node) for node in spaces]
    if len(labels) != len(set(labels)):
        raise ValueError("Duplicate space labels. Rename the space controls first.")
    return labels


def _validate_spaces(control, space_controls, default_index):
    dst = _destination(control)
    spaces = [_long_name(node) for node in space_controls]
    for node in spaces:
        if not mue_control.is_mue_control(node):
            raise ValueError(f"{node}: Not a MUE control.")
        if node == dst or node.startswith(dst + "|"):
            raise ValueError(f"{node}: Space cannot be the control or a descendant of its dst.")
    _labels(spaces)
    if not 0 <= default_index <= len(spaces):
        raise ValueError("Invalid default space index.")
    return dst, spaces


def _source(plug):
    return cmds.connectionInfo(plug, sourceFromDestination=True) or None


def _source_node(plug, node_type, output):
    source = _source(plug)
    if not source:
        raise ValueError(f"Missing connection: {plug}")
    node, attr = source.split(".", 1)
    if cmds.nodeType(node) != node_type or attr != output:
        raise ValueError(f"Unexpected connection: {source} -> {plug}")
    return _long_name(node)


def get_choice_node(control, attr_name):
    _channels(attr_name)
    plug = _long_name(control) + "." + attr_name
    if not cmds.objExists(plug):
        return None
    choices = cmds.listConnections(plug, source=False, destination=True,
                                   type="mue_choiceTransform") or []
    choices = list(dict.fromkeys(choices))
    if len(choices) != 1 or not cmds.isConnected(plug, choices[0] + ".selector"):
        raise ValueError(f"{plug}: Expected one choiceTransform selector.")
    return choices[0]


def _get_entries(control, attr_name):
    """Read legacy and new networks without requiring extra metadata."""
    choice = get_choice_node(control, attr_name)
    if choice is None:
        return []
    plug = _long_name(control) + "." + attr_name
    labels = cmds.addAttr(plug, query=True, enumName=True).split(":")
    if not labels or labels[0] != "defaultSpace" or any("=" in x for x in labels):
        raise ValueError(f"{plug}: Unsupported enum layout.")
    channels = _channels(attr_name)
    expected = set(range(1, len(labels)))
    for array, _, _ in channels:
        indices = set(cmds.getAttr(f"{choice}.{array}", multiIndices=True) or [])
        if indices - {0} != expected:
            raise ValueError(f"{choice}.{array}: Enum and array indices do not match.")
    result = []
    for index in range(1, len(labels)):
        dms = [_source_node(f"{choice}.{array}[{index}]", "decomposeMatrix", output)
               for array, output, _ in channels]
        if len(set(dms)) != 1:
            raise ValueError(f"{choice}[{index}]: Unexpected decomposition network.")
        dm = dms[0]
        mm = _source_node(dm + ".inputMatrix", "multMatrix", "matrixSum")
        source = _source(mm + ".matrixIn[1]")
        if not source:
            raise ValueError(f"{mm}: Space control is disconnected.")
        node, attr = source.split(".", 1)
        if attr not in ("worldMatrix", "worldMatrix[0]"):
            raise ValueError(f"{mm}: Unexpected space matrix input.")
        space = _long_name(node)
        result.append((space, mm, dm))
    if len({entry[0] for entry in result}) != len(result):
        raise ValueError(f"{plug}: Duplicate space controls.")
    return result


def get_spaces(control, attr_name):
    """Return space controls in enum order, excluding defaultSpace."""
    return [entry[0] for entry in _get_entries(control, attr_name)]


def get_default_index(control, attr_name):
    return int(cmds.addAttr(_long_name(control) + "." + attr_name,
                            query=True, defaultValue=True))


def build_space_switch_rotation_scale(control: mue_control.Control,
                                      space_controls: list,
                                      default_index=0, keyable=True):
    _build(control, space_controls, ATTR_NAME_ROT, default_index, keyable)


def build_space_switch_translation(control: mue_control.Control,
                                   space_controls, default_index=0):
    _build(control, space_controls, ATTR_NAME_POS, default_index, True)


def _validate_build(control, spaces, attr_name):
    dst = _destination(control)
    name = _long_name(control)
    if cmds.objExists(name + "." + attr_name):
        raise ValueError(f"{name}.{attr_name} already exists.")
    for channel, _, _ in _channels(attr_name):
        for axis in "XYZ":
            plug = dst + "." + channel + axis
            if _source(plug) or cmds.getAttr(plug, lock=True):
                raise ValueError(f"{plug}: Already driven or locked.")
    if not spaces:
        raise ValueError("Add at least one space control.")


def _build(control, space_controls, attr_name, default_index, keyable):
    dst, spaces = _validate_spaces(control, space_controls, default_index)
    _validate_build(control, spaces, attr_name)
    name = _long_name(control)
    cmds.addAttr(name, attributeType="enum", enumName=":".join(_labels(spaces)),
                 longName=attr_name, keyable=keyable, defaultValue=default_index)
    choice = cmds.createNode("mue_choiceTransform")
    plug = name + "." + attr_name
    cmds.connectAttr(plug, choice + ".selector")
    inverse = _create_joint_orient_inverse(dst) if attr_name == ATTR_NAME_ROT else None
    for index, space in enumerate(spaces, 1):
        # Keep the original build-time offset calculation.
        offset = matrix.offset_matrix(dst, space)
        mm, dm = _create_space(dst, space, offset, inverse)
        _connect_space(choice, attr_name, index, dm)
    for channel, _, output in _channels(attr_name):
        attribute.connect_attr_xyz(choice + "." + output, dst + "." + channel)
    cmds.setAttr(plug, default_index)


def _create_joint_orient_inverse(dst):
    compose = cmds.createNode("composeMatrix")
    inverse = cmds.createNode("inverseMatrix")
    cmds.setAttr(compose + ".inputRotate", *cmds.getAttr(dst + ".jointOrient")[0])
    cmds.connectAttr(compose + ".outputMatrix", inverse + ".inputMatrix")
    return inverse


def _create_space(dst, space, offset, inverse=None):
    mm = cmds.createNode("multMatrix")
    dm = cmds.createNode("decomposeMatrix")
    if isinstance(offset, tuple):
        cmds.setAttr(mm + ".matrixIn[0]", *offset, type="matrix")
    else:
        cmds.setAttr(mm + ".matrixIn[0]", offset, type="matrix")
    cmds.connectAttr(space + ".worldMatrix[0]", mm + ".matrixIn[1]")
    cmds.connectAttr(dst + ".parentInverseMatrix[0]", mm + ".matrixIn[2]")
    if inverse:
        cmds.connectAttr(inverse + ".outputMatrix", mm + ".matrixIn[3]")
    cmds.connectAttr(mm + ".matrixSum", dm + ".inputMatrix")
    return mm, dm


def _connect_space(choice, attr_name, index, dm):
    for array, output, _ in _channels(attr_name):
        cmds.connectAttr(dm + "." + output, f"{choice}.{array}[{index}]")


def _validate_update(control, spaces, attr_name, default_index):
    dst, spaces = _validate_spaces(control, spaces, default_index)
    choice = get_choice_node(control, attr_name)
    if choice is None:
        _validate_build(control, spaces, attr_name)
        return dst, spaces, None, []
    old = _get_entries(control, attr_name)
    name = _long_name(control)
    plug = name + "." + attr_name
    old_spaces = [entry[0] for entry in old]
    labels_changed = cmds.addAttr(plug, q=True, enumName=True) != ":".join(_labels(spaces))
    if spaces != old_spaces or labels_changed:
        if _source(plug) or cmds.keyframe(plug, query=True, keyframeCount=True):
            raise ValueError(f"{plug}: Animated or externally driven. Cannot edit spaces.")
        if cmds.getAttr(plug, lock=True):
            raise ValueError(f"{plug}: Locked.")
        # Validate existing selector before mutating the network.
        current = int(cmds.getAttr(plug))
        if not 0 <= current <= len(old_spaces):
            raise ValueError(f"{plug}: Invalid current space index.")
    return dst, spaces, choice, old


def validate_space_switch(control, space_controls, attr_name, default_index=0):
    """Preflight only. UI calls this for both tabs before editing either."""
    _validate_update(control, space_controls, attr_name, default_index)


def _matrix(plug):
    values = cmds.getAttr(plug)
    if len(values) == 1 and isinstance(values[0], (tuple, list)):
        values = values[0]
    return om.MMatrix(values)


def _delete_unused(node):
    if node and cmds.objExists(node) and not cmds.listConnections(
            node, source=False, destination=True):
        cmds.delete(node)
        return True
    return False


def _delete_space(mm, dm, attr_name):
    inverse_nodes = []
    compose_nodes = []

    # 削除前に上流ノードを取得する。
    if attr_name == ATTR_NAME_ROT and cmds.objExists(mm):
        inverse_nodes = cmds.listConnections(
            mm,
            source=True,
            destination=False,
            type="inverseMatrix",
        ) or []

        for inverse in inverse_nodes:
            if not cmds.objExists(inverse):
                continue

            compose_nodes.extend(
                cmds.listConnections(
                    inverse,
                    source=True,
                    destination=False,
                    type="composeMatrix",
                ) or []
            )

    # 下流から順に削除する。
    _delete_unused(dm)
    _delete_unused(mm)

    for inverse in set(inverse_nodes):
        _delete_unused(inverse)

    for compose in set(compose_nodes):
        _delete_unused(compose)


def update_space_switch(control, space_controls, attr_name, default_index=0):
    """Build or edit. Preserve all retained space offset matrices and the choice node.

    Structural edits require an unanimated selector. The caller owns the undo chunk.
    """
    dst, spaces, choice, old = _validate_update(
        control, space_controls, attr_name, default_index)
    if choice is None:
        _build(control, spaces, attr_name, default_index, True)
        return

    plug = _long_name(control) + "." + attr_name
    old_spaces = [entry[0] for entry in old]
    new_enum = ":".join(_labels(spaces))
    old_enum = cmds.addAttr(plug, q=True, enumName=True)
    old_default = get_default_index(control, attr_name)
    if spaces == old_spaces and old_enum == new_enum:
        if old_default != default_index:
            cmds.addAttr(plug, edit=True, defaultValue=default_index)
        return

    current = int(cmds.getAttr(plug))
    active = old_spaces[current - 1] if current else None
    new_current = spaces.index(active) + 1 if active in spaces else 0
    old_by_space = {space: (mm, dm) for space, mm, dm in old}
    added = [space for space in spaces if space not in old_by_space]

    # Capture new offsets BEFORE changing selector, array connections or enum.
    # A new space is aligned to the dst's current world pose, not the ctrl's
    # animated local SRT. Existing offsets are never recalculated.
    offsets = {}
    if added:
        dst_world = _matrix(dst + ".worldMatrix[0]")
        for space in added:
            driver_world = _matrix(space + ".worldMatrix[0]")
            if driver_world.isSingular():
                raise ValueError(f"{space}: Singular world matrix.")
            offsets[space] = tuple(dst_world * driver_world.inverse())

    # Create new inputs before removing old ones. Use a shared JO inverse for
    # newly created rotation/scale branches, retaining all old branches as-is.
    if added:
        inverse = _create_joint_orient_inverse(dst) if attr_name == ATTR_NAME_ROT else None
        for space in added:
            old_by_space[space] = _create_space(dst, space, offsets[space], inverse)

    if spaces != old_spaces:
        for index in range(1, len(old_spaces) + 1):
            for array, _, _ in _channels(attr_name):
                cmds.removeMultiInstance(f"{choice}.{array}[{index}]", b=True)
        for index, space in enumerate(spaces, 1):
            _connect_space(choice, attr_name, index, old_by_space[space][1])

    # Set a valid value/default before shrinking the enum.
    cmds.setAttr(plug, 0)
    if old_default != 0:
        cmds.addAttr(plug, edit=True, defaultValue=0)
    cmds.addAttr(plug, edit=True, enumName=new_enum)
    cmds.addAttr(plug, edit=True, defaultValue=default_index)
    cmds.setAttr(plug, new_current)

    for space, mm, dm in old:
        if space not in spaces:
            _delete_space(mm, dm, attr_name)