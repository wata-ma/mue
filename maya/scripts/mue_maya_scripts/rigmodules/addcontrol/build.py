
    
from dataclasses import dataclass, fields
from typing import Union


import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm
from . import settings as add_ctrl_settings
from .. import utils as rig_module_utils

from ... import control as mue_ctrl
from ... import control_shape as ctrl_shape
from ...rigutils import hierarchy, rig_skeleton
from ...rigutils import naming as mue_naming


def attr_out_scale_mat_target_parent(parent_target) -> cm.Plug:
    compose_scale_mat = cm.O(cmds.createNode("composeMatrix", name=parent_target.name() + "_composeScaleMatrix_cm"))
    parent_target.scale.connectTo(compose_scale_mat.inputScale)
    return compose_scale_mat.outputMatrix


def main(
    module_name,
    inf,
    inf_parent,
    shape_size=(1, 1, 1),
    shape_name: ctrl_shape.CurveNameBase = ctrl_shape.CurveName.CUBE
):
    target = rig_skeleton.prepare_rig_joint(inf)    
    parent_target = rig_skeleton.get_or_create_rig_joint(inf_parent)

    ctrl_ = mue_ctrl.Control.createNode(target, "_ctrl", parent_target)
    ctrl_shape.apply_to_control(ctrl_, shape_name.value, scale=shape_size)
    constrain_S(ctrl_, target, parent_target)
    constrain_R(ctrl_, target, attr_out_scale_mat_target_parent(parent_target))
    constrain_T(ctrl_, target)

    if mue_naming.is_left(target.name()):
        module_name = "left_" + module_name
    elif mue_naming.is_right(target.name()):
        module_name = "right_" + module_name    

    settings = add_ctrl_settings.Settings()
    parent_module_target = hierarchy.find_parent_with_attr(
        target.name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    settings.set_data(
        module_target=target,
        rig_module="addControl",
        module_name=module_name,
        control = ctrl_.name(),
        parent_control=parent_control,
        target = target.name(),
        parent_target=parent_target,
        end_control=ctrl_.name(),
        control_shape_name=shape_name.value)
    
    child_targets = hierarchy.find_children_with_attr(
        target.name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, ctrl_.name())
        
@dataclass
class AddControlSettings:

    # メンバ変数にリグデータを持たせるのは、
    # インスタンス化するたびに引数を入れなきゃいけない。
    # build rig, export 2回も同じ入力作業をしなきゃならない。
    # build_data で値をアトリビュートにセットしたら、
    # その後はいつでもインスタンス化して get_data できる。

    rig_module: str = "rigModule"
    module_name: str = "moduleName"
    control: str = "control"
    parent_control: str = "parentControl"
    target: str = "target"
    parent_target: str = "parentTarget"
    end_control: str = "endControl"
    control_shape_name: str = "controlShapeName"

    def build_data(
        self,
        target,
        rig_module,
        module_name,
        control,
        parent_control,
        controlled_target: Union[str, list],
        parent_target,
        end_control,
        control_shape_name):

        if isinstance(controlled_target, list):
            controlled_target = ",".join(controlled_target)
        arg_values = list(locals().values())[2:]
        for field, arg_value in zip(fields(self), arg_values):
            long_name = getattr(self, field.name)
            target.addAttr(long_name, type="string")
            target.plug(long_name).set(arg_value)

    def get_control(self, target) -> str:
        return target.plug(self.control).get()

    def get_parent_control(self, parent_target):
        return parent_target.plug(self.end_control).get()

    def get_control_shape_name(self, target) -> str:
        return target.plug(self.control_shape_name).get()

    def get_data(self, target):
        data = {}
        for field in fields(self):
            long_name = getattr(self, field.name)
            value = target.plug(long_name).get()
            if "," in value:
                value = value.split(",")
            data[long_name] = value
        return data
    
    
def constrain_S(ctrl, target, parent_target):
    ctrl.sx.connectTo(target.sx)
    ctrl.sy.connectTo(target.sy)
    ctrl.sz.connectTo(target.sz)


def constrain_R(ctrl, target, attr_out_compose_mat_inv_parent_target_scale=None):
    mm = cm.O(cmds.createNode("multMatrix", name=ctrl.name() + "_constrainR_mm"))
    ctrl.matrixSum.connectTo(mm.matrixIn[0])

    target_jo_inv = cm.E(target.jointOrient.get()).asM().inverse()    
    if attr_out_compose_mat_inv_parent_target_scale:
        attr_out_compose_mat_inv_parent_target_scale.connectTo(mm.matrixIn[1])
        mm.matrixIn[2].set(target_jo_inv)
    else:
        mm.matrixIn[3].set(target_jo_inv)
    dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainR_dm"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target.rx)
    dm.ory.connectTo(target.ry)
    dm.orz.connectTo(target.rz)
    
    
def constrain_T(ctrl: mue_ctrl.Control, target):
    dm  = ctrl.decompose_matrix_sum()
    dm.otx.connectTo(target.tx)
    dm.oty.connectTo(target.ty)
    dm.otz.connectTo(target.tz)