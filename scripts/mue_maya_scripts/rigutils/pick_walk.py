from maya import cmds

import attribute
import node


def main(nodes=None):
    if  nodes == None:
        nodes = cmds.ls(sl = True)
    parent_controller = nodes[0]
    # 左右キーで選択したいコントローラたち
    child_controllers = nodes[1:]

    parent_controller_tag = parent_controller + "_tag"
    node.create("controller", parent_controller_tag)
    cmds.connectAttr(parent_controller + ".message", parent_controller_tag + ".controllerObject")

    i = 0
    for child_controller in child_controllers:
        child_controller_tag = child_controller + "_tag"
        if not child_controller_tag in cmds.ls():
            child_controller_tag = node.create("controller", child_controller_tag)
            cmds.connectAttr(child_controller + ".message", child_controller_tag + ".controllerObject")
        else:
            pass
        cmds.connectAttr(child_controller_tag + ".parent", parent_controller_tag + f".children[{i}]")
        cmds.connectAttr(parent_controller_tag + ".prepopulate", child_controller_tag + ".prepopulate")
        i += 1