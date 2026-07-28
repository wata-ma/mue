from maya import cmds

import cymel.main as cm

from mue_maya_scripts.constants import SecondaryAxis
from mue_maya_scripts.rigutils import joint_chain
import mue_maya_scripts.rigutils.transform as mue_transform
import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.control_shape as mue_ctrl_shape


def create_fk(target_root, target_mid, target_end, target_ball, target_parent):
    ctrl_root_fk_name = target_root.name() + "_fk_ctrl"
    ctrl_mid_fk_name = target_mid.name() + "_fk_ctrl"
    ctrl_end_fk_name = target_end.name() + "_fk_ctrl"
    ctrl_ball_fk_name = target_ball.name() + "_fk_ctrl"
    
    fk_ctrl_name_ls = [ctrl_root_fk_name, ctrl_mid_fk_name, ctrl_end_fk_name, ctrl_ball_fk_name]
    target_leg_foot = [target_root, target_mid, target_end, target_ball]
    return mue_ctrl.create_controller_chain(fk_ctrl_name_ls, target_leg_foot, target_parent)


def apply_curves_to_fk(ctrl_root, ctrl_mid, ctrl_end, ctrl_ball, primary_axis="POSITIVE_X"):
    scale_multiplier = 0.8 * 1/2
    
    dist_up = mue_transform.get_distance(ctrl_root, ctrl_mid)
    scale_value = dist_up * scale_multiplier
    mue_ctrl_shape.apply_to_control(ctrl_root, "octagon", (scale_value, scale_value, scale_value), False)

    dist_lw = mue_transform.get_distance(ctrl_mid, ctrl_end)
    scale_value = dist_lw * scale_multiplier
    mue_ctrl_shape.apply_to_control(ctrl_mid, "octagon", (scale_value, scale_value, scale_value), False)
    mue_ctrl_shape.apply_to_control(ctrl_end, "octagon", (scale_value, scale_value, scale_value), False)
    mue_ctrl_shape.apply_to_control(ctrl_ball, "octagon", (scale_value * 1/2, scale_value * 1/2, scale_value * 1/2), False)


