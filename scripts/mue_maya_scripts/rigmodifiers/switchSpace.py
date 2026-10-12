from maya import cmds
from .. rigutils import node
from .. rigutils import attribute
from .. rigutils import matrix

def switch_R_space(target_ctrl: str, default_space: str, space_ctrls, zero_node: str, default_value=0, keyable=True):
    # TODO コントローラにネームスペースがあると、enum_name がバグる。
    target_parent = cmds.listRelatives(target_ctrl, parent=True)[0]
    
    attr_name = "spaceSwitchRotate"
    enum_name = ":".join([default_space] + space_ctrls)
    cmds.addAttr(target_ctrl, attributeType="enum", enumName=enum_name, longName=attr_name, keyable=keyable, defaultValue=default_value)
    
    choice = "choice_" + target_ctrl + "_r_localized_spaces"
    node.create("mue_choiceTransform", choice)
    cmds.connectAttr(target_ctrl + f".{attr_name}", choice + ".selector")
    
    cmds.connectAttr(zero_node + ".rotate", choice + ".rotate[0]")
    cmds.setAttr(choice + ".scale[0].scaleX", 1)
    cmds.setAttr(choice + ".scale[0].scaleY", 1)
    cmds.setAttr(choice + ".scale[0].scaleZ", 1)
    cm = cmds.createNode("composeMatrix")
    im = cmds.createNode("inverseMatrix")
    
    cmds.setAttr(cm + ".inputRotate", *cmds.getAttr(target_parent + ".jointOrient")[0])
    cmds.connectAttr(cm + ".outputMatrix", im + ".inputMatrix")
    
    for index, space_ctrl in enumerate(space_ctrls, start=1):
        mm = "localize_" + target_ctrl + "_r_in_" + space_ctrl
        cmds.createNode("multMatrix", name=mm)
        offset_mat = matrix.offset_matrix(target_parent, space_ctrl)
        cmds.setAttr(mm + ".matrixIn[0]", offset_mat, type="matrix")
        cmds.connectAttr(space_ctrl + ".worldMatrix", mm + ".matrixIn[1]")
        cmds.connectAttr(target_parent + ".parentInverseMatrix", mm + ".matrixIn[2]")
        dm = cmds.createNode("decomposeMatrix")
        cmds.connectAttr(mm + ".matrixSum", dm + ".inputMatrix")
        cmds.connectAttr(dm + ".outputRotate", choice + f".rotate[{index}]")
        cmds.connectAttr(im + ".outputMatrix", mm + ".matrixIn[3]")
    attribute.connect_attr_xyz(choice + ".outRotate", target_parent + ".rotate")
    attribute.connect_attr_xyz(choice + ".outScale", target_parent + ".scale")
    
def switch_T_space(target_ctrl, default_space, space_ctrls, default_value=0):
    target_parent = cmds.listRelatives(target_ctrl, parent=True)[0]
    attr_name = "spaceSwitchTranslate"
    enum_name = ":".join([default_space] + space_ctrls)
    cmds.addAttr(target_ctrl, attributeType="enum", enumName=enum_name, longName=attr_name, keyable=True, defaultValue=default_value)
    choice = "choice_" + target_ctrl + "_t_localized_spaces"
    node.create("mue_choiceTransform", choice)
    cmds.connectAttr(target_ctrl + f".{attr_name}", choice + ".selector")
    cmds.setAttr(choice + ".translate[0].translateX", cmds.getAttr(target_parent + ".translateX"))
    cmds.setAttr(choice + ".translate[0].translateY", cmds.getAttr(target_parent + ".translateY"))
    cmds.setAttr(choice + ".translate[0].translateZ", cmds.getAttr(target_parent + ".translateZ"))  
    for index, space_ctrl in enumerate(space_ctrls, start=1):
        cons_node = "localize_" + target_ctrl + "_t_in_" + space_ctrl
        cmds.createNode("multMatrix", name=cons_node)
        offset_mat = matrix.offset_matrix(target_parent, space_ctrl)
        cmds.setAttr(cons_node + ".matrixIn[0]", offset_mat, type="matrix")
        cmds.connectAttr(space_ctrl + ".worldMatrix", cons_node + ".matrixIn[1]")
        cmds.connectAttr(target_parent + ".parentInverseMatrix", cons_node + ".matrixIn[2]")
        dm = cmds.createNode("decomposeMatrix")
        cmds.connectAttr(cons_node + ".matrixSum", dm + ".inputMatrix")
        cmds.connectAttr(dm + ".outputTranslate", choice + f".translate[{index}]")
    attribute.connect_attr_xyz(choice + ".outTranslate", target_parent + ".translate")  
    
