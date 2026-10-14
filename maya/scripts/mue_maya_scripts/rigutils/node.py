from maya import cmds

import maya.cmds as cmds



def create(nodeType: str, name: str):
    if cmds.objExists(name):
        return
    # shared=True だとレファレンス先でレファレンス化されない
    return cmds.createNode(nodeType, name=name, skipSelect=True, shared=False)