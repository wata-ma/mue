
from maya import cmds

import cymel.main as cm

import attribute

from WMRig import naming_conventions

def build():
    pass


class NamingSwitchIkFk:
    def __init__(self, fk_root_ctrl):
        self.fk_root_ctrl = fk_root_ctrl
        self.attr_name = "fk"
        self.attr = self.fk_root_ctrl + f".{self.attr_name}"
        

def add_switch_attr(limb_ctrls: list, attr_name):
    proxy_attr_node = cm.CyObject(limb_ctrls[0])
    proxy_attr_node.addAttr(longName=attr_name, type="bool", keyable=True)
    for ctrl in limb_ctrls[1:]:
        cmds.addAttr(ctrl, longName=attr_name, proxy=proxy_attr_node + f".{attr_name}")

    
def switch_ik_fk(selector_attr, limb_ik_joints, limb_fk_joints, limb_rig_joints):
    for ik_jnt, fk_jnt, rig_jnt in zip(limb_ik_joints, limb_fk_joints, limb_rig_joints):
        choice_node = cmds.createNode("wm_choiceTransformAttr")
        cmds.connectAttr(selector_attr, choice_node + ".selector")
        
        cmds.connectAttr(fk_jnt + ".translate", choice_node + ".translate[1]")
        cmds.connectAttr(ik_jnt + ".translate", choice_node + ".translate[0]")
        attribute.connect_attr_xyz(choice_node + ".outTranslate", rig_jnt + ".translate")
        
        cmds.connectAttr(fk_jnt + ".rotate", choice_node + ".rotate[1]")
        cmds.connectAttr(ik_jnt + ".rotate", choice_node + ".rotate[0]")
        attribute.connect_attr_xyz(choice_node + ".outRotate", rig_jnt + ".rotate")
        
        cmds.connectAttr(fk_jnt + ".scale", choice_node + ".scale[1]")
        cmds.connectAttr(ik_jnt + ".scale", choice_node + ".scale[0]")
        attribute.connect_attr_xyz(choice_node + ".outScale", rig_jnt + ".scale")

def switch_ik_fk_controller_vis(selector_attr, fk_up_ctrl: str, ik_ctrl_ls: list):
    # on(1) = ik
    # off(0) = fk
    cmds.connectAttr(selector_attr, fk_up_ctrl + ".visibility")
    rv = cmds.createNode("reverse")
    cmds.connectAttr(selector_attr, rv + ".inputX")
    for ik_ctrl in ik_ctrl_ls:
        cmds.connectAttr(rv + ".outputX", ik_ctrl + ".visibility")