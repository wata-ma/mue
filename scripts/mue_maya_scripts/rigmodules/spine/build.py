import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.rigmodules.control_shape as mue_ctrl_shape_module
import mue_maya_scripts.riggimmicks.catmullRomSpline4Points as mue_spline


def main(targets, seg0_jnt_num, seg1_jnt_num, ctrl_parent, settings_grp_name: str):
    """
    settings_grp はctrl_parent と同じ位置でなければならない。
    
    コントロールの配置:
        
        =========================================

        jnt_num = 4
        seg0_jnt_num = 2
        seg1_jnt_num = 2
        のとき、
                        joint_chain    controls
                            o             *
        seg0_end            o             *
        seg1_end            o             *
        seg2_end            o             *

        =========================================

        jnt_num = 9
        seg0_jnt_num = 3
        seg1_jnt_num = 4
        のとき、
                        joint_chain    controls
                            jnt0           *
                            jnt1
        seg0_end            jnt2           *
                            jnt3
                            jnt4
        seg1_end            jnt5           *
                            jnt6
                            jnt7
        seg2_end            jnt8           *
    
        =========================================
    
    """
    seg0_joints = targets[1:seg0_jnt_num]
    seg1_joints = targets[seg0_jnt_num:seg0_jnt_num + seg1_jnt_num -1]
    seg2_joints = targets[seg0_jnt_num + seg1_jnt_num -1:]

    target_seg0_end = seg0_joints[-1]
    target_seg1_end = seg1_joints[-1]
    target_seg2_end = seg2_joints[-1]

    ctrl_root = mue_ctrl.Control.createNode(targets[0].name() + "_ctrl", targets[0], ctrl_parent)
    ctrl_mid_up = mue_ctrl.Control.createNode(target_seg0_end.name() + "_ctrl", target_seg0_end, ctrl_parent)
    ctrl_mid_lw = mue_ctrl.Control.createNode(target_seg1_end.name() + "_ctrl", target_seg1_end, ctrl_parent)
    ctrl_end = mue_ctrl.Control.createNode(target_seg2_end.name() + "_ctrl", target_seg2_end, ctrl_parent)

    mue_spline.build(
        targets[0],
        ctrl_root,
        ctrl_mid_up,
        ctrl_mid_lw,
        ctrl_end,
        seg0_joints,
        seg1_joints,
        seg2_joints,
        ctrl_parent,
        settings_grp_name)
    
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_root, "spine", "spine")
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_mid_up, "spine", "spine")
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_mid_lw, "spine", "spine")
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_end, "spine", "spine")