import math

import maya.cmds as cmds

from ...dependencies import cymel as cm

from ...constants import PrimaryAxis, SecondaryAxis, XYZ
from ...rigutils import joint_chain
from ...rigutils import naming as mue_naming
from ...rigutils import transform as mue_transform
from ... import control as mue_ctrl
from ... import control_shape as ctrl_shape


def create_fk(
    target_root,
    target_mid,
    target_end,
    target_ball,
    target_toe,
    target_parent,
    ball_rotate_axis: XYZ
):
    targets_leg_foot = [target_root, target_mid, target_end]
    ctrls = mue_ctrl.create_controller_chain(targets_leg_foot, "_fk_ctrl", target_parent)
    mue_ball_target = _create_mue_ball_sdk_target(target_ball)

    ball_matrix = mue_ball_target.worldMatrix.get().asRM()
    ball_matrix.setTranslation(
        target_ball.worldMatrix.get().asT()
    )

    ball_ctrl = mue_ctrl.Control.createNode(
        name=target_ball.name() + "_fk_ctrl",
        world_matrix=ball_matrix,
        parent=target_end
    )
    cmds.delete(mue_ball_target)
    ctrls.append(ball_ctrl)
    
    # Foot
    end_ctrl = ctrls[2]
    end_ctrl.addAttr(
        longName="uniformScale",
        type="double",
        keyable=True,
        min=0,
        defaultValue=1)
    end_ctrl.uniformScale.connectTo(end_ctrl.sx)
    end_ctrl.uniformScale.connectTo(end_ctrl.sy)
    end_ctrl.uniformScale.connectTo(end_ctrl.sz)
    end_ctrl.t.lock()
    end_ctrl.tx.setKeyable(False)
    end_ctrl.ty.setKeyable(False)
    end_ctrl.tz.setKeyable(False)
    end_ctrl.s.lock()
    end_ctrl.sx.setKeyable(False)
    end_ctrl.sy.setKeyable(False)
    end_ctrl.sz.setKeyable(False)
    end_ctrl.v.setKeyable(False)
    # Ball
    ball_ctrl = ctrls[-1]
    ball_ctrl.t.lock()
    ball_ctrl.tx.setKeyable(False)
    ball_ctrl.ty.setKeyable(False)
    ball_ctrl.tz.setKeyable(False)

    ball_ctrl.plug("rx").lock()
    ball_ctrl.plug("rz").lock()
    ball_ctrl.rx.setKeyable(False)
    ball_ctrl.rz.setKeyable(False)

    ctrl_fk_root = ctrls[0]
    ctrl_fk_root.addAttr(longName="moduleTarget", type="string", keyable=True)
    for ctrl in ctrls[1:]:
        cmds.addAttr(ctrl, longName="moduleTarget", proxy=ctrl_fk_root.name() + ".moduleTarget")
    ctrl_fk_root.plug("moduleTarget").set(target_ball)
    return ctrls

