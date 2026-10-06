from dataclasses import dataclass, fields



from maya import cmds
import cymel.main as cm


from . import controls as mue_spine1_ctrls

from ... import control as mue_ctrl
from ...rigutils import joint_chain, hierarchy, control_rig
from ...rigutils import naming as mue_naming

import mue_maya_scripts.riggimmicks.constraint as constraint
import mue_maya_scripts.riggimmicks.stretchSplineIk as stretch_spline_ik
import mue_maya_scripts.riggimmicks.target as mue_target



def main(driven_jnt_chain, target_parent):
    if mue_naming.is_left(driven_jnt_chain[0].name()):
        module_name = "left_spine"
    elif mue_naming.is_right(driven_jnt_chain[0].name()):
        module_name = "right_spine"
    else:
        module_name = "spine"

    
    ik_joint_chain = joint_chain.duplicate(driven_jnt_chain, "_ik")
    root_ik_jnt = ik_joint_chain[0]
    end_ik_jnt = ik_joint_chain[-1]
    setup_grp_name = module_name + "_setup_grp"
    setup_grp = cm.O(cmds.createNode("transform", name=setup_grp_name))
    rig_root = hierarchy.find_top_parent(target_parent)
    cmds.parent(setup_grp, rig_root)
    control_rig.lock_and_hide_setup_SRT_attrs(setup_grp)

    cmds.parent(root_ik_jnt, setup_grp)
    
    # ------------------------------------------------------------------
    # Create controller
    # ------------------------------------------------------------------
    fk_ctrl_chain = mue_ctrl.create_controller_chain(
        driven_jnt_chain, "_fk_ctrl", target_parent)
    
    fk_ctrl_shape_name = "cuboid_flat"
    mue_spine1_ctrls.apply_curves_to_fk(
        fk_ctrl_chain, curve_name=fk_ctrl_shape_name)

    root_ik_ctrl, end_ik_ctrl = mue_spine1_ctrls.create_ik(driven_jnt_chain[0], driven_jnt_chain[-1], target_parent)
    mue_spine1_ctrls.apply_curves_to_ik(root_ik_ctrl, end_ik_ctrl)
    mue_spine1_ctrls.lock_and_hide_unused_attributes(root_ik_ctrl, end_ik_ctrl)
    # ------------------------------------------------------------------
    # Setup ik
    # ------------------------------------------------------------------
    root_inf_curve = root_ik_jnt.name().replace("_ik", "_crvInf")
    end_inf_curve = end_ik_jnt.name().replace("_ik", "_crvInf")

    stretch_spline_ik.build(ik_joint_chain, root_ik_ctrl, end_ik_ctrl, setup_grp, root_inf_curve, end_inf_curve)
    
    # ik jnt rot to fk ctrl input rot
    for ik, ctrl_fk in zip(ik_joint_chain, fk_ctrl_chain):
        ik.rotateX.connectTo(ctrl_fk.dst.rotateX)
        ik.rotateY.connectTo(ctrl_fk.dst.rotateY)
        ik.rotateZ.connectTo(ctrl_fk.dst.rotateZ)
        
    
    # ------------------------------------------------------------------
    # Setup fk
    # ------------------------------------------------------------------
    # root
    attr_out_scale_mat_target_parent_ = attr_out_scale_mat_target_parent(target_parent)
    constrain_R(fk_ctrl_chain[0], driven_jnt_chain[0], attr_out_scale_mat_target_parent_)
    constraint.constrain_T(fk_ctrl_chain[0], driven_jnt_chain[0])
    
    # jnt chain under root

    for i,(ctrl_fk, rig) in enumerate(zip(fk_ctrl_chain[1:], driven_jnt_chain[1:]), start=1):
        attr_out_scale_mat_target_parent_ = attr_out_scale_mat_target_parent(driven_jnt_chain[i-1])
        constrain_R(ctrl_fk, rig, attr_out_scale_mat_target_parent_)

    for i, (ctrl_fk, rig) in enumerate(zip(fk_ctrl_chain[1:], driven_jnt_chain[1:]), start=1):
        parent_driven = driven_jnt_chain[i -1]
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
    for i, (ctrl_fk, jnt_rig, jnt_ik) in enumerate(zip(fk_ctrl_chain, driven_jnt_chain, ik_joint_chain)):
        try:
            ctrl_child_parent_scale = cm.O(fk_ctrl_chain[i + 1].name() + "_parent_scale")
        except:
            ctrl_child_parent_scale = None
        if i == 0:
            # Root
            constrain_root_S(ctrl_fk, jnt_ik, jnt_rig)
        else:
            constrain_S_x(driven_jnt_chain[i -1], ctrl_fk, jnt_ik, jnt_rig, ctrl_child_parent_scale)
            constrain_S_yz(driven_jnt_chain[i -1], ctrl_fk, jnt_rig)
    
    root_fk_ctrl = fk_ctrl_chain[0]
    mm = cm.O(cmds.createNode("multMatrix"))
    root_ik_ctrl.matrixSum.connectTo(mm.matrixIn[0])
    root_fk_ctrl.offset.inverseMatrix.connectTo(mm.matrixIn[1])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.outputTranslateX.connectTo(root_fk_ctrl.dst.translateX)
    dm.outputTranslateY.connectTo(root_fk_ctrl.dst.translateY)
    dm.outputTranslateZ.connectTo(root_fk_ctrl.dst.translateZ)
    
    settings = SpineSettings()
    parent_module_target = hierarchy.find_parent_with_attr(driven_jnt_chain[0].name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    module_target = driven_jnt_chain[-1]
    end_ctrl = fk_ctrl_chain[-1]
    settings.build_data(
        module_target,
        "spine",
        module_name,
        [ctrl.name() for ctrl in fk_ctrl_chain],
        parent_control,
        [jnt.name() for jnt in driven_jnt_chain],
        target_parent.name(),
        end_ctrl.name(),
        fk_ctrl_shape_name
    )
    child_targets = hierarchy.find_children_with_attr(module_target.name(), "rigModule")
    if not child_targets:
        return
    control_rig.update_child_rig_parent_controls(child_targets, end_ctrl.name())

@dataclass
class SpineSettings:

    # メンバ変数にリグデータを持たせるのは、
    # インスタンス化するたびに引数を入れなきゃいけない。
    # build rig, export 2回も同じ入力作業をしなきゃならない。
    # build_data で値をアトリビュートにセットしたら、
    # その後はいつでもインスタンス化して get_data できる。

    rig_module: str = "rigModule"
    module_name: str = "moduleName"
    fk_controls: str = "fkControl"
    parent_control: str = "parentControl"
    target: str = "target"
    parent_target: str = "parentTarget"
    end_control: str = "endControl"
    fk_control_shape_name: str = "fkControlShapeName"
        

    def build_data(
        self,
        target,
        
        rig_module,
        module_name,
        fk_controls: list,
        parent_control,
        controlled_target: list,
        parent_target,
        end_control,
        fk_control_shape_name):
        
        fk_controls =  ",".join(fk_controls)
        controlled_target = ",".join(controlled_target)
        
        arg_values = list(locals().values())[2:]
        for field, arg_value in zip(fields(self), arg_values):
            long_name = getattr(self, field.name)
            target.addAttr(long_name, type="string")
            target.plug(long_name).set(arg_value)


    def get_fk_control_shape_name(self, target):
        return target.plug(self.fk_control_shape_name).get()
    
    
    def get_parent_control(self, parent_target):
        return parent_target.plug(self.end_control).get()

    
    def get_fk_control(self, target) -> str:
        return target.plug(self.fk_controls).get()
    
    
    def get_data(self, target):
        data = {}
        for field in fields(self):
            long_name = getattr(self, field.name)
            value = target.plug(long_name).get()
            if "," in value:
                value = value.split(",")
            data[long_name] = value
        return data


def constrain_root_S(ctrl_fk, root_target_ik, root_target):
    # To spine01_rig and spine02_rig_fk_ctrl_crl_parent
    mult_ik_fk = cm.O(cmds.createNode("math_Multiply", name="mult_ik_fk"))
    ctrl_fk.sx.connectTo(mult_ik_fk.input1)
    root_target_ik.sx.connectTo(mult_ik_fk.input2)
    mult_ik_fk.output.connectTo(root_target.sx)
    ctrl_fk.sy.connectTo(root_target.sy)
    ctrl_fk.sz.connectTo(root_target.sz)


def constrain_S_x(target_parent, ctrl_fk, jnt_ik, jnt, ctrl_fk_child_parent_scale=None):
    # To spine01_rig and spine02_rig_fk_ctrl_crl_parent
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
    # To spine01_rig and spine02_rig_fk_ctrl_crl_parent

    mult_parent_fk = cm.O(cmds.createNode("multiplyDivide", name="mult_parent_fk"))
    ctrl_fk.sy.connectTo(mult_parent_fk.input1Y)
    jnt_parent.sy.connectTo(mult_parent_fk.input2Y)
    ctrl_fk.sz.connectTo(mult_parent_fk.input1Z)
    jnt_parent.sz.connectTo(mult_parent_fk.input2Z)
    
    mult_parent_fk.oy.connectTo(jnt.sy)
    mult_parent_fk.oz.connectTo(jnt.sz)


def constrain_R(ctrl, target, attr_out_scale_mat_target_parent):
    """_summary_

    Args:
        ctrl (_type_): _description_
        target (_type_): _description_
        attr_out_scale_mat_target_parent (cm.Plug): target_parent.scale->composeMatrix.inputScale したcomposeMatrix.outputMatrix
    """
    mm = cm.O(cmds.createNode("multMatrix", name=ctrl.name() + "_constrainR_mm"))
    ctrl.matrixSum.connectTo(mm.matrixIn[0])
    attr_out_scale_mat_target_parent.connectTo(mm.matrixIn[1])
    target_jo_inv = mue_target.get_joint_orient_inverse_matrix(target)
    mm.matrixIn[2].set(target_jo_inv)
    dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainR_dm"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target.rx)
    dm.ory.connectTo(target.ry)
    dm.orz.connectTo(target.rz)
    cmds.addAttr(dm, ln='MUE_Gimmick_fkChain', at='message', hidden=True)

def attr_out_scale_mat_target_parent(target_parent):
    compose_scale_mat = cm.O(cmds.createNode("composeMatrix", name=target_parent.name() + "_composeScaleMatrix_cm"))
    target_parent.scale.connectTo(compose_scale_mat.inputScale)
    return compose_scale_mat.outputMatrix
