from maya import cmds


def isTransform(node):
    type = [
        "joint",
        "transform"
    ]
    if cmds.nodeType(node) in type:
        return True
    return False


def listChildren(dagNode: str) -> list:
    children =  cmds.listRelatives(dagNode, children=True)
    if not children:
        return []
    return children


def listParents(dagNode):
    """node.vtx[1]の親は、nodeShape
    """
    parents = cmds.listRelatives(dagNode, parent=True)
    if parents is None:
        return []
    return parents