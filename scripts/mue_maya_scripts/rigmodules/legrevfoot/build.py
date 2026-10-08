from dataclasses import dataclass, fields

from maya import cmds


import cymel.main as cm


from . import controls as mue_legfoot_ctrls
from .. import utils as rig_module_utils
from ...constants import XYZ, PrimaryAxis, SecondaryAxis
from ...validator import leg_foot as leg_foot_validator
from ...rigutils import naming, joint_chain, hierarchy, matrix, rig_skeleton
from ...rigutils.sdk import main as sdk
from ...rigutils.sdk import settings as sdk_settings

from ...riggimmicks import fkChain as mue_fk_chain
from ...riggimmicks import constraint as mue_constraint
from ...riggimmicks import switchStretchyLockIkTwoBone as mue_switch_stretchy_lock
from ...riggimmicks import switchIkFkTwoBone as mue_switch_ik_fk


def main(
    infs,
    target_toe,
    target_heel,
    inf_parent,
    ball_rotate_axis: XYZ,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis):
    """
    targets はroot, mid, end, ball
    """
    leg_foot_validator.validate(infs, reverse_foot=True)
    targets = rig_skeleton.prepare_rig_joints(infs)
    target_parent = rig_skeleton.get_or_create_rig_joint(inf_parent)

    if naming.is_left(targets[0].name()):
        module_name = "left_legRevFoot"
    elif naming.is_right(targets[0].name()):
        module_name = "right_legRevFoot"
    else:
        module_name = "legRevFoot"
    #--------------------------------------------------------------------------
    # Setup group
    #--------------------------------------------------------------------------
    setup_grp = cm.O(cmds.createNode("transform", name=module_name + "_setup_grp"))
    cmds.matchTransform(setup_grp, target_parent)
    rig_root = hierarchy.find_top_parent(target_parent)
    cmds.parent(setup_grp, rig_root)
    #--------------------------------------------------------------------------
    # Identity node
    #--------------------------------------------------------------------------
    identity_node = cm.O(cmds.createNode("transform", name=module_name + "_identity"))
    identity_node.t.lock()
    identity_node.r.lock()
    identity_node.s.lock()
    cmds.parent(identity_node, setup_grp)
    # ----------------------------------------------------------------
    # Setup fk
    # ----------------------------------------------------------------
    targets_fk = _duplicate_joint_chain(targets, "_fk")
    cmds.parent(targets_fk[0], setup_grp)

    ctrls_fk = mue_legfoot_ctrls.create_fk(*targets[0:4], target_toe, target_parent, ball_rotate_axis)
    fk_control_shape_name = "octagon"
    mue_legfoot_ctrls.apply_curves_to_fk(*ctrls_fk, control_shape_name=fk_control_shape_name)
    mue_legfoot_ctrls.limit_transform_mid_fk(ctrls_fk[1], secondary_axis)
    mue_legfoot_ctrls.lock_unused_attr_mid_fk(ctrls_fk[1], secondary_axis)
    # Root
    attr_out_cm = mue_fk_chain.attr_out_scale_mat_target_parent(target_parent)
    mue_constraint.constrain_S(ctrls_fk[0], targets_fk[0], target_parent)
    mue_fk_chain.constrain_R(ctrls_fk[0], targets_fk[0], attr_out_cm)
    # Mid
    attr_out_cm = mue_fk_chain.attr_out_scale_mat_target_parent(targets_fk[0])
    mue_constraint.constrain_S(ctrls_fk[1], targets_fk[1], targets_fk[0])
    mue_fk_chain.constrain_R(ctrls_fk[1], targets_fk[1], attr_out_cm)
    # End
    attr_out_cm = mue_fk_chain.attr_out_scale_mat_target_parent(targets_fk[1])
    ctrls_fk[2].sx.connectTo(targets_fk[2].sx)
    ctrls_fk[2].sy.connectTo(targets_fk[2].sy)
    ctrls_fk[2].sz.connectTo(targets_fk[2].sz)
    mue_fk_chain.constrain_R(ctrls_fk[2], targets_fk[2], attr_out_cm)
    # Ball
    attr_out_cm = mue_fk_chain.attr_out_scale_mat_target_parent(targets_fk[2])
    mue_constraint.constrain_S(ctrls_fk[3], targets_fk[3], targets_fk[2])
    mue_fk_chain.constrain_R(ctrls_fk[3], targets_fk[3], attr_out_cm, maintain_offset=True)
    # ----------------------------------------------------------------
    # Setup ik
    # ----------------------------------------------------------------
    targets_ik = _duplicate_joint_chain(targets, "_ik")
    cmds.parent(targets_ik[0], setup_grp)

    # Create ik controls.
    ctrls_ik = mue_legfoot_ctrls.create_ik(*targets[0:3], target_parent, primary_axis, secondary_axis, module_name)
    ctrls_ik_foot_sdk = mue_legfoot_ctrls.create_ik_foot_sdk(
        targets[-1],
        target_toe,
        target_heel,
        ctrls_ik[3])
    ctrl_sdk_driver =  mue_legfoot_ctrls.create_sdk_driver_control(target_toe,  ctrls_ik[3])
    ctrl_ik_ball = mue_legfoot_ctrls.create_ik_ball(targets[-1])

    ctrls_ik_all = ctrls_ik + [ctrl_ik_ball, ctrl_sdk_driver]
    ctrl_ik_root = ctrls_ik_all[0]
    ctrl_ik_root.addAttr(longName="moduleTarget", type="string", keyable=True)
    for ctrl in ctrls_ik_all[1:]:
        cmds.addAttr(ctrl, longName="moduleTarget", proxy=ctrl_ik_root.name() + ".moduleTarget")
    ctrl_ik_root.plug("moduleTarget").set(targets[-1])

    mue_legfoot_ctrls.apply_curves_to_ik(*ctrls_ik, targets[-1])
    mue_legfoot_ctrls.apply_curves_to_ik_foot_sdk(*ctrls_ik_foot_sdk)
    mue_legfoot_ctrls.apply_curves_to_ik_sdk_driver(ctrl_sdk_driver, ctrl_ik_ball)
    mue_legfoot_ctrls.apply_curves_to_ik_ball(ctrl_ik_ball, ctrls_ik_foot_sdk[1])

    mue_legfoot_ctrls.lock_unused_attr_root_ik(ctrls_ik[0])
    mue_legfoot_ctrls.lock_unused_attr_mid_ik(ctrls_ik[1])
    mue_legfoot_ctrls.lock_unused_attr_eff_ik(ctrls_ik[2])
    mue_legfoot_ctrls.lock_unused_attr_end_ik(ctrls_ik[3])
    mue_legfoot_ctrls.lock_unused_attr_pole_vector(ctrls_ik[4])

    # Setup ik.
    setup_ik(*targets_ik, *ctrls_ik,  *ctrls_ik_foot_sdk, ctrl_ik_ball, identity_node, primary_axis, secondary_axis)
    joint_chain.visualize_pole_vector(targets_ik[0], targets_ik[1], ctrls_ik[-1])

    # Setup SDK.
    for ctrl_ik_foot_sdk in ctrls_ik_foot_sdk:
        ctrl_sdk_driver.editSDK.connectTo(ctrl_ik_foot_sdk.visibility)
    driver_type = sdk_settings.DriverType.ADD_ATTR_DOUBLE
    ctrl_ik_ball_sdk = ctrls_ik_foot_sdk[0]
    ctrl_ik_toe_sdk = ctrls_ik_foot_sdk[1]
    ctrl_ik_heel_sdk = ctrls_ik_foot_sdk[2]
    sdk_node_ball = sdk.initialize_sdk(ctrl_sdk_driver.ballRoll, ctrl_ik_ball_sdk, driver_type, r=True)
    sdk_node_toe = sdk.initialize_sdk(ctrl_sdk_driver.toeRoll, ctrl_ik_toe_sdk, driver_type, r=True)
    sdk_node_heel = sdk.initialize_sdk(ctrl_sdk_driver.heelRoll, ctrl_ik_heel_sdk, driver_type, r=True)



    key_value_positive = (0, 60, 0)
    key_value_negative = (0, -60, 0)


    sdk.set_key_value(sdk_node_ball, index=0, key_t=-1, key_value=key_value_positive)
    sdk.set_key_value(sdk_node_ball, index=1, key_t=0, key_value=(0, 0, 0))
    sdk.set_key_value(sdk_node_ball, index=2, key_t=1, key_value=key_value_negative)

    sdk.set_key_value(sdk_node_toe, index=0, key_t=-1, key_value=key_value_positive)
    sdk.set_key_value(sdk_node_toe, index=1, key_t=0, key_value=(0, 0, 0))
    #sdk.set_key_value(sdk_node_toe, index=2, key_t=1, key_value=key_value_negative)

    #sdk.set_key_value(sdk_node_heel, index=0, key_t=-1, key_value=key_value_positive)
    sdk.set_key_value(sdk_node_heel, index=0, key_t=0, key_value=(0, 0, 0))
    sdk.set_key_value(sdk_node_heel, index=1, key_t=1, key_value=key_value_negative)

    # -------------------------------------------------------------------------
    # Finalize
    # -------------------------------------------------------------------------
    mue_switch_ik_fk.build(ctrls_ik + [ctrl_ik_ball], ctrls_fk, targets_ik, targets_fk, targets)
    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)
    rig_module_utils.lock_and_hide_setup_visibility_attr(setup_grp)
    settings = LegFootSettings()
    parent_module_target = hierarchy.find_parent_with_attr(targets[0].name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    ctrl_ik_root, ctrl_ik_mid, ctrl_ik_end = ctrls_ik[0].name(), ctrls_ik[1].name(), ctrls_ik[3].name()
    ctrl_ik_eff = ctrls_ik[2].name()
    ctrl_ik_pv = ctrls_ik[-1].name()
    ctrl_ik_ball_sdk = ctrls_ik_foot_sdk[0]
    settings.build_data(
        targets[-1],
        "legRevFoot",
        module_name,
        [ctrl.name() for ctrl in ctrls_fk],
        [ctrl_ik_root, ctrl_ik_mid, ctrl_ik_end],
        ctrl_ik_pv,
        ctrl_ik_eff,
        ctrl_ik_ball_sdk.name(),
        ctrl_sdk_driver.name(),
        ctrl_ik_ball.name(),
        ball_rotate_axis,
        parent_control,
        [jnt.name() for jnt in targets],
        target_parent.name(),
        ctrls_fk[-1].name(),
        fk_control_shape_name,
        primary_axis,
        secondary_axis
    )

    child_targets = hierarchy.find_children_with_attr(targets[-1].name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, ctrls_fk[-1].name())


@dataclass
class LegFootSettings:

    # メンバ変数にリグデータを持たせるのは、
    # インスタンス化するたびに引数を入れなきゃいけない。
    # build rig, export 2回も同じ入力作業をしなきゃならない。
    # build_data で値をアトリビュートにセットしたら、
    # その後はいつでもインスタンス化して get_data できる。

    rig_module: str = "rigModule"
    module_name: str = "moduleName"
    fk_controls: str = "fkControl"
    ik_controls: str = "ikControl"
    pv_control: str = "pvControl"
    eff_control: str = "effControl"
    ball_sdk_control: str = "ballSdkControl"
    sdk_driver_control: str = "sdkDriverControl"
    ball_control: str = "ballControl"
    ball_rotate_axis: str = "ballRotateAxis"
    parent_control: str = "parentControl"
    target: str = "target"
    parent_target: str = "parentTarget"
    end_control: str = "endControl"
    fk_control_shape_name: str = "fkControlShapeName"
    primary_axis: str = "primaryAxis"
    secondary_axis: str = "secondaryAxis"
        

    def build_data(
        self,
        end_target,
        
        rig_module,
        module_name,
        fk_controls: list,
        ik_controls: list,
        pv_control,
        eff_control,
        ball_sdk_control,
        sdk_driver_control,
        ball_control,
        ball_rotate_axis: XYZ,
        parent_control,
        controlled_target: list,
        parent_target,
        end_control,
        fk_control_shape_name,
        primary_axis: PrimaryAxis,
        secondary_axis: SecondaryAxis):

        fk_controls =  ",".join(fk_controls)
        ik_controls =  ",".join(ik_controls)
        ball_rotate_axis = str(ball_rotate_axis.value)
        controlled_target = ",".join(controlled_target)
        primary_axis = primary_axis.value
        secondary_axis = secondary_axis.value
        
        arg_values = list(locals().values())[2:]
        for field, arg_value in zip(fields(self), arg_values):
            long_name = getattr(self, field.name)
            end_target.addAttr(long_name, type="string")
            end_target.plug(long_name).set(arg_value)


    def get_fk_control_shape_name(self, target) -> str:
        return target.plug(self.fk_control_shape_name).get()


    def get_fk_controls(self, target) -> str:
        return target.plug(self.fk_controls).get()
    
    def get_parent_control(self, parent_target):
        return parent_target.plug(self.end_control).get()


    def get_data(self, target):
        data = {}
        for field in fields(self):
            long_name = getattr(self, field.name)
            value = target.plug(long_name).get()
            if "," in value:
                value = value.split(",")
            data[long_name] = value
        return data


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
    mue_fk_chain.build(ctrls_fk, fk_jnt_ls, ctrl_parent)

    
def constrain_S_fk_ball(ctrl_ball, target_ik_ball, target_ik_parent):
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl_ball.s.connectTo(md.input1)

    mm = cm.O(cmds.createNode("multMatrix"))
    target_jo_mat = cm.E(target_ik_ball.jointOrient.get()).asM()
    mm.matrixIn[0].set(target_jo_mat)
    target_parent_scale_mat = cm.O(cmds.createNode("composeMatrix"))
    target_ik_parent.s.connectTo(target_parent_scale_mat.inputScale)
    target_parent_scale_mat.outputMatrix.connectTo(mm.matrixIn[1])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.outputScale.connectTo(md.input2)

    md.outputX.connectTo(target_ik_ball.sx)
    md.outputY.connectTo(target_ik_ball.sy)
    md.outputZ.connectTo(target_ik_ball.sz)

def setup_ik(
    root_ik_jnt,
    mid_ik_jnt,
    end_ik_jnt,
    target_ball,
    ctrl_root_ik,
    ctrl_mid_ik,
    ctrl_ik_eff,
    ctrl_ik_end,
    ctrl_ik_pv,
    ctrl_sdk_ball,
    ctrl_sdk_toe,
    ctrl_sdk_heel,
    ctrl_ik_ball,
    identity_node,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis):

    dm_root = ctrl_root_ik.decompose_matrix_sum()
    dm_pv = ctrl_ik_pv.decompose_matrix_sum()
    
    eff_name = end_ik_jnt.name().replace("foot", "leg") + "_eff"
    eff = create_effector(eff_name, end_ik_jnt, ctrl_sdk_ball)
    attr_mm_sum = matrix_sum_ctrls_eff_foot(eff, ctrl_sdk_ball, ctrl_sdk_toe, ctrl_sdk_heel, ctrl_ik_end, ctrl_ik_eff)
    cmds.addAttr(eff, ln='matrixSum', dt='matrix', keyable=False)
    attr_mm_sum.connectTo(eff.matrixSum)

    constrain_R_ik_leg_ball(
        dm_root, dm_pv,
        root_ik_jnt, mid_ik_jnt, end_ik_jnt, target_ball,
        eff, ctrl_sdk_toe, ctrl_sdk_heel, ctrl_ik_end, ctrl_ik_eff,
        primary_axis,
        secondary_axis)
    mue_constraint.constrain_S(ctrl_ik_ball, target_ball, end_ik_jnt)
    #constrain_S_ik_ball(ctrl_ik_ball, target_ball, end_ik_jnt)

    mue_constraint.constrain_T(ctrl_root_ik, root_ik_jnt)
    #constrain_T_ik_root(ctrl_root_ik, root_ik_jnt)

    # constrain_S_ik_leg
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


    ctrl_ik_end.sx.connectTo(end_ik_jnt.sx)
    ctrl_ik_end.sy.connectTo(end_ik_jnt.sy)
    ctrl_ik_end.sz.connectTo(end_ik_jnt.sz)

    mue_switch_stretchy_lock.build(
        root_ik_jnt, mid_ik_jnt, end_ik_jnt,
        ctrl_root_ik, ctrl_mid_ik, ctrl_ik_eff, ctrl_ik_pv, identity_node, eff)


def constrain_R_ik_leg_ball(
    ctrl_root_matrix_sum_decomposed,
    ctrl_pv_matrix_sum_decomposed,
    target_root,
    target_mid,
    target_end,
    target_ball,
    effector,
    ctrl_toe,
    ctrl_heel,
    ctrl_end,
    ctrl_eff,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis
    ):

    # cons_R(root, mid)
    ik_ = ik_two_bone(
        effector.matrixSum,
        ctrl_root_matrix_sum_decomposed,
        ctrl_pv_matrix_sum_decomposed,
        target_root,
        target_mid,
        target_end,
        primary_axis,
        secondary_axis)
    mm_root = multiply_ik_rot_mat_and_target_jo_inv_mat(ik_.rotateRoot, target_root)
    dm_root = cm.O(cmds.createNode("decomposeMatrix"))
    mm_root.matrixSum.connectTo(dm_root.inputMatrix)
    dm_root.orx.connectTo(target_root.rx)
    dm_root.ory.connectTo(target_root.ry)
    dm_root.orz.connectTo(target_root.rz)

    mm_mid = multiply_ik_rot_mat_and_target_jo_inv_mat(ik_.rotateMid, target_mid)
    dm_mid = cm.O(cmds.createNode("decomposeMatrix"))
    mm_mid.matrixSum.connectTo(dm_mid.inputMatrix)
    dm_mid.orx.connectTo(target_mid.rx)
    dm_mid.ory.connectTo(target_mid.ry)
    dm_mid.orz.connectTo(target_mid.rz)

    # cons_R(end, ball)
    # reverse foot
    # 関数名reverse foot だと分かるように
    constrain_R_ik_end(effector.matrixSum, target_root, target_mid, target_end)
    constrain_R_ik_ball(ctrl_toe, ctrl_heel, ctrl_end, ctrl_eff, target_root, target_mid, target_end, target_ball)


def constrain_R_ik_end(attr_matrix_sum_ctrls_eff_foot, target_root, target_mid, target_end):
    # eff -> target end rot
    mm = cm.O(cmds.createNode("multMatrix"))
    attr_matrix_sum_ctrls_eff_foot.connectTo(mm.matrixIn[0])
    target_root.inverseMatrix.connectTo(mm.matrixIn[1])
    target_mid.inverseMatrix.connectTo(mm.matrixIn[2])

    cm_ = cm.O(cmds.createNode("composeMatrix"))
    target_mid.s.connectTo(cm_.inputScale)
    cm_.outputMatrix.connectTo(mm.matrixIn[3])
    
    target_jo_inv = cm.E(target_end.jointOrient.get()).asM().inverse()
    mm.matrixIn[4].set(target_jo_inv)
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target_end.rx)
    dm.ory.connectTo(target_end.ry)
    dm.orz.connectTo(target_end.rz)