def create_ik(target_root, target_mid, target_end, target_parent):
    """
    return [ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_end, ctrl_ik_pv]
    """

    limb_value = "leg"
    parts_end = "foot"
    
    #--------------------------------------------------------------------------------------------
    # root, mid control
    #--------------------------------------------------------------------------------------------
    # TODO: なぜctrl_chain じゃなくて個別で作っているか説明できる？    
    ctrl_root_ik_name = target_root.name() + "_ik_ctrl"
    ctrl_root_ik = mue_ctrl.Control.createNode(ctrl_root_ik_name, target_root, target_parent)
    ctrl_mid_ik_name = target_mid.name() + "_ik_ctrl"
    ctrl_mid_ik = mue_ctrl.Control.createNode(ctrl_mid_ik_name, target_mid, target_mid)

    #--------------------------------------------------------------------------------------------
    # effector control
    #--------------------------------------------------------------------------------------------

    ctrl_end_ik_eff_name = target_end.name().replace(parts_end, limb_value) + "_eff_ik_ctrl"
    ctrl_ik_eff = mue_ctrl.Control.createNode(ctrl_end_ik_eff_name, target_end, target_parent)
    
    #----------------
    # dummy space
    #----------------
    ctrl_root_dummy = cmds.createNode("joint", name=ctrl_end_ik_eff_name + "_dummy")
    cmds.matchTransform(ctrl_root_dummy, target_root)
    cmds.makeIdentity(ctrl_root_dummy, apply=True)
    cmds.parent(ctrl_root_dummy, target_parent)

    # ctrl_parent_dummy はctrl_parent と同じ位置、ctrl_root_dummy の子
    ctrl_parent_dummy = cmds.createNode("joint", name=ctrl_end_ik_eff_name + "_parent_dummy")
    cmds.matchTransform(ctrl_parent_dummy, target_parent)
    cmds.parent(ctrl_parent_dummy, ctrl_root_dummy)
    cmds.parent(ctrl_ik_eff.offset, ctrl_parent_dummy)

    cmds.xform(ctrl_ik_eff.offset.name(), rotation=(0.0, 0.0, 0.0), worldSpace=True)

    #--------------------------------------------------------------------------------------------
    # foot control
    #--------------------------------------------------------------------------------------------
    ctrl_end_ik_name = target_end.name() + "_ik_ctrl"    # scale and rot
    ctrl_ik_end = mue_ctrl.Control.createNode(ctrl_end_ik_name, target_end, ctrl_ik_eff)
 
    #--------------------------------------------------------------------------------------------
    # pole vector control
    #--------------------------------------------------------------------------------------------
    target_pv = cm.O(cmds.createNode("transform"))
    target_pv_pos = joint_chain.calculate_pole_vector_position(target_root, target_mid, target_end)
    cmds.xform(
        target_pv,
        ws=True,
        t=(target_pv_pos.x, target_pv_pos.y, target_pv_pos.z)
    )
    ctrl_pv_ik_name = target_end.name().replace(parts_end, limb_value) + "_pv_ik_ctrl"    # pos
    ctrl_ik_pv = mue_ctrl.Control.createNode(ctrl_pv_ik_name, target_pv, target_parent)
    cmds.delete(target_pv)
    #----------------
    # dummy space
    #----------------
    ctrl_root_dummy = cmds.createNode("joint", name=ctrl_pv_ik_name + "_dummy")
    cmds.matchTransform(ctrl_root_dummy, target_root)
    cmds.makeIdentity(ctrl_root_dummy, apply=True)
    cmds.parent(ctrl_root_dummy, target_parent)

    # ctrl_parent_dummy はctrl_parent と同じ位置、ctrl_root_dummy の子
    ctrl_parent_dummy = cmds.createNode("joint", name=ctrl_pv_ik_name + "_parent_dummy")
    cmds.matchTransform(ctrl_parent_dummy, target_parent)
    cmds.parent(ctrl_parent_dummy, ctrl_root_dummy)
    cmds.parent(ctrl_ik_pv.offset, ctrl_parent_dummy)

    return [ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_end, ctrl_ik_pv]


def create_ik_foot(target_ball, target_toe, target_heel, ctrl_foot):
    """
    multMatrix で使用するから順番重要

    子階層から順に

    return [ctrl_ball, ctrl_toe, ctrl_heel]
    
    """
    # reverse foot のコントロール階層は、separated なので、
    # control chain で作れない。
    # TODO: inverseScale
    ctrl_heel_name = target_heel.name() + "_ik_ctrl"
    ctrl_heel = mue_ctrl.Control.createNode(ctrl_heel_name, target_heel, ctrl_foot)
    cmds.matchTransform(ctrl_heel.offset, target_ball, position=False, rotation=True)
    cmds.makeIdentity(ctrl_heel.offset, apply=True)

    ctrl_toe_name = target_toe.name() + "_ik_ctrl"
    ctrl_toe = mue_ctrl.Control.createNode(ctrl_toe_name, target_toe, ctrl_heel)
    cmds.matchTransform(ctrl_toe.offset, target_ball, position=False, rotation=True)
    cmds.makeIdentity(ctrl_toe.offset, apply=True)

    ctrl_ball_name = target_ball.name() + "_ik_ctrl"
    ctrl_ball = mue_ctrl.Control.createNode(ctrl_ball_name, target_ball, ctrl_toe)
    
    return ctrl_ball, ctrl_toe, ctrl_heel


