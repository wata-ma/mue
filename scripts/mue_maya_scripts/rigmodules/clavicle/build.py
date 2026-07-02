from maya import cmds
import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.rigmodules.control_shape as mue_ctrl_shape_module

import mue_maya_scripts.riggimmicks.aim as mue_aim
import mue_maya_scripts.riggimmicks.fkSDKChain as mue_fk_sdk_chain

import importlib
importlib.reload(mue_aim)
importlib.reload(mue_fk_sdk_chain)


def main(target_root, target_end, target_parent):
    ctrl_root = mue_ctrl.Control.createNode(target_root.name() + "_ctrl", target_root, target_parent)
    ctrl_root.addAttr(longName="twist", attributeType="double", defaultValue=0.0, keyable=True)
    ctrl_end = mue_ctrl.Control.createNode(target_root.name() + "_end_ctrl", target_end, target_parent)
    cmds.matchTransform(ctrl_end.offset, target_root, rotation=True)
    cmds.makeIdentity(ctrl_end.offset, apply=True)
    ctrl_end.addAttr(longName="twist", attributeType="double", defaultValue=0.0, keyable=True)
    mue_aim.build(ctrl_root, ctrl_end, target_root, target_parent)
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_root, "root", "clavicle")
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_end, "end", "clavicle")