def constrain_R_ik_ball(ctrl_toe, ctrl_heel, ctrl_end, ctrl_eff, target_root, target_mid, target_end, target_ball):
    """
    toe_target はball を親としたとき、rotate, jointOrient どちらもローカルで(0, 0, 0)

    そうじゃなければ:
    
        1. offset matrix をmm.matrixIn[0]にセットする
        2. target_jo_mat_inv のローカルの値をただセットするだけじゃだめ
           オフセットを考慮しなきゃダメ
    
    現状は(0, 0, 0) なので対処する必要は無い
    """
    # ctrl toe -> target ball
    mm = cm.O(cmds.createNode("multMatrix"))
    ctrl_toe.matrixSum.connectTo(mm.matrixIn[0])
    ctrl_heel.matrixSum.connectTo(mm.matrixIn[1])
    
    ctrl_end.matrixSum.connectTo(mm.matrixIn[2])
    
    ctrl_eff.matrixSum.connectTo(mm.matrixIn[3])
    
    target_root.inverseMatrix.connectTo(mm.matrixIn[4])
    target_mid.inverseMatrix.connectTo(mm.matrixIn[5])
    target_end.inverseMatrix.connectTo(mm.matrixIn[6])

    target_jo_mat_inv = cm.E(target_ball.jointOrient.get()).asM().inverse()
    mm.matrixIn[7].set(target_jo_mat_inv)
    
    mm_offset = cm.O(cmds.createNode("multMatrix"))
    offset_mat = matrix.offset_matrix(driven=target_ball, driver=ctrl_toe)
    mm_offset.matrixIn[0].set(offset_mat)
    mm.matrixSum.connectTo(mm_offset.matrixIn[1])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm_offset.matrixSum.connectTo(dm.inputMatrix)

    dm.outputRotateX.connectTo(target_ball.rx)
    dm.outputRotateY.connectTo(target_ball.ry)
    dm.outputRotateZ.connectTo(target_ball.rz)


