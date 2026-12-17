import maya.cmds as cmds

from .. import control_shape


def _get_selected_shapes():
    selection = cmds.ls(
        selection=True, objectsOnly=True, long=True
    ) or []

    if not selection:
        raise ValueError("Select controls or NURBS curve shapes.")

    shapes = []

    for node in selection:
        node_type = cmds.nodeType(node)

        if node_type == "nurbsCurve":
            node_shapes = [node]
        elif node_type in ("transform", "joint"):
            node_shapes = cmds.listRelatives(
                node,
                shapes=True,
                noIntermediate=True,
                type="nurbsCurve",
                fullPath=True,
            ) or []
        else:
            node_shapes = []

        if not node_shapes:
            raise ValueError(f"{node}: No NURBS curve shape found.")

        shapes.extend(node_shapes)

    return list(dict.fromkeys(shapes))


def main():
    try:
        shapes = _get_selected_shapes()
        selected_shapes = set(shapes)
        targets = set()

        # Validate the entire selection before modifying any CVs.
        for shape in shapes:
            target, _, _ = control_shape.get_mirror_opposite_side_data(shape)

            if target in selected_shapes:
                raise ValueError(
                    f"{shape}: Both sides of the mirror pair are selected."
                )

            if target in targets:
                raise ValueError(f"{target}: Multiple mirror sources found.")

            targets.add(target)

    except (ValueError, RuntimeError) as exc:
        cmds.warning(str(exc))
        return

    cmds.undoInfo(openChunk=True, chunkName="MUE Control Shape Mirror")
    try:
        for shape in shapes:
            control_shape.mirror_opposite_side(shape)
    finally:
        cmds.undoInfo(closeChunk=True)
