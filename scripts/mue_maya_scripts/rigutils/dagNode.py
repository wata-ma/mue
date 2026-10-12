from maya import cmds


"""階層構造を持つことができるノードのためのモジュール"""



def isBindable(dagNode):
    type = [
        "mesh",
        "nurbsCurve",
        "nurbsSurface"
    ]
    if cmds.nodeType(dagNode) in type:
        return True
    return False


def isTransform(node):
    type = [
        "joint",
        "transform"
    ]
    if cmds.nodeType(node) in type:
        return True
    return False


def listAncestors(dagNode):
    if not listParents(dagNode):
        return []
    parent = listParents(dagNode)[0]
    return [parent] + listAncestors(parent)


def listChildren(dagNode: str) -> list:
    children =  cmds.listRelatives(dagNode, children=True)
    if not children:
        return []
    return children


def listChildrenMatchingSubstring(dagNode, substring):
    children = listChildren(dagNode)
    return [child for child in children if substring in child]


def listParents(dagNode):
    """node.vtx[1]の親は、nodeShape
    """
    parents = cmds.listRelatives(dagNode, parent=True)
    if parents is None:
        return []
    return parents
