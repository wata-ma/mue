import maya.cmds as cmds

from ...dependencies import cymel as cm
from . import settings as arm_settings
from . import controls as arm_controls
from .. import utils as rig_module_utils
from ... import control, control_shape
from ...constants import XYZ, PrimaryAxis, SecondaryAxis
from ...rigutils import hierarchy, joint_chain, rig_skeleton, attribute
from ...rigutils import naming as mue_naming
from ...validator import arm as arm_validator
from ...validator import influence_skeleton as inf_sk_validator
from ...riggimmicks import (
    fkChain,
    constraint,
    switchStretchyLockIkTwoBone,
    switchIkFkTwoBone,
    pick_walk,
    auto_deform_ik,
)
from ...rigmodifiers import switch_space


def main(infs, inf_parent, primary_axis, secondary_axis):
    inf_root = rig_skeleton.validate_root_built(infs[0])
    inf_sk_validator.validate_ssc(infs, inf_root)
    inf_sk_validator.validate(infs, inf_root)
    arm_validator.validate(infs)
    targets = rig_skeleton.prepare_rig_joints(infs)
    root_target = targets[0]
    if mue_naming.is_left(root_target.name()):
        module_name = "left_arm"
    elif mue_naming.is_right(root_target.name()):
        module_name = "right_arm"
    else:
        module_name = "arm"

    # Setup group
    setup_grp_name = module_name + "_setup_grp"
    setup_grp = cm.O(cmds.createNode("transform", name=setup_grp_name))
    parent_target = rig_skeleton.get_or_create_rig_joint(inf_parent)
    cmds.matchTransform(setup_grp, parent_target)
    root_rig = hierarchy.find_top_parent(parent_target)
    cmds.parent(setup_grp, root_rig)
    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)

    # Setup FK
    fk_targets = _duplicate_joint_chain(targets, "_fk")
    fk_root_target, fk_mid_target, fk_end_target = fk_targets
    cmds.parent(fk_root_target, setup_grp)
    fk_controls = arm_controls.create_fk(*targets, parent_target)
    fk_root_ctrl, fk_mid_ctrl, fk_end_ctrl = fk_controls
    pick_walk.set_pick_walk_chain(fk_controls)
    control_shape_name = "octagon"
    arm_controls.apply_curves_to_fk(*fk_controls, control_shape_name)
    shape_sources = control_shape.get_or_create_shape_sources(root_target)
    control_shape.connect_shape_scale(
        ctrl=fk_mid_ctrl, target=fk_mid_target, shape_sources=shape_sources,
    )
    arm_controls.limit_transform_mid_fk(fk_mid_ctrl, primary_axis, secondary_axis)
    arm_controls.lock_and_hide_unused_attr_mid_fk(fk_mid_ctrl, secondary_axis)
    arm_controls.lock_and_hide_unused_attr_end_fk(fk_end_ctrl)

    # Root
    attr_out_cm = fkChain.attr_out_scale_mat_target_parent(parent_target)
    constraint.constrain_S(fk_root_ctrl, fk_root_target, parent_target)
    fkChain.constrain_R(fk_root_ctrl, fk_root_target, attr_out_cm)
    constraint.constrain_T(fk_root_ctrl, fk_root_target)
    # Mid
    attr_out_cm = fkChain.attr_out_scale_mat_target_parent(fk_root_target)
    constraint.constrain_S(fk_mid_ctrl, fk_mid_target, fk_root_target)
    fkChain.constrain_R(fk_mid_ctrl, fk_mid_target, attr_out_cm)
    # End
    attr_out_cm = fkChain.attr_out_scale_mat_target_parent(fk_mid_target)
    fk_end_ctrl.sx.connectTo(fk_end_target.sx)
    fk_end_ctrl.sy.connectTo(fk_end_target.sy)
    fk_end_ctrl.sz.connectTo(fk_end_target.sz)
    fkChain.constrain_R(fk_end_ctrl, fk_end_target, attr_out_cm)

    # Setup IK
    ik_targets = _duplicate_joint_chain(targets, "_ik")
    ik_root_target, ik_mid_target, ik_end_target = ik_targets
    cmds.parent(ik_root_target, setup_grp)
    ik_controls = arm_controls.create_ik(
        *targets, parent_target, primary_axis, secondary_axis, module_name,
    )
    ik_root_ctrl, ik_mid_ctrl, ik_eff_ctrl, ik_end_ctrl, ik_pv_ctrl = ik_controls
    pick_walk.set_pick_walk([ik_eff_ctrl, ik_pv_ctrl], ik_mid_ctrl, True)
    pick_walk.set_pick_walk_chain(ik_controls[:-1])
    arm_controls.apply_curves_to_ik(*ik_controls)
    control_shape.connect_shape_scale(ik_mid_ctrl, ik_mid_target, shape_sources)
    arm_controls.lock_unused_attr_root_ik(ik_root_ctrl)
    arm_controls.lock_unused_attr_mid_ik(ik_mid_ctrl)
    arm_controls.lock_unused_attr_eff_ik(ik_eff_ctrl)
    arm_controls.lock_unused_attr_end_ik(ik_end_ctrl)
    arm_controls.lock_unused_attr_pole_vector(ik_pv_ctrl)

    base_ik, base_root_rotate = setup_ik(
        *ik_targets, *ik_controls, primary_axis, secondary_axis,
    )
    switchIkFkTwoBone.build(ik_controls, fk_controls, ik_targets, fk_targets, targets)
    joint_chain.visualize_pole_vector(ik_root_target, ik_mid_target, ik_pv_ctrl)

    # Auto Deform / Corrected IK
    if secondary_axis in (SecondaryAxis.POSITIVE_Y, SecondaryAxis.NEGATIVE_Y):
        driver_axis = XYZ.Z
    elif secondary_axis in (SecondaryAxis.POSITIVE_Z, SecondaryAxis.NEGATIVE_Z):
        driver_axis = XYZ.Y
    else:
        raise ValueError(f"Unsupported secondary axis: {secondary_axis}")

    ik_root_ctrl.addAttr(longName="editSDK", type="bool", keyable=False, channelBox=True)
    fk_root_ctrl.addAttr(
        longName="editSDK", proxy=ik_root_ctrl.editSDK, keyable=False, channelBox=True,
    )
    sdk_ctrl = auto_deform_ik.build(
        base_ik=base_ik,
        base_root_rotate=base_root_rotate,
        target_root=root_target,
        fk_target_root=fk_root_target,
        ik_target_root=ik_root_target,
        ik_target_mid=ik_mid_target,
        ctrl_ik_root=ik_root_ctrl,
        ctrl_ik_mid=ik_mid_ctrl,
        ctrl_ik_eff=ik_eff_ctrl,
        ctrl_ik_pv=ik_pv_ctrl,
        switch_attr=fk_root_ctrl.fk,
        parent=setup_grp,
        driver_axis=driver_axis,
    )
    ik_root_ctrl.editSDK.connectTo(sdk_ctrl.v)
    control_shape.apply_to_control(
        sdk_ctrl, "cube",
        scale=control_shape.get_scale(ik_root_ctrl, "cuboid_tall"), sdk=True,
    )

    module_target = targets[-1]
    fk_root_ctrl.addAttr(longName="moduleTarget", type="string", keyable=True)
    for ctrl in fk_controls[1:]:
        cmds.addAttr(ctrl, longName="moduleTarget", proxy=fk_root_ctrl.name() + ".moduleTarget")
    fk_root_ctrl.plug("moduleTarget").set(targets[-1])
    ik_root_ctrl.addAttr(longName="moduleTarget", type="string", keyable=True)
    for ctrl in ik_controls[1:]:
        cmds.addAttr(ctrl, longName="moduleTarget", proxy=ik_root_ctrl.name() + ".moduleTarget")
    ik_root_ctrl.plug("moduleTarget").set(targets[-1])

    # Space Switch
    root_ctrl = control.get_root_control(
        fk_root_ctrl
    )
    # Root FK
    switch_space.build_space_switch_translation(
        fk_root_ctrl,
        [root_ctrl],
        default_index=0,
    )
    switch_space.build_space_switch_rotation_scale(
        fk_root_ctrl,
        [root_ctrl],
        default_index=1,
    )
    # End Ik
    switch_space.build_space_switch_translation(
        ik_end_ctrl,
        [root_ctrl],
        default_index=0,
    )
    switch_space.build_space_switch_rotation_scale(
        ik_end_ctrl,
        [root_ctrl],
        default_index=1,
    )
    # Eff
    switch_space.build_space_switch_translation(
        ik_eff_ctrl,
        [root_ctrl],
        default_index=1,
    )
    switch_space.build_space_switch_rotation_scale(
        ik_eff_ctrl,
        [root_ctrl],
        default_index=1,
    )
    # Pv
    switch_space.build_space_switch_translation(
        ik_pv_ctrl,
        [root_ctrl],
        default_index=1,
    )
    switch_space.build_space_switch_rotation_scale(
        ik_pv_ctrl,
        [root_ctrl],
        default_index=1,
    )
    # Finalize
    for target, inf in zip(targets, infs):
        attribute.connect_transform_SRT(target, inf)
    rig_module_utils.lock_and_hide_setup_visibility_attr(setup_grp)
    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)

    settings = arm_settings.Settings()
    parent_module_target = hierarchy.find_parent_with_attr(root_target.name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    end_ctrl = fk_end_ctrl
    settings.set_data(
        module_target=module_target,
        rig_module="arm",
        module_name=module_name,
        fk_controls=[ctrl.name() for ctrl in fk_controls],
        ik_controls=[ik_root_ctrl.name(), ik_mid_ctrl.name(), ik_end_ctrl.name()],
        pv_control=ik_pv_ctrl.name(),
        eff_control=ik_eff_ctrl.name(),
        parent_control=parent_control,
        target=[jnt.name() for jnt in targets],
        parent_target=parent_target.name(),
        end_control=end_ctrl.name(),
        fk_control_shape_name=control_shape_name,
        primary_axis=primary_axis,
        secondary_axis=secondary_axis,
    )
    child_targets = hierarchy.find_children_with_attr(module_target.name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, end_ctrl.name())


def _duplicate_joint_chain(joint_chain, suffix):
    rig_joint_chain = []
    for hook_joint in joint_chain:
        rig_joint = hook_joint.name() + suffix
        _duplicate_transform(hook_joint, rig_joint)
        rig_joint_chain.append(cm.O(rig_joint))
    rig_joint_chain_top = rig_joint_chain[0]
    for i, rig_joint in enumerate(rig_joint_chain[2:]):
        cmds.parent(rig_joint, rig_joint_chain[i + 1])
    cmds.parent(rig_joint_chain[1], rig_joint_chain_top)
    return rig_joint_chain


def setup_fk(fk_jnt_ls, ctrls_fk, ctrl_parent):
    fkChain.build(ctrls_fk, fk_jnt_ls, ctrl_parent)


def setup_ik(
    root_ik_jnt,
    mid_ik_jnt,
    end_ik_jnt,
    ctrl_root_ik,
    ctrl_mid_ik,
    ctrl_ik_eff,
    ctrl_ik_end,
    ctrl_ik_pv,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis,
):
    constrain_target_ik_T_root(ctrl_root_ik, root_ik_jnt)
    dm_root = ctrl_root_ik.decompose_matrix_sum()
    dm_eff = ctrl_ik_eff.decompose_matrix_sum()
    dm_pv = ctrl_ik_pv.decompose_matrix_sum()

    base_ik, base_root_rotate = constrain_targets_ik_R_root_mid(
        dm_root, dm_eff, dm_pv, root_ik_jnt, mid_ik_jnt,
        end_ik_jnt, primary_axis, secondary_axis,
    )
    constrain_target_ik_SR_end(ctrl_ik_end, [root_ik_jnt, mid_ik_jnt, end_ik_jnt])
    ctrl_root_ik.sy.connectTo(root_ik_jnt.sy)
    ctrl_root_ik.sz.connectTo(root_ik_jnt.sz)

    md_mid = cm.O(cmds.createNode("multiplyDivide"))
    ctrl_root_ik.sy.connectTo(md_mid.input1Y)
    ctrl_root_ik.sz.connectTo(md_mid.input1Z)
    ctrl_mid_ik.sy.connectTo(md_mid.input2Y)
    ctrl_mid_ik.sz.connectTo(md_mid.input2Z)
    md_mid.outputX.set(1)
    md_mid.outputY.connectTo(mid_ik_jnt.sy)
    md_mid.outputZ.connectTo(mid_ik_jnt.sz)

    switchStretchyLockIkTwoBone.build(
        root_ik_jnt, mid_ik_jnt, end_ik_jnt,
        ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_pv,
    )
    return base_ik, base_root_rotate


def ik_two_bone(
    ctrl_root_matrix_sum_decomposed,
    ctrl_eff_matrix_sum_decomposed,
    ctrl_pv_matrix_sum_decomposed,
    target_root,
    target_mid,
    target_end,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis,
):
    ik = cm.O(cmds.createNode("mue_ikTwoBone", name=target_root.name() + "_baseIK"))
    ik.primaryAxis.set(primary_axis.value)
    ik.secondaryAxis.set(secondary_axis.value)
    ctrl_root_matrix_sum_decomposed.ot.connectTo(ik.translateRoot)
    ctrl_eff_matrix_sum_decomposed.ot.connectTo(ik.translateEff)
    ctrl_pv_matrix_sum_decomposed.ot.connectTo(ik.translatePv)

    # Preserve the original rest-length calculation for ordinary limbs.
    len_up = cm.O(cmds.createNode("math_Multiply", name="len_up"))
    target_root.sx.connectTo(len_up.input1)
    local_mat = target_mid.worldMatrix.get() * target_root.worldInverseMatrix.get()
    len_up.input2.set(abs(local_mat.asT().length()))
    len_up.output.connectTo(ik.lengthUp)

    len_low = cm.O(cmds.createNode("math_Multiply", name="len_low"))
    target_mid.sx.connectTo(len_low.input1)
    local_mat = target_end.worldMatrix.get() * target_mid.worldInverseMatrix.get()
    len_low.input2.set(abs(local_mat.asT().length()))
    len_low.output.connectTo(ik.lengthLow)
    return ik


def constrain_targets_ik_R_root_mid(
    ctrl_root_matrix_sum_decomposed,
    ctrl_eff_matrix_sum_decomposed,
    ctrl_pv_matrix_sum_decomposed,
    target_root,
    target_mid,
    target_end,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis,
):
    ik = ik_two_bone(
        ctrl_root_matrix_sum_decomposed,
        ctrl_eff_matrix_sum_decomposed,
        ctrl_pv_matrix_sum_decomposed,
        target_root, target_mid, target_end,
        primary_axis, secondary_axis,
    )
    mm_root = multiply_ik_rot_mat_and_target_jo_inv_mat(ik.rotateRoot, target_root)
    dm_root = cm.O(cmds.createNode("decomposeMatrix"))
    mm_root.matrixSum.connectTo(dm_root.inputMatrix)
    dm_root.orx.connectTo(target_root.rx)
    dm_root.ory.connectTo(target_root.ry)
    dm_root.orz.connectTo(target_root.rz)

    mm_mid = multiply_ik_rot_mat_and_target_jo_inv_mat(ik.rotateMid, target_mid)
    dm_mid = cm.O(cmds.createNode("decomposeMatrix"))
    mm_mid.matrixSum.connectTo(dm_mid.inputMatrix)
    dm_mid.orx.connectTo(target_mid.rx)
    dm_mid.ory.connectTo(target_mid.ry)
    dm_mid.orz.connectTo(target_mid.rz)

    # Return the pre-correction rotation rather than target_root.rotate.
    return ik, dm_root.outputRotate


def constrain_target_ik_T_root(ctrl_root_ik, target_root_ik):
    mm_t = cm.O(cmds.createNode("multMatrix", name=ctrl_root_ik.name() + "_constrainT_mm"))
    ctrl_root_ik.matrixSum.connectTo(mm_t.matrixIn[0])
    dm_t = cm.O(cmds.createNode("decomposeMatrix", name=ctrl_root_ik.name() + "_constrainT_dm"))
    mm_t.matrixSum.connectTo(dm_t.inputMatrix)
    dm_t.otx.connectTo(target_root_ik.tx)
    dm_t.oty.connectTo(target_root_ik.ty)
    dm_t.otz.connectTo(target_root_ik.tz)
    cmds.addAttr(dm_t, ln="MUE_Module_Arm", at="message", hidden=True)


def constrain_target_ik_SR_end(ctrl_end_ik, target_limb_ik):
    target_mid_ik = target_limb_ik[1]
    target_end_ik = target_limb_ik[2]
    mm = cm.O(cmds.createNode("multMatrix"))
    ctrl_end_ik.matrixSum.connectTo(mm.matrixIn[0])
    cm_ = cm.O(cmds.createNode("composeMatrix"))
    target_mid_ik.s.connectTo(cm_.inputScale)
    cm_.outputMatrix.connectTo(mm.matrixIn[1])
    target_jo_inv = cm.E(target_end_ik.jointOrient.get()).asM().inverse()
    mm.matrixIn[2].set(target_jo_inv)
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target_end_ik.rx)
    dm.ory.connectTo(target_end_ik.ry)
    dm.orz.connectTo(target_end_ik.rz)
    dm.osx.connectTo(target_end_ik.sx)
    dm.osy.connectTo(target_end_ik.sy)
    dm.osz.connectTo(target_end_ik.sz)


