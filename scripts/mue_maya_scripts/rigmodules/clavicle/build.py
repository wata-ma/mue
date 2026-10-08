    
from dataclasses import dataclass, fields

import maya.cmds as cmds

import cymel.main as cm

from . import controls as mue_clavicle_ctrls
from .. import utils as rig_module_utils
from ...rigutils import hierarchy, rig_skeleton
from ...rigutils import naming as mue_naming
from ...riggimmicks import aim as mue_aim


def main(inf_root, inf_end, inf_parent):
    target_root = rig_skeleton.prepare_rig_joint(inf_root)
    target_end = rig_skeleton.prepare_rig_joint(inf_end)
    target_parent = rig_skeleton.get_or_create_rig_joint(inf_parent)
    
    if mue_naming.is_left(target_root.name()):
        module_name = "left_" + "clavicle"
    elif mue_naming.is_right(target_root.name()):
        module_name = "right_" + "clavicle"
    else:
        module_name = "clavicle"
    
    ctrl_root, ctrl_end = mue_clavicle_ctrls.create(target_root, target_end, target_parent)
    root_shape_name = "ik_effector"
    end_shape_name = "cuboid_flat"
    mue_clavicle_ctrls.apply_curves(ctrl_root, ctrl_end, root_shape_name, end_shape_name)
    cmds.matchTransform(ctrl_end.offset, target_root, rotation=True)
    cmds.makeIdentity(ctrl_end.offset, apply=True)
    ctrl_end.addAttr(longName="twist", attributeType="double", defaultValue=0.0, keyable=True)
    mue_aim.build(ctrl_root, ctrl_end, target_root, target_parent, ctrl_end.twist)
    ctrl_root.sx.connectTo(target_root.sx)
    ctrl_root.sy.connectTo(target_root.sy)
    ctrl_root.sz.connectTo(target_root.sz)

    mue_clavicle_ctrls.lock_and_hide_unused_attributes(ctrl_root, ctrl_end)
    settings = ClavicleSettings()
    parent_module_target = hierarchy.find_parent_with_attr(target_root.name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    settings.build_data(
        target_root=target_root,
        
        rig_module="clavicle",
        module_name=module_name,

        parent_target=target_parent,        
        parent_control=parent_control,

        controlled_target = target_root.name(),                
        controls = [ctrl_root.name(), ctrl_end.name()],
        control_shape_name=root_shape_name,

        end_target=target_end,
        end_control=ctrl_root.name(),
        end_control_shape=end_shape_name)
    child_targets = hierarchy.find_children_with_attr(target_root.name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, ctrl_root.name())


@dataclass
class ClavicleSettings:

    # メンバ変数にリグデータを持たせるのは、
    # インスタンス化するたびに引数を入れなきゃいけない。
    # build rig, export 2回も同じ入力作業をしなきゃならない。
    # build_data で値をアトリビュートにセットしたら、
    # その後はいつでもインスタンス化して get_data できる。

    rig_module: str = "rigModule"
    module_name: str = "moduleName"
    parent_control: str = "parentControl"
    parent_target: str = "parentTarget"

    target: str = "target"
    control: str = "control"
    control_shape_name: str = "controlShapeName"
    
    end_target: str = "endTarget"
    end_control: str = "endControl"
    end_control_shape: str = "endControlShapeName"



    def build_data(
        self,
        target_root,

        rig_module,
        module_name,
        parent_control,
        parent_target,

        controlled_target: str,
        controls,
        control_shape_name,
        
        end_target,
        end_control,
        end_control_shape):
    
        controls =  ",".join(controls)
        arg_values = list(locals().values())[2:]
        for field, arg_value in zip(fields(self), arg_values):
            long_name = getattr(self, field.name)
            target_root.addAttr(long_name, type="string")
            target_root.plug(long_name).set(arg_value)


    def get_controls(self, target) -> list:
        return target.plug(self.control).get().split(",")

    def get_control_shape_names(self, target) -> list:
        return [
            target.plug(self.control_shape_name).get(),
            target.plug(self.end_control_shape).get()]

    def get_parent_control(self, parent_target) -> str:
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