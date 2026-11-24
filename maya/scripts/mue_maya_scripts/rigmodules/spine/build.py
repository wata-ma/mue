import maya.cmds as cmds

from ...dependencies import cymel as cm

from . import controls as spine_controls
from . import settings as spine_settings
from .. import utils as rig_module_utils
from ... import control, control_shape
from ...validator import influence_skeleton as inf_sk_validator
from ...rigutils import joint_chain, hierarchy, rig_skeleton, attribute, naming
from ...riggimmicks import constraint, stretchSplineIk, pick_walk


RIG_MODULE = "spine"

def main(infs, inf_parent):
    inf_root = rig_skeleton.validate_root_built(infs[0])
    inf_sk_validator.validate_ssc(infs, inf_root)
    inf_sk_validator.validate(infs, inf_root)
    targets = rig_skeleton.prepare_rig_joints(infs)
    parent_target = rig_skeleton.get_or_create_rig_joint(inf_parent)

    if naming.is_left(targets[0].name()):
        module_name = "left_" + RIG_MODULE
    elif naming.is_right(targets[0].name()):
        module_name = "right_" + RIG_MODULE
    else:
        module_name = RIG_MODULE

    setup_grp_name = module_name + "_setup_grp"
    setup_grp = cm.O(cmds.createNode("transform", name=setup_grp_name))
    root_rig = hierarchy.find_top_parent(parent_target)
    cmds.parent(setup_grp, root_rig)
    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)
    setup_grp.v.set(False)
    setup_grp.v.setKeyable(False)
    setup_grp.v.setChannelBox(False)
    setup_grp.v.lock(True)

    # ------------------------------------------------------------------
    # Setup ik(Ik chain rot -> Fk ctrl dst rot)
    # ------------------------------------------------------------------
    ik_joint_chain = joint_chain.duplicate(targets, "_ik")
    root_ik_jnt = ik_joint_chain[0]
    end_ik_jnt = ik_joint_chain[-1]
    cmds.parent(root_ik_jnt, setup_grp)
    root_ik_ctrl, end_ik_ctrl = spine_controls.create_ik(
        root_ik_jnt,
        end_ik_jnt,
        parent_target
    )
    curve_root_inf = root_ik_jnt.name().replace("_ik", "_crvInf")
    curve_end_inf = end_ik_jnt.name().replace("_ik", "_crvInf")
    stretchSplineIk.build(
        ik_joint_chain,
        root_ik_ctrl,
        end_ik_ctrl,
        setup_grp,
        curve_root_inf,
        curve_end_inf
    )
    fk_ctrl_chain = control.create_controller_chain(
        targets,
        "_fk_ctrl",
        parent_target
    )
    for ik, ctrl_fk in zip(ik_joint_chain, fk_ctrl_chain):
        ik.rotateX.connectTo(ctrl_fk.dst.rotateX)
        ik.rotateY.connectTo(ctrl_fk.dst.rotateY)
        ik.rotateZ.connectTo(ctrl_fk.dst.rotateZ)
    # ------------------------------------------------------------------
    # Setup fk
    # ------------------------------------------------------------------
    # root
    attr_out_scale_mat_target_parent_ = constraint.attr_out_scale_mat_target_parent(parent_target)
    constraint.constrain_R(fk_ctrl_chain[0], targets[0], attr_out_scale_mat_target_parent_)
    constraint.constrain_T(fk_ctrl_chain[0], targets[0])
    # jnt chain under root
    # Constrain R
    for i,(ctrl_fk, rig) in enumerate(zip(fk_ctrl_chain[1:], targets[1:]), start=1):
        attr_out_scale_mat_target_parent_ = constraint.attr_out_scale_mat_target_parent(targets[i-1])
        constraint.constrain_R(ctrl_fk, rig, attr_out_scale_mat_target_parent_)
    # Constrain S
    for i, (ctrl_fk, rig) in enumerate(zip(fk_ctrl_chain[1:], targets[1:]), start=1):
        parent_driven = targets[i -1]
        parent_driven_s_mat = cm.O(cmds.createNode("composeMatrix"))
        parent_driven.sy.connectTo(parent_driven_s_mat.inputScaleY)
        parent_driven.sz.connectTo(parent_driven_s_mat.inputScaleZ)
        inv_mat = cm.O(cmds.createNode("inverseMatrix"))
        parent_driven_s_mat.outputMatrix.connectTo(inv_mat.inputMatrix)

        mm = cm.O(cmds.createNode("math_MultiplyMatrix"))
        ctrl_fk.matrixSum.connectTo(mm.input1)
        inv_mat.outputMatrix.connectTo(mm.input2)

        dm = cm.O(cmds.createNode("decomposeMatrix"))
        mm.output.connectTo(dm.inputMatrix)
        dm.outputTranslateX.connectTo(rig.tx)
        dm.outputTranslateY.connectTo(rig.ty)
        dm.outputTranslateZ.connectTo(rig.tz)
    # ------------------------------------------------------------------
    # Scale constraint
    # ------------------------------------------------------------------
    for i, (ctrl_fk, jnt_rig, jnt_ik) in enumerate(zip(fk_ctrl_chain, targets, ik_joint_chain)):
        try:
            ctrl_child_parent_scale = cm.O(fk_ctrl_chain[i + 1].name() + "_parent_scale")
        except:
            ctrl_child_parent_scale = None
        if i == 0:
            # Root
            constrain_root_S(ctrl_fk, jnt_ik, jnt_rig)
        else:
            constrain_S_x(targets[i -1], ctrl_fk, jnt_ik, jnt_rig, ctrl_child_parent_scale)
            constrain_S_yz(targets[i -1], ctrl_fk, jnt_rig)
    
    root_fk_ctrl = fk_ctrl_chain[0]
    mm = cm.O(cmds.createNode("multMatrix"))
    root_ik_ctrl.matrixSum.connectTo(mm.matrixIn[0])
    root_fk_ctrl.offset.inverseMatrix.connectTo(mm.matrixIn[1])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.outputTranslateX.connectTo(root_fk_ctrl.dst.translateX)
    dm.outputTranslateY.connectTo(root_fk_ctrl.dst.translateY)
    dm.outputTranslateZ.connectTo(root_fk_ctrl.dst.translateZ)

    pick_walk.set_pick_walk_chain([root_ik_ctrl] + fk_ctrl_chain + [end_ik_ctrl])
    fk_ctrl_shape_name = "cuboid_flat"
    spine_controls.apply_curves_to_ik(root_ik_ctrl, end_ik_ctrl)
    spine_controls.apply_curves_to_fk(
        fk_ctrl_chain,
        curve_name=fk_ctrl_shape_name
    )
    spine_controls.lock_and_hide_unused_attributes(root_ik_ctrl, end_ik_ctrl)
    for target, inf in zip(targets, infs):
        attribute.connect_transform_SRT(target, inf)

    shape_sources = control_shape.get_or_create_shape_sources(fk_ctrl_chain[0])
    for fk_ctrl, target in zip(fk_ctrl_chain[1:], targets[1:]):
        control_shape.connect_shape_scale(fk_ctrl, target, shape_sources)
    settings = spine_settings.Settings()
    parent_module_target = hierarchy.find_parent_with_attr(targets[0].name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    module_target = targets[-1]
    end_ctrl = fk_ctrl_chain[-1]
    settings.set_data(
        module_target,
        rig_module=RIG_MODULE,
        module_name=module_name,
        fk_controls=[ctrl.name() for ctrl in fk_ctrl_chain],
        parent_control=parent_control,
        target=[jnt.name() for jnt in targets],
        parent_target=parent_target.name(),
        end_control=end_ctrl.name(),
        fk_control_shape_name=fk_ctrl_shape_name
    )
    child_targets = hierarchy.find_children_with_attr(module_target.name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, end_ctrl.name())


def constrain_root_S(ctrl_fk, root_target_ik, root_target):
    mult_ik_fk = cm.O(cmds.createNode("math_Multiply", name="mult_ik_fk"))
    ctrl_fk.sx.connectTo(mult_ik_fk.input1)
    root_target_ik.sx.connectTo(mult_ik_fk.input2)
    mult_ik_fk.output.connectTo(root_target.sx)
    ctrl_fk.sy.connectTo(root_target.sy)
    ctrl_fk.sz.connectTo(root_target.sz)


def constrain_S_x(target_parent, ctrl_fk, jnt_ik, jnt, ctrl_fk_child_parent_scale=None):
    mult_ik_fk = cm.O(cmds.createNode("math_Multiply", name="mult_ik_fk"))
    ctrl_fk.sx.connectTo(mult_ik_fk.input1)
    jnt_ik.sx.connectTo(mult_ik_fk.input2)

    mult_parent = cm.O(cmds.createNode("math_Multiply", name="mult_parent"))
    mult_ik_fk.output.connectTo(mult_parent.input1)
    target_parent.sx.connectTo(mult_parent.input2)
    
    mult_ik_fk.output.connectTo(jnt.sx)
    if ctrl_fk_child_parent_scale:
        jnt.sx.connectTo(ctrl_fk_child_parent_scale.scaleX)


def constrain_S_yz(jnt_parent, ctrl_fk, jnt):
    mult_parent_fk = cm.O(cmds.createNode("multiplyDivide", name="mult_parent_fk"))
    ctrl_fk.sy.connectTo(mult_parent_fk.input1Y)
    jnt_parent.sy.connectTo(mult_parent_fk.input2Y)
    ctrl_fk.sz.connectTo(mult_parent_fk.input1Z)
    jnt_parent.sz.connectTo(mult_parent_fk.input2Z)
    
    mult_parent_fk.oy.connectTo(jnt.sy)
    mult_parent_fk.oz.connectTo(jnt.sz)
