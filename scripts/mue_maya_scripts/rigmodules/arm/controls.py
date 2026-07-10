from maya import cmds

import cymel.main as cm

from mue_maya_scripts.utils import joint_chain
import mue_maya_scripts.utils.transform as mue_transform
import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.control_shape as mue_ctrl_shape


def create_fk(target_root, target_mid, target_end, target_parent):
    ctrl_root_fk_name = target_root.name() + "_fk_ctrl"
    ctrl_mid_fk_name = target_mid.name() + "_fk_ctrl"
    ctrl_end_fk_name = target_end.name() + "_fk_ctrl"

    fk_ctrl_name_ls = [ctrl_root_fk_name, ctrl_mid_fk_name, ctrl_end_fk_name]
    target_limb = [target_root, target_mid, target_end]
    return mue_ctrl.create_controller_chain(fk_ctrl_name_ls, target_limb, target_parent)


def apply_curves_to_fk(ctrl_root, ctrl_mid, ctrl_end, primary_axis="POSITIVE_X"):
    scale_multiplier = 0.8 * 1/2
    
    dist_up = mue_transform.get_distance(ctrl_root, ctrl_mid)
    scale_value = dist_up * scale_multiplier
    mue_ctrl_shape.apply_to_control(ctrl_root, "octagon", (scale_value, scale_value, scale_value), False)

    dist_lw = mue_transform.get_distance(ctrl_mid, ctrl_end)
    scale_value = dist_lw * scale_multiplier
    mue_ctrl_shape.apply_to_control(ctrl_mid, "octagon", (scale_value, scale_value, scale_value), False)
    
    mue_ctrl_shape.apply_to_control(ctrl_end, "octagon", (scale_value, scale_value, scale_value), False)
    

def create_ik(target_root, target_mid, target_end, target_parent):
    target_pv = cm.O(cmds.createNode("transform"))
    target_pv_pos = joint_chain.calculate_pole_vector_position(target_root, target_mid, target_end)
    cmds.xform(
        target_pv,
        ws=True,
        t=(target_pv_pos.x, target_pv_pos.y, target_pv_pos.z)
    )
    ctrl_root_ik_name = target_root.name() + "_ik_ctrl"
    ctrl_mid_ik_name = target_mid.name() + "_ik_ctrl"

    limb_value = "arm"
    end_parts = "hand"
    ctrl_end_ik_eff_name = target_end.name().replace(end_parts, limb_value) + "_eff_ik_ctrl"    # pos
    ctrl_end_ik_name = target_end.name() + "_ik_ctrl"    # scale and rot
    ctrl_pv_ik_name = target_end.name().replace(end_parts, limb_value) + "_pv_ik_ctrl"    # pos
    ctrl_root_ik = mue_ctrl.Control.createNode(ctrl_root_ik_name, target_root, target_parent)
    ctrl_mid_ik = mue_ctrl.Control.createNode(ctrl_mid_ik_name, target_mid, target_mid)
    # TODO: ctrl_chain だがbuild_controller_chain を実行していない。limb_end のコントローラは特殊だから、
    #       別関数、またはクラスで定義するか？
    #       なぜctrl_chain じゃなくて個別で作っているか説明できる？
    ctrl_ik_eff = mue_ctrl.Control.createNode(ctrl_end_ik_eff_name, target_end, target_parent)
    cmds.xform(ctrl_ik_eff.offset.name(), rotation=(0.0, 0.0, 0.0), worldSpace=True)
    ctrl_ik_end = mue_ctrl.Control.createNode(ctrl_end_ik_name, target_end, ctrl_ik_eff)
    # TODO: ctrl_pv の位置を決める関数
    ctrl_ik_pv = mue_ctrl.Control.createNode(ctrl_pv_ik_name, target_pv, target_parent)

    # up vector is positive y
    cmds.delete(target_pv)

    return [ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_end, ctrl_ik_pv]


def apply_curves_to_ik(ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_end, ctrl_ik_pv):
    scale_multiplier = 0.8 * 1/2
    
    dist_up = mue_transform.get_distance(ctrl_root_ik, ctrl_mid_ik)
    scale_value = dist_up * scale_multiplier
    mue_ctrl_shape.apply_to_control(ctrl_root_ik, "cuboid_tall", (scale_value, scale_value, scale_value), False)

    dist_lw = mue_transform.get_distance(ctrl_mid_ik, ctrl_ik_eff)
    scale_value = dist_lw * scale_multiplier
    mue_ctrl_shape.apply_to_control(ctrl_mid_ik, "cuboid_tall", (scale_value, scale_value, scale_value), False)
    
    mue_ctrl_shape.apply_to_control(ctrl_ik_end, "hand", (scale_value, scale_value, scale_value), True)
    mue_ctrl_shape.apply_to_control(ctrl_ik_eff, "ik_effector", (scale_value, scale_value, scale_value), True)

    tz = ctrl_ik_pv.getMatrix(ws=True).asT().z
    epsilon = 1e-6
    if tz > epsilon:
        mue_ctrl_shape.apply_to_control(ctrl_ik_pv, "pole_vector", (scale_value  * 1/2, scale_value * 1/2, -scale_value * 1/2), True)
    else:
        mue_ctrl_shape.apply_to_control(ctrl_ik_pv, "pole_vector", (scale_value  * 1/2, scale_value * 1/2, scale_value * 1/2), True)