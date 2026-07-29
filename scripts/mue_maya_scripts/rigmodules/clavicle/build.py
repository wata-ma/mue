from maya import cmds

import mue_maya_scripts.riggimmicks.aim as mue_aim
from . import controls as mue_clavicle_ctrls


def main(target_root, target_end, target_parent, naming):
    ctrl_root, ctrl_end = mue_clavicle_ctrls.create(target_root, target_end, target_parent)
    mue_clavicle_ctrls.apply_curves(ctrl_root, ctrl_end, naming)
    cmds.matchTransform(ctrl_end.offset, target_root, rotation=True)
    cmds.makeIdentity(ctrl_end.offset, apply=True)
    ctrl_end.addAttr(longName="twist", attributeType="double", defaultValue=0.0, keyable=True)
    mue_aim.build(ctrl_root, ctrl_end, target_root, target_parent, ctrl_end.twist)