def _duplicate_transform(transform: str, name: str):
    """transform のシェイプを除く子階層を無視して複製"""
    if cmds.objExists(name):
        return
    # transformがシェイプを持っていてもduplicatedNodesには含まれない
    duplicatedNodes = cmds.duplicate(transform, name=name, renameChildren=True)
    if len(duplicatedNodes) == 1:
        return
    cmds.delete(duplicatedNodes[1:])


def create_effector(name, target_end, ctrl_ball):
    """
    target_end(cm.nt.Transform):
        位置合わせのための
    ctrl_ball(cm.nt.Transform):
        effector の親
    """
    eff = cm.nt.Transform(cmds.spaceLocator(name=name)[0])
    cmds.matchTransform(eff, target_end)
    cmds.parent(eff, ctrl_ball)
    eff.t.lock()
    eff.r.lock()
    eff.s.lock()
    eff.rotatePivot.lock()
    eff.scalePivot.lock()
    eff.rotatePivotTranslate.lock()
    eff.scalePivotTranslate.lock()
    return eff


def matrix_sum_ctrls_eff_foot(effector, ctrl_ball, ctrl_toe, ctrl_heel, ctrl_end, ctrl_eff) -> cm.Plug:
    """effector.matrix * ctrl_ball * ctrl_toe * ctrl_heel * ctrl_end * ctrl_eff
    
    """
    ctrls_foot = [ctrl_ball, ctrl_toe, ctrl_heel]
    ctrls = ctrls_foot + [ctrl_end, ctrl_eff]
    mm = cm.O(cmds.createNode("multMatrix"))
    mm.matrixIn[0].set(effector.matrix.get())
    for i, ctrl in enumerate(ctrls, start=1):
        cmds.connectAttr(ctrl.matrixSum.name(), mm.name() + f".matrixIn[{i}]")
    return mm.matrixSum


