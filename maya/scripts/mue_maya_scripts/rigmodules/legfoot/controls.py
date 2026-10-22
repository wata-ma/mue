import math

from maya import cmds
from maya.api import OpenMaya as om


from mue_maya_scripts.dependencies import cymel as cm


from mue_maya_scripts.constants import PrimaryAxis, SecondaryAxis
from mue_maya_scripts.rigutils import joint_chain
import mue_maya_scripts.rigutils.transform as mue_transform
import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.control_shape as ctrl_shape



def create_fk(
    target_root,
    target_mid,
    target_end,

    
    target_parent):
    targets_leg_foot = [target_root, target_mid, target_end]
    ctrls = mue_ctrl.create_controller_chain(targets_leg_foot, "_fk_ctrl", target_parent)
    # Foot
    end_ctrl = ctrls[2]
    end_ctrl.addAttr(
        longName="uniformScale",
        type="double",
        keyable=True,
        min=0,
        defaultValue=1)
    end_ctrl.t.lock()
    end_ctrl.tx.setKeyable(False)
    end_ctrl.ty.setKeyable(False)
    end_ctrl.tz.setKeyable(False)
    return ctrls

def apply_curves_to_fk(ctrl_root, ctrl_mid, ctrl_end, control_shape_name):
    scale_multiplier = 0.8 * 1/2
    
    dist_up = mue_transform.get_distance(ctrl_root, ctrl_mid)
    scale_value = dist_up * scale_multiplier
    ctrl_shape.apply_to_control(ctrl_root, control_shape_name, (scale_value, scale_value, scale_value))

    dist_lw = mue_transform.get_distance(ctrl_mid, ctrl_end)
    scale_value = dist_lw * scale_multiplier
    ctrl_shape.apply_to_control(ctrl_mid, control_shape_name, (scale_value, scale_value, scale_value))
    ctrl_shape.apply_to_control(ctrl_end, control_shape_name, (scale_value, scale_value, scale_value))


def create_ik(
    target_root,
    target_mid,
    target_end,
    target_parent,
    primary_axis,
    secondary_axis,
    module_name
):
    """
    return [ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_end, ctrl_ik_pv]
    """

    limb_value = "leg"
    parts_end = "foot"
    
    #--------------------------------------------------------------------------------------------
    # root, mid control
    #--------------------------------------------------------------------------------------------
    ctrl_root_ik = mue_ctrl.Control.createNode(
        name=target_root.name() + "_ik_ctrl",
        world_matrix=target_root.worldMatrix.get(),
        parent=target_parent,
        rotated_by_target=True,
        rotation_target=target_root
    )

    ctrl_mid_ik = mue_ctrl.Control.createNode(
        name=target_mid.name() + "_ik_ctrl",
        world_matrix=target_mid.worldMatrix.get(),
        parent=target_mid
    )

    # -------------------------------------------------------------------------
    # Effector Control
    # -------------------------------------------------------------------------
    ctrl_ik_eff = mue_ctrl.Control.createNode(
        name=module_name + "_eff_ik_ctrl",
        world_matrix=cm.M.makeT(target_end.worldMatrix.get().asT()),
        parent=target_parent,
    )
        
    #----------------
    # dummy space
    #----------------
    ctrl_root_dummy = cmds.createNode("joint", name=ctrl_ik_eff.name() + "_dummy")
    cmds.matchTransform(ctrl_root_dummy, target_root)
    cmds.makeIdentity(ctrl_root_dummy, apply=True)
    cmds.parent(ctrl_root_dummy, target_parent)

    # ctrl_parent_dummy はctrl_parent と同じ位置、ctrl_root_dummy の子
    ctrl_parent_dummy = cmds.createNode("joint", name=ctrl_ik_eff.name() + "_parent_dummy")
    cmds.matchTransform(ctrl_parent_dummy, target_parent)
    cmds.parent(ctrl_parent_dummy, ctrl_root_dummy)
    cmds.parent(ctrl_ik_eff.offset, ctrl_parent_dummy)

    cmds.xform(ctrl_ik_eff.offset.name(), rotation=(0.0, 0.0, 0.0), worldSpace=True)

    #--------------------------------------------------------------------------------------------
    # foot control
    #--------------------------------------------------------------------------------------------
    ctrl_ik_end = mue_ctrl.Control.createNode(
        target_end.name() + "_ik_ctrl",
        world_matrix=target_end.worldMatrix.get(),
        parent=target_mid
    )
 
    # -------------------------------------------------------------------------
    # Pole Vector Control
    # -------------------------------------------------------------------------
    target_pv_pos = joint_chain.calculate_pole_vector_position(
        target_root,
        target_mid,
        target_end,
        primary_axis,
        secondary_axis,
    )

    ctrl_ik_pv = mue_ctrl.Control.createNode(
        name=module_name + "_pv_ik_ctrl",
        world_matrix=cm.M.makeT(target_pv_pos),
        parent=target_parent,
    )
    #----------------
    # dummy space
    #----------------
    ctrl_root_dummy = cmds.createNode("joint", name=ctrl_ik_pv.name() + "_dummy")
    cmds.matchTransform(ctrl_root_dummy, target_root)
    cmds.makeIdentity(ctrl_root_dummy, apply=True)
    cmds.parent(ctrl_root_dummy, target_parent)

    # ctrl_parent_dummy はctrl_parent と同じ位置、ctrl_root_dummy の子
    ctrl_parent_dummy = cmds.createNode("joint", name=ctrl_ik_pv.name() + "_parent_dummy")
    cmds.matchTransform(ctrl_parent_dummy, target_parent)
    cmds.parent(ctrl_parent_dummy, ctrl_root_dummy)
    cmds.parent(ctrl_ik_pv.offset, ctrl_parent_dummy)

    return [ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_end, ctrl_ik_pv]