def _duplicate_transform(transform: str, name: str):
    """transform のシェイプを除く子階層を無視して複製"""
    if cmds.objExists(name):
        return
    duplicatedNodes = cmds.duplicate(transform, name=name, renameChildren=True)
    if len(duplicatedNodes) == 1:
        return
    cmds.delete(duplicatedNodes[1:])


def visualize_pole_vector(
    line_shape: str,
    root_jnt: str,
    mid_jnt: str,
    pv_ctrl: str,
    ctrl_space: str,
    line_shape_tip_index=1,
):
    line_shape_tip = line_shape + f".controlPoints[{line_shape_tip_index}]"
    cmds.setAttr(line_shape + ".template", 1)
    cm = cmds.createNode("composeMatrix")
    mm = cmds.createNode("multMatrix")
    dm = cmds.createNode("decomposeMatrix")
    cmds.connectAttr(mid_jnt + ".translate", cm + ".inputTranslate")
    cmds.connectAttr(cm + ".outputMatrix", mm + ".matrixIn[0]")
    cmds.connectAttr(root_jnt + ".matrix", mm + ".matrixIn[1]")
    cmds.connectAttr(ctrl_space + ".inverseMatrix", mm + ".matrixIn[2]")
    cmds.connectAttr(pv_ctrl + ".inverseMatrix", mm + ".matrixIn[3]")
    cmds.connectAttr(mm + ".matrixSum", dm + ".inputMatrix")
    cmds.connectAttr(dm + ".outputTranslateX", line_shape_tip + ".xValue")
    cmds.connectAttr(dm + ".outputTranslateY", line_shape_tip + ".yValue")
    cmds.connectAttr(dm + ".outputTranslateZ", line_shape_tip + ".zValue")


def ctrl_parent_mat_scale_inv(ctrl_parent):
    compose_scale_mat = cm.O(cmds.createNode("composeMatrix", name=ctrl_parent.name() + "_composeScaleMatrix_cm"))
    ctrl_parent.scale.connectTo(compose_scale_mat.inputScale)
    inv_scale_mat = cm.O(cmds.createNode("inverseMatrix", name=ctrl_parent.name() + "_inverseScaleMatrix_im"))
    compose_scale_mat.outputMatrix.connectTo(inv_scale_mat.inputMatrix)
    return inv_scale_mat


def get_joint_orient_inverse_matrix(target):
    return cm.E(target.jointOrient.get()).asM().inverse()


def multiply_ik_rot_mat_and_target_jo_inv_mat(ik_rot_attr, target):
    cm_root = cm.O(cmds.createNode("composeMatrix"))
    ik_rot_attr.connectTo(cm_root.inputRotate)
    mm_root = cm.O(cmds.createNode("multMatrix"))
    cm_root.outputMatrix.connectTo(mm_root.matrixIn[0])
    mm_root.matrixIn[1].set(get_joint_orient_inverse_matrix(target))
    return mm_root
