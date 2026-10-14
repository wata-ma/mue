from maya import cmds


def set_pick_walk_chain(nodes):
    nodes = [str(node) for node in nodes]

    if len(nodes) < 2:
        return

    for parent, child in zip(nodes[:-1], nodes[1:]):
        set_pick_walk(
            [child],
            parent=parent,
            cycle_siblings=False,
        )


def set_pick_walk(nodes, parent=None, cycle_siblings=True):
    nodes = [str(node) for node in nodes]

    if not nodes:
        return

    for node in nodes:
        if not cmds.objExists(node):
            raise ValueError(f"{node}: Node does not exist.")

        _get_or_create_controller_tag(node)

    if parent is None:
        parent_tag = _create_controller_group(nodes)

    else:
        parent = str(parent)

        if not cmds.objExists(parent):
            raise ValueError(f"{parent}: Node does not exist.")

        parent_tag = _get_or_create_controller_tag(parent)

        for node in nodes:
            cmds.controller(
                node,
                parent,
                edit=True,
                parent=True,
            )

    for index, node in enumerate(nodes):
        cmds.controller(
            node,
            edit=True,
            index=index,
        )

    cmds.setAttr(
        parent_tag + ".cycleWalkSibling",
        cycle_siblings,
    )


def _create_controller_group(nodes):
    selection = cmds.ls(
        selection=True,
        long=True,
    ) or []

    controller_tags_before = set(
        cmds.ls(type="controller") or []
    )

    try:
        cmds.select(
            nodes,
            replace=True,
        )

        cmds.controller(
            group=True,
        )

    finally:
        if selection:
            cmds.select(
                selection,
                replace=True,
            )
        else:
            cmds.select(clear=True)

    controller_tags_after = set(
        cmds.ls(type="controller") or []
    )

    created_tags = list(
        controller_tags_after - controller_tags_before
    )

    if len(created_tags) != 1:
        raise RuntimeError(
            "Failed to create controller group."
        )

    return created_tags[0]

def _get_or_create_controller_tag(node):
    controller_tags = cmds.listConnections(
        node + ".message",
        source=False,
        destination=True,
        type="controller",
    ) or []

    if controller_tags:
        return controller_tags[0]

    cmds.controller(node)

    controller_tags = cmds.listConnections(
        node + ".message",
        source=False,
        destination=True,
        type="controller",
    ) or []

    if not controller_tags:
        raise RuntimeError(
            f"{node}: Failed to create controller tag."
        )

    return controller_tags[0]