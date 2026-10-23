import maya.cmds as cmds


def find_control_rig_root(node):
    """親階層からControl Rigのルートを取得する。"""
    node = str(node)

    while node:
        if cmds.attributeQuery(
            "controlRigRoot",
            node=node,
            exists=True,
        ):
            return node

        parents = cmds.listRelatives(
            node,
            parent=True,
            fullPath=True,
        ) or []

        node = parents[0] if parents else None

    raise ValueError("Control Rig root not found.")


def find_top_parent(node: str):
    current = node
    while True:
        parent = cmds.listRelatives(current, parent=True)
        if not parent:
            return current
        current = parent[0]


def find_parent_with_attr(node: str, attr_name: str):
    parent = cmds.listRelatives(node, parent=True)
    while parent:
        parent = parent[0]
        if cmds.attributeQuery(attr_name, node=parent, exists=True):
            return parent
        parent = cmds.listRelatives(parent, parent=True)
    raise RuntimeError(
        f'No parent of "{node}" has attribute "{attr_name}".'
    )


def find_children_with_attr(joint: str, attr_name: str):
    result = []
    children = cmds.listRelatives(joint, children=True, type="joint") or []
    for child in children:
        if cmds.attributeQuery(attr_name, node=child, exists=True):
            result.append(child)
            continue
        result.extend(find_children_with_attr(child, attr_name))
    return result


def duplicate(top_node, find="_inf", replace="_rig"):
    duplicated_nodes = cmds.duplicate(top_node, renameChildren=True)
    for duplicated_node in duplicated_nodes:
        cmds.rename(duplicated_node, duplicated_node.replace(find + "1", replace))
    return
