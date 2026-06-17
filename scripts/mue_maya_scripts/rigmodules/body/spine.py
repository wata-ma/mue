import mue_maya_scripts.riggimmicks.catmullRomSpline4Points as mue_spline


def build(targets, seg0_jnt_num, seg1_jnt_num, ctrl_parent, settings_grp_name: str):
    mue_spline.build(targets, seg0_jnt_num, seg1_jnt_num, ctrl_parent, settings_grp_name)