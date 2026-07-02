from maya import cmds


def create(nodeType: str, name: str):
    if cmds.objExists(name):
        return
    # shared=True だとレファレンス先でレファレンス化されない
    return cmds.createNode(nodeType, name=name, skipSelect=True, shared=False)


def duplicate(node: str, name: str):
    if cmds.objExists(name):
        return
    cmds.duplicate(node, name=name)
    
    
def isDagNode(node: str):
    dagNodeType = frozenset([
        "camera",
        "ikEffector",
        "eimConstraint",
        "ikHandle",
        "joint",
        "locator",
        "mesh",
        "nurbsCurve",
        "nurbsSurface",
        "orientConstraint",
        "poleVectorConstraint",
        "pointConstraint",
        "scaleConstraint",
        "transform"
    ])  # よく使うものだけ。ライトとかは入れていない
    return cmds.nodeType(node) in dagNodeType