def create_ball(target_ball, target_foot):
    return  mue_ctrl.Control.createNode(
        name=target_ball.name() + "_ctrl",
        world_matrix=target_ball.worldMatrix.get(),
        parent=target_foot
    )
    

def apply_curves_to_ik(ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_end, ctrl_ik_pv, target_ball):
    scale_multiplier = 0.8 * 1/2
    
    dist_up = mue_transform.get_distance(ctrl_root_ik, ctrl_mid_ik)
    scale_value = dist_up * scale_multiplier
    ctrl_shape.apply_to_control(ctrl_root_ik, "cuboid_tall", (scale_value, scale_value, scale_value))

    dist_lw = mue_transform.get_distance(ctrl_mid_ik, ctrl_ik_eff)
    scale_value = dist_lw * scale_multiplier
    ctrl_shape.apply_to_control(ctrl_mid_ik, "cuboid_tall", (scale_value, scale_value, scale_value))
    
    ctrl_shape.apply_to_control(ctrl_ik_eff, "ik_effector", (scale_value, scale_value, scale_value))

    tz = ctrl_ik_pv.getMatrix(ws=True).asT().z
    epsilon = 1e-6
    if tz > epsilon:
        ctrl_shape.apply_to_control(ctrl_ik_pv, "pole_vector", (scale_value  * 1/2, scale_value * 1/2, -scale_value * 1/2))
    else:
        ctrl_shape.apply_to_control(ctrl_ik_pv, "pole_vector", (scale_value  * 1/2, scale_value * 1/2, scale_value * 1/2))
    ctrl_shape.apply_to_control(ctrl_ik_end, "square", (scale_value, scale_value, scale_value))


def apply_curves_to_ball(ctrl_ball, ctrl_foot):
    scale_multiplier = 0.5
    dist_up = mue_transform.get_distance(ctrl_ball, ctrl_foot)
    scale_value = dist_up * scale_multiplier
    ctrl_shape.apply_to_control(ctrl_ball, "octagon", (scale_value, scale_value, scale_value))