def apply_curves_to_fk(ctrl_root, ctrl_mid, ctrl_end, ctrl_ball, control_shape_name):
    scale_multiplier = 0.8 * 1/2
    
    dist_up = mue_transform.get_distance(ctrl_root, ctrl_mid)
    scale_value = dist_up * scale_multiplier
    ctrl_shape.apply_to_control(ctrl_root, control_shape_name, (scale_value, scale_value, scale_value))

    dist_lw = mue_transform.get_distance(ctrl_mid, ctrl_end)
    scale_value = dist_lw * scale_multiplier
    ctrl_shape.apply_to_control(ctrl_mid, control_shape_name, (scale_value, scale_value, scale_value))
    ctrl_shape.apply_to_control(ctrl_end, control_shape_name, (scale_value, scale_value, scale_value))
    ctrl_shape.apply_to_control(ctrl_ball, control_shape_name, (scale_value * 1/2, scale_value * 1/2, scale_value * 1/2))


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

    #--------------------------------------------------------------------------------------------
    # effector control
    #--------------------------------------------------------------------------------------------
    ctrl_ik_eff = mue_ctrl.Control.createNode(
        name=module_name + "_eff_ik_ctrl",
        world_matrix=cm.M.makeT(target_end.worldMatrix.get().asT()),
        parent=target_parent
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
        name=target_end.name() + "_ik_ctrl",
        world_matrix=target_end.worldMatrix.get(),
        parent=ctrl_ik_eff,
        rotate_pivot=True
    )
    ctrl_ik_end.addAttr(longName="uniformScale", type="double", keyable=True, min=0, defaultValue=1)
    ctrl_ik_end.uniformScale.connectTo(ctrl_ik_end.sx)
    ctrl_ik_end.uniformScale.connectTo(ctrl_ik_end.sy)
    ctrl_ik_end.uniformScale.connectTo(ctrl_ik_end.sz)
 
    #--------------------------------------------------------------------------------------------
    # pole vector control
    #--------------------------------------------------------------------------------------------
    target_pv_pos = joint_chain.calculate_pole_vector_position(
        target_root,
        target_mid,
        target_end,
        primary_axis,
        secondary_axis
    )

    ctrl_ik_pv = mue_ctrl.Control.createNode(
        name=module_name + "_pv_ik_ctrl",
        world_matrix=cm.M.makeT(target_pv_pos),
        parent=target_parent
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

def create_sdk_driver_control(target_toe, target_parent):
    if mue_naming.is_left(target_toe.name()):
        name = "left_foot_driver_ctrl"
    elif mue_naming.is_right(target_toe.name()):
        name = "right_foot_driver_ctrl"
    else:
        name = "foot_driver_ctrl"

    sdk_driver_ctrl = mue_ctrl.Control.createNode(
        name=name,
        world_matrix=cm.M.makeT(target_toe.worldMatrix.get().asT()),
        parent=target_parent
    )

    sdk_driver_ctrl.addAttr(longName="ballRoll", attributeType="double", keyable=True, defaultValue=0, minValue=-1, maxValue=1)
    sdk_driver_ctrl.addAttr(longName="toeRoll", attributeType="double", keyable=True, defaultValue=0, minValue=-1, maxValue=0)
    sdk_driver_ctrl.addAttr(longName="heelRoll", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    sdk_driver_ctrl.addAttr(longName="editSDK", attributeType="bool", keyable=False, defaultValue=0)
    cmds.setAttr(sdk_driver_ctrl.editSDK.name(), e=True, channelBox=True)
    
    # Lock and hide unused attrs.
    sdk_driver_ctrl.t.lock()
    sdk_driver_ctrl.r.lock()
    sdk_driver_ctrl.s.lock()

    sdk_driver_ctrl.tx.setKeyable(False)
    sdk_driver_ctrl.ty.setKeyable(False)
    sdk_driver_ctrl.tz.setKeyable(False)

    sdk_driver_ctrl.rx.setKeyable(False)
    sdk_driver_ctrl.ry.setKeyable(False)
    sdk_driver_ctrl.rz.setKeyable(False)

    sdk_driver_ctrl.sx.setKeyable(False)
    sdk_driver_ctrl.sy.setKeyable(False)
    sdk_driver_ctrl.sz.setKeyable(False)
    
    return sdk_driver_ctrl


def create_ik_foot_sdk(
    target_ball,
    target_toe,
    target_heel,
    ctrl_foot,
    module_name
):
    """
    multMatrix で使用するから順番重要

    子階層から順に

    return [ctrl_ball, ctrl_toe, ctrl_heel]
    
    """
    mue_toe_target = _create_mue_ball_target(
        target_ball=target_ball,
        target_toe=target_toe)

    #---------------------------------------------------------------------
    # Heel
    #---------------------------------------------------------------------
    # reverse foot のコントロール階層は、separated なので、
    # control chain で作れない。    
    heel_matrix = mue_toe_target.worldMatrix.get().asRM()
    heel_matrix.setTranslation(target_heel.worldMatrix.get().asT())

    ctrl_heel = mue_ctrl.Control.createNode(
        name=module_name + "_heel_sdk_ik_ctrl",
        world_matrix=heel_matrix,
        parent=ctrl_foot
    )

    #---------------------------------------------------------------------
    # Toe
    #---------------------------------------------------------------------
    toe_matrix = mue_toe_target.worldMatrix.get().asRM()
    toe_matrix.setTranslation(target_toe.worldMatrix.get().asT())

    ctrl_toe = mue_ctrl.Control.createNode(
        name=module_name + "_toe_sdk_ik_ctrl",
        world_matrix=toe_matrix,
        parent=ctrl_heel
    )
    #---------------------------------------------------------------------
    # Ball
    #---------------------------------------------------------------------
    mue_ball_target = _create_mue_ball_sdk_target(target_ball)

    ball_matrix = mue_ball_target.worldMatrix.get().asRM()
    ball_matrix.setTranslation(
        target_ball.worldMatrix.get().asT()
    )

    ctrl_ball = mue_ctrl.Control.createNode(
        name=target_ball.name() + "_sdk_ik_ctrl",
        world_matrix=ball_matrix,
        parent=ctrl_toe
    )

    cmds.delete(mue_ball_target)

    for ctrl in [ctrl_ball, ctrl_toe, ctrl_heel]:
        ctrl.v.setKeyable(False)
        ctrl.t.lock()
        ctrl.tx.setKeyable(False)
        ctrl.ty.setKeyable(False)
        ctrl.tz.setKeyable(False)
        ctrl.s.lock()
        ctrl.sx.setKeyable(False)
        ctrl.sy.setKeyable(False)
        ctrl.sz.setKeyable(False)
    
    cmds.delete(mue_toe_target)
    return ctrl_ball, ctrl_toe, ctrl_heel


def _create_mue_ball_sdk_target(target_ball):
    """Ball のX軸を維持し、Z軸をWorld Y方向へ向けたJointを生成する。"""
    target = cm.O(
        cmds.createNode(
            "joint",
            name=target_ball.name() + "_sdk_mue"
        )
    )

    cmds.matchTransform(
        target,
        target_ball,
        position=True,
        rotation=True
    )

    y_axis = mue_transform.get_world_axis(target, XYZ.Y)
    z_axis = mue_transform.get_world_axis(target, XYZ.Z)

    angle_x = math.atan2(-y_axis.y, z_axis.y)

    if math.hypot(y_axis.y, z_axis.y) > 1e-8:
        cmds.rotate(
            f"{math.degrees(angle_x)}deg",
            0,
            0,
            target.name(),
            relative=True,
            objectSpace=True
        )

    return target


def _create_mue_ball_target(target_ball, target_toe):
    """mue に都合の良い軸をもつジョイントを生成する。

    Args:
        target_ball (_type_): _description_
        target_toe (_type_): _description_

    Returns:
        _type_: _description_
    """
    target_ball_mue = cm.O(cmds.createNode("joint", name=target_toe.name() + "_mue"))
    cmds.matchTransform(target_ball_mue, target_ball, position=True, rotation=False)
    _aim_x_at_target_on_xz_plane(target_ball_mue, target_toe)
    return target_ball_mue

def _aim_x_at_target_on_xz_plane(node, target):
    node_pos = node.getTranslation(ws=True)
    target_pos = target.getTranslation(ws=True)

    direction = target_pos - node_pos

    if abs(direction.x) < 1e-8 and abs(direction.z) < 1e-8:
        return

    angle_y = math.atan2(-direction.z, direction.x)

    node.r.set((math.radians(-90), angle_y, 0.0))

def create_ik_ball(target_ball):
    ball_ctrl = mue_ctrl.Control.createNode(
        name=target_ball.name() + "_ik_ctrl",
        world_matrix=target_ball.worldMatrix.get(),
        parent=target_ball
    )
    ball_ctrl.t.lock()
    ball_ctrl.tx.setKeyable(False)
    ball_ctrl.ty.setKeyable(False)
    ball_ctrl.tz.setKeyable(False)
    ball_ctrl.r.lock()
    ball_ctrl.rx.setKeyable(False)
    ball_ctrl.ry.setKeyable(False)
    ball_ctrl.rz.setKeyable(False)
    return ball_ctrl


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


def apply_curves_to_ik_foot_sdk(ctrl_ball, ctrl_toe, ctrl_heel):
    scale_multiplier = 0.25
    
    dist_up = mue_transform.get_distance(ctrl_ball, ctrl_toe)
    scale_value = dist_up * scale_multiplier
    ctrl_shape.apply_to_control(ctrl_ball, "cube", (scale_value, scale_value, scale_value), sdk=True)
    ctrl_shape.apply_to_control(ctrl_toe, "cube", (scale_value, scale_value, scale_value), sdk=True)
    ctrl_shape.apply_to_control(ctrl_heel, "cube", (scale_value, scale_value, scale_value), sdk=True)

    
def apply_curves_to_ik_sdk_driver(sdk_driver_ctrl, ctrl_ik_ball):
    offset = mue_transform.get_distance(sdk_driver_ctrl, ctrl_ik_ball)
    ctrl_shape.apply_to_control(sdk_driver_ctrl, "square_y", scale=(1, 1, 2), offset=[0, 0, offset])

def apply_curves_to_ik_ball(ctrl_ik_ball, ctrl_ik_toe):
    scale_multiplier = 0.5
    dist_up = mue_transform.get_distance(ctrl_ik_ball, ctrl_ik_toe)
    scale_value = dist_up * scale_multiplier
    ctrl_shape.apply_to_control(ctrl_ik_ball, "square", (scale_value, scale_value, scale_value))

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
    
    ctrl_ik_end.s.lock()

    ctrl_ik_end.sx.setKeyable(False)
    ctrl_ik_end.sy.setKeyable(False)
    ctrl_ik_end.sz.setKeyable(False)
    

def lock_unused_attr_pole_vector(ctrl_ik_pv):
    ctrl_ik_pv.r.lock()
    ctrl_ik_pv.s.lock()
    
    ctrl_ik_pv.rx.setKeyable(False)
    ctrl_ik_pv.ry.setKeyable(False)
    ctrl_ik_pv.rz.setKeyable(False)

    ctrl_ik_pv.sx.setKeyable(False)
    ctrl_ik_pv.sy.setKeyable(False)
    ctrl_ik_pv.sz.setKeyable(False)