def switch_space(target_ctrl, default_space, space_ctrls, zero_node, default_value: int):
    target_parent = cmds.listRelatives(target_ctrl, parent=True)[0]

    attr_name = "spaceSwitch"
    enum_name = ":".join([default_space] + space_ctrls)
    cmds.addAttr(target_ctrl, attributeType="enum", enumName=enum_name, longName=attr_name, keyable=True, defaultValue=default_value)
    
    choice_R = "choice_" + target_ctrl + "_R_localized_spaces"
    node.create("mue_choiceTransform", choice_R)
    cmds.connectAttr(target_ctrl + f".{attr_name}", choice_R + ".selector")
    
    choice_T = "choice_" + target_ctrl + "_T_localized_spaces"
    node.create("mue_choiceTransform", choice_T)
    cmds.connectAttr(target_ctrl + f".{attr_name}", choice_T + ".selector")
    
    cmds.setAttr(choice_R + ".scale[0].scaleX", 1)
    cmds.setAttr(choice_R + ".scale[0].scaleY", 1)
    cmds.setAttr(choice_R + ".scale[0].scaleZ", 1)
    cmds.connectAttr(zero_node + ".rotate", choice_R + ".rotate[0]")

    cmds.setAttr(choice_T + ".translate[0].translateX", cmds.getAttr(target_parent + ".translateX"))
    cmds.setAttr(choice_T + ".translate[0].translateY", cmds.getAttr(target_parent + ".translateY"))
    cmds.setAttr(choice_T + ".translate[0].translateZ", cmds.getAttr(target_parent + ".translateZ"))

    cm = cmds.createNode("composeMatrix")
    im = cmds.createNode("inverseMatrix")
    
    cmds.setAttr(cm + ".inputRotate", *cmds.getAttr(target_parent + ".jointOrient")[0])
    cmds.connectAttr(cm + ".outputMatrix", im + ".inputMatrix")
    
    for index, space_ctrl in enumerate(space_ctrls, start=1):
        mm = "localize_R_" + target_ctrl + "_in_" + space_ctrl
        cmds.createNode("multMatrix", name=mm)

        offset_mat = matrix.offset_matrix(target_parent, space_ctrl)
        cmds.setAttr(mm + ".matrixIn[0]", offset_mat, type="matrix")
        cmds.connectAttr(space_ctrl + ".worldMatrix", mm + ".matrixIn[1]")
        cmds.connectAttr(target_parent + ".parentInverseMatrix", mm + ".matrixIn[2]")
        dm = cmds.createNode("decomposeMatrix")
        cmds.connectAttr(mm + ".matrixSum", dm + ".inputMatrix")
        
        cmds.connectAttr(dm + ".outputRotate", choice_R + f".rotate[{index}]")
        cmds.connectAttr(im + ".outputMatrix", mm + ".matrixIn[3]")
        
    for index, space_ctrl in enumerate(space_ctrls, start=1):
            mm = "localize_T_" + target_ctrl + "_in_" + space_ctrl
            cmds.createNode("multMatrix", name=mm)

            offset_mat = matrix.offset_matrix(target_parent, space_ctrl)
            cmds.setAttr(mm + ".matrixIn[0]", offset_mat, type="matrix")
            cmds.connectAttr(space_ctrl + ".worldMatrix", mm + ".matrixIn[1]")
            cmds.connectAttr(target_parent + ".parentInverseMatrix", mm + ".matrixIn[2]")
            dm = cmds.createNode("decomposeMatrix")
            cmds.connectAttr(mm + ".matrixSum", dm + ".inputMatrix")
            
            cmds.connectAttr(dm + ".outputTranslate", choice_T + f".translate[{index}]")
            
    attribute.connect_attr_xyz(choice_R + ".outRotate", target_parent + ".rotate")
    attribute.connect_attr_xyz(choice_T + ".outTranslate", target_parent + ".translate")