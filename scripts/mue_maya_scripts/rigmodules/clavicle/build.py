from maya import cmds

import mue_maya_scripts.riggimmicks.aim as mue_aim
from . import controls as mue_clavicle_ctrls


def main(target_root, target_end, target_parent):
    ctrl_root, ctrl_end = mue_clavicle_ctrls.create(target_root, target_end, target_parent)
    mue_aim.build(ctrl_root, ctrl_end, target_root, target_parent)