import mue_maya_scripts.utils.transform as mue_transform
import mue_maya_scripts.riggimmicks.control as mue_ctrl

import mue_maya_scripts.riggimmicks.aim as mue_aim
import mue_maya_scripts.riggimmicks.fkChain as mue_fk_chain
import mue_maya_scripts.riggimmicks.fkSDKChain as mue_fk_sdk_chain

import importlib
importlib.reload(mue_aim)
importlib.reload(mue_fk_sdk_chain)


def build(target_root, target_end, target_parent):
    ctrl_root = mue_ctrl.Control.createNode(target_root.name() + "_ctrl", target_root, target_parent)
    ctrl_root.addAttr(longName="twist", attributeType="double", defaultValue=0.0, keyable=True)
    ctrl_end = mue_ctrl.Control.createNode(target_end.name() + "_ctrl", target_end, target_parent)
    mue_aim.build(ctrl_root, ctrl_end, target_root, target_parent)