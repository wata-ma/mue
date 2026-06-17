import math

from maya import cmds
import cymel.main as cm

import mue_maya_scripts.riggimmicks.control as mue_ctrl
import mue_maya_scripts.riggimmicks.catmullRomSpline4Points as mue_spline

import importlib
importlib.reload(mue_spline)

#def build(joints, seg0_jnt_num, seg1_jnt_num, ctrl_parent, settings_grp):
def build(targets, seg0_jnt_num, seg1_jnt_num, ctrl_parent, settings_grp):
    mue_spline.build(targets, seg0_jnt_num, seg1_jnt_num, ctrl_parent, settings_grp)