def apply_curves_to_ik(ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_end, ctrl_ik_pv, target_ball):
    scale_multiplier = 0.8 * 1/2
    
    dist_up = mue_transform.get_distance(ctrl_root_ik, ctrl_mid_ik)
    scale_value = dist_up * scale_multiplier
    mue_ctrl_shape.apply_to_control(ctrl_root_ik, "cuboid_tall", (scale_value, scale_value, scale_value), False)

    dist_lw = mue_transform.get_distance(ctrl_mid_ik, ctrl_ik_eff)
    scale_value = dist_lw * scale_multiplier
    mue_ctrl_shape.apply_to_control(ctrl_mid_ik, "cuboid_tall", (scale_value, scale_value, scale_value), False)
    
    mue_ctrl_shape.apply_to_control(ctrl_ik_eff, "ik_effector", (scale_value, scale_value, scale_value), False)

    tz = ctrl_ik_pv.getMatrix(ws=True).asT().z
    epsilon = 1e-6
    if tz > epsilon:
        mue_ctrl_shape.apply_to_control(ctrl_ik_pv, "pole_vector", (scale_value  * 1/2, scale_value * 1/2, -scale_value * 1/2))
    else:
        mue_ctrl_shape.apply_to_control(ctrl_ik_pv, "pole_vector", (scale_value  * 1/2, scale_value * 1/2, scale_value * 1/2))
    dist_lw = mue_transform.get_distance(ctrl_ik_eff, target_ball)
    scale_value = dist_lw * scale_multiplier
    mue_ctrl_shape.apply_to_control(ctrl_ik_end, "cuboid_flat", (scale_value, scale_value, scale_value), False)


def apply_curves_to_ik_foot(ctrl_ball, ctrl_toe, ctrl_heal):
    scale_multiplier = 0.25
    
    dist_up = mue_transform.get_distance(ctrl_ball, ctrl_toe)
    scale_value = dist_up * scale_multiplier
    mue_ctrl_shape.apply_to_control(ctrl_ball, "cube", (scale_value, scale_value, scale_value), False)
    mue_ctrl_shape.apply_to_control(ctrl_toe, "cube", (scale_value, scale_value, scale_value), False)
    mue_ctrl_shape.apply_to_control(ctrl_heal, "cube", (scale_value, scale_value, scale_value), False)


def limit_transform_mid_fk(ctrl_fk_mid, secondary_axis: SecondaryAxis):
    jo = cmds.getAttr(ctrl_fk_mid.offset.name() + ".jointOrientY")
    if secondary_axis == SecondaryAxis.POSITIVE_Y:
        min = -jo - 180
        max = -jo
        cmds.transformLimits(ctrl_fk_mid, rotationY = [min, max], enableRotationY = [True, True])
        return
    if secondary_axis == SecondaryAxis.NEGATIVE_Y:
        max = 180 - jo
        min = -jo
        cmds.transformLimits(ctrl_fk_mid, rotationY = [min, max], enableRotationY = [True, True])
        return

    jo = cmds.getAttr(ctrl_fk_mid.offset.name() + ".jointOrientZ")
    if secondary_axis == SecondaryAxis.POSITIVE_Z:
        min = -jo - 180
        max = -jo
        cmds.transformLimits(ctrl_fk_mid, rotationZ = [min, max], enableRotationZ = [True, True])
        return
    if secondary_axis == SecondaryAxis.NEGATIVE_Z:
        print("- z")  
        max = 180 - jo
        min = -jo
        cmds.transformLimits(ctrl_fk_mid, rotationZ = [min, max], enableRotationZ = [True, True])


def lock_unused_attr_mid_fk(ctrl_fk_mid, secondary_axis: SecondaryAxis):
    ctrl_fk_mid.t.lock()
    ctrl_fk_mid.rx.lock()
    if secondary_axis == SecondaryAxis.POSITIVE_Y or secondary_axis == SecondaryAxis.NEGATIVE_Y:
        ctrl_fk_mid.rz.lock()
        return
    if secondary_axis == SecondaryAxis.POSITIVE_Z or secondary_axis == SecondaryAxis.NEGATIVE_Z:
        ctrl_fk_mid.ry.lock()