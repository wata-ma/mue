from maya import cmds

import maya.cmds as cmds
from collections import defaultdict


def find_duplicate_names(node_type=None):
    """
    シーン内の同名ノードを探す

    Args:
        node_type (str or None):
            "transform" などを指定するとその型だけ検索

    Returns:
        dict:
            {
                "ctrl": [
                    "|grp1|ctrl",
                    "|grp2|ctrl"
                ],
                ...
            }
    """

    kwargs = {
        "long": True,
    }

    if node_type:
        kwargs["type"] = node_type

    long_names = cmds.ls(**kwargs)

    result = defaultdict(list)

    for long_name in long_names:
        short_name = long_name.split("|")[-1]
        result[short_name].append(long_name)
                
    duplicates = {
        name: paths
        for name, paths in result.items()
        if len(paths) > 1
    }

    if duplicates:
        for name, paths in duplicates.items():
            print(name)
            for p in paths:
                print("   ", p)

    return duplicates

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


def is_helper_joint(node):
    return cmds.attributeQuery("helperJoint", node=node, exists=True)