def limit_transform_mid_fk(
    ctrl_fk_mid,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis,
):
    if secondary_axis in (
        SecondaryAxis.POSITIVE_Y,
        SecondaryAxis.NEGATIVE_Y,
    ):
        rotate_axis = "Z"
        jo = cmds.getAttr(
            ctrl_fk_mid.offset.name() + ".jointOrientZ"
        )

        if secondary_axis == SecondaryAxis.POSITIVE_Y:
            bend_positive = False
        else:
            bend_positive = True

    else:
        rotate_axis = "Y"
        jo = cmds.getAttr(
            ctrl_fk_mid.offset.name() + ".jointOrientY"
        )

        if secondary_axis == SecondaryAxis.POSITIVE_Z:
            bend_positive = True
        else:
            bend_positive = False

    # primary=-X なら bend axis が反転する
    if primary_axis == PrimaryAxis.NEGATIVE_X:
        bend_positive = not bend_positive

    if bend_positive:
        min_value = -jo
        max_value = 180 - jo
    else:
        min_value = -180 - jo
        max_value = -jo

    cmds.transformLimits(
        ctrl_fk_mid,
        **{
            f"rotation{rotate_axis}": [min_value, max_value],
            f"enableRotation{rotate_axis}": [True, True],
        },
    )


def lock_unused_attr_mid_fk(ctrl_fk_mid, secondary_axis: SecondaryAxis):
    ctrl_fk_mid.t.lock()
    ctrl_fk_mid.tx.setKeyable(False)
    ctrl_fk_mid.ty.setKeyable(False)
    ctrl_fk_mid.tz.setKeyable(False)
    ctrl_fk_mid.rx.lock()
    ctrl_fk_mid.rx.setKeyable(False)
    if secondary_axis in (
        SecondaryAxis.POSITIVE_Y,
        SecondaryAxis.NEGATIVE_Y,
    ):
        ctrl_fk_mid.ry.lock()
        ctrl_fk_mid.ry.setKeyable(False)

    elif secondary_axis in (
        SecondaryAxis.POSITIVE_Z,
        SecondaryAxis.NEGATIVE_Z,
    ):
        ctrl_fk_mid.rz.lock()
        ctrl_fk_mid.rz.setKeyable(False)


def lock_unused_attr_root_ik(ctrl_ik_root):
    ctrl_ik_root.r.lock()
    ctrl_ik_root.sx.lock()

    ctrl_ik_root.rx.setKeyable(False)
    ctrl_ik_root.ry.setKeyable(False)
    ctrl_ik_root.rz.setKeyable(False)

    ctrl_ik_root.sx.setKeyable(False)


def lock_unused_attr_mid_ik(ctrl_ik_mid):
    ctrl_ik_mid.t.lock()
    ctrl_ik_mid.r.lock()
    ctrl_ik_mid.sx.lock()

    ctrl_ik_mid.tx.setKeyable(False)
    ctrl_ik_mid.ty.setKeyable(False)
    ctrl_ik_mid.tz.setKeyable(False)
        
    ctrl_ik_mid.rx.setKeyable(False)
    ctrl_ik_mid.ry.setKeyable(False)
    ctrl_ik_mid.rz.setKeyable(False)

    ctrl_ik_mid.sx.setKeyable(False)


def lock_unused_attr_eff_ik(ctrl_ik_eff):
    ctrl_ik_eff.r.lock()
    ctrl_ik_eff.s.lock()

    ctrl_ik_eff.rx.setKeyable(False)
    ctrl_ik_eff.ry.setKeyable(False)
    ctrl_ik_eff.rz.setKeyable(False)

    ctrl_ik_eff.sx.setKeyable(False)
    ctrl_ik_eff.sy.setKeyable(False)
    ctrl_ik_eff.sz.setKeyable(False)


def lock_unused_attr_end_ik(ctrl_ik_end):
    ctrl_ik_end.t.lock()

    ctrl_ik_end.tx.setKeyable(False)
    ctrl_ik_end.ty.setKeyable(False)
    ctrl_ik_end.tz.setKeyable(False)

    

def lock_unused_attr_pole_vector(ctrl_ik_pv):
    ctrl_ik_pv.r.lock()
    ctrl_ik_pv.s.lock()
    
    ctrl_ik_pv.rx.setKeyable(False)
    ctrl_ik_pv.ry.setKeyable(False)
    ctrl_ik_pv.rz.setKeyable(False)

    ctrl_ik_pv.sx.setKeyable(False)
    ctrl_ik_pv.sy.setKeyable(False)
    ctrl_ik_pv.sz.setKeyable(False)