def ik_two_bone(
    attr_matrix_sum_ctrls_eff_foot,
        
    ctrl_root_matrix_sum_decomposed,
    ctrl_pv_matrix_sum_decomposed,

    target_root,
    target_mid,
    target_end,

    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis
    ):
    # TODO: name
    ik = cm.O(cmds.createNode("mue_ikTwoBone"))
    ik.primaryAxis.set(primary_axis.value)
    ik.secondaryAxis.set(secondary_axis.value)
    ctrl_root_matrix_sum_decomposed.ot.connectTo(ik.translateRoot)

    dm = cm.O(cmds.createNode("decomposeMatrix"))
    attr_matrix_sum_ctrls_eff_foot.connectTo(dm.inputMatrix)
    dm.ot.connectTo(ik.translateEff)

    ctrl_pv_matrix_sum_decomposed.ot.connectTo(ik.translatePv)
    # len
    
    # TODO: name
    len_up = cm.O(cmds.createNode("math_Multiply", name="len_up"))
    target_root.sx.connectTo(len_up.input1)
    len_up.input2.set(abs(target_mid.tx.get()))
    len_up.output.connectTo(ik.lengthUp)
    
    # TODO: name
    len_low = cm.O(cmds.createNode("math_Multiply", name="len_low"))
    target_mid.sx.connectTo(len_low.input1)
    len_low.input2.set(abs(target_end.tx.get()))
    len_low.output.connectTo(ik.lengthLow)
    
    return ik


def multiply_ik_rot_mat_and_target_jo_inv_mat(ik_rot_attr, target):
    # TODO: name
    cm_root = cm.O(cmds.createNode("composeMatrix"))
    ik_rot_attr.connectTo(cm_root.inputRotate)
    # TODO: name
    mm_root = cm.O(cmds.createNode("multMatrix"))
    cm_root.outputMatrix.connectTo(mm_root.matrixIn[0])
    mm_root.matrixIn[1].set(get_joint_orient_inverse_matrix(target))
    return mm_root


def get_joint_orient_inverse_matrix(target):
    return cm.E(target.jointOrient.get()).asM().inverse()