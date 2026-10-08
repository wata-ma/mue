
    
from dataclasses import dataclass, fields

import maya.cmds as cmds

import cymel.main as cm

from ...validator import influence_skeleton as influence_skeleton_validator
from ...validator import root as root_validator
from ...rigutils import rig_skeleton
import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.control_shape as ctrl_shape


def main(inf_root):
    influence_skeleton_validator.validate(inf_root)
    root_validator.validate(inf_root)
    rig_root = rig_skeleton.get_or_create_rig_joint(inf_root, inf_root=inf_root)
    rig_root = cm.O(rig_root.rename(":rig_root"))

    ctrls_root = mue_ctrl.create_controls_root()
    ctrl_root = ctrls_root[0]
    ctrl_global = ctrls_root[1]
    ctrl_local = ctrls_root[2]
    scene_axis_is_y = cmds.upAxis(q=True, axis=True) == "y"
    if scene_axis_is_y:
        shape = "octagon_y"
    else:
        shape = "octagon_z"
    ctrl_shape.apply_to_control(
        ctrl_root, shape, scale=(17, 17, 17), world_axis=False)
    ctrl_shape.apply_to_control(
        ctrl_global, shape, scale=(170, 170, 170), world_axis=False)
    ctrl_shape.apply_to_control(
        ctrl_local, shape, scale=((170 + 17)/2, (170 + 17)/2, (170 + 17)/2), world_axis=False)
    
    mm = cm.O(cmds.createNode("multMatrix"))
    root_rot_mat = (cm.M(rig_root.worldMatrix.get()).asE()).asM()
    mm.matrixIn[0].set(root_rot_mat)
    ctrl_local.worldMatrix.connectTo(mm.matrixIn[1])
    
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.otx.connectTo(rig_root.tx)
    dm.oty.connectTo(rig_root.ty)
    dm.otz.connectTo(rig_root.tz)

    dm.orx.connectTo(rig_root.rx)
    dm.ory.connectTo(rig_root.ry)
    dm.orz.connectTo(rig_root.rz)

    # scale
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl_root.s.connectTo(md.input1)

    ctrl_global.s.connectTo(md.input2)
    md1 = cm.O(cmds.createNode("multiplyDivide"))
    md.output.connectTo(md1.input1)
    ctrl_local.s.connectTo(md1.input2)

    md1.ox.connectTo(rig_root.sx)
    md1.oy.connectTo(rig_root.sy)
    md1.oz.connectTo(rig_root.sz)
    cmds.createNode("transform", name="control_rig")
    cmds.parent(ctrl_root, "control_rig")
    rig_root_parent = cmds.listRelatives(rig_root, parent=True) or []
    if rig_root_parent:
        if not rig_root_parent[0] == "control_rig":
            cmds.parent(rig_root, "control_rig")    
    if not rig_root_parent:
        cmds.parent(rig_root, "control_rig")
    settings = RootSettings()
    settings.build_data(
        target=rig_root,
        rig_module="root",
        module_name="root",
        controls = [ctrl_root.name(), ctrl_global.name(), ctrl_local.name()],
        controlled_target = rig_root.name(),
        end_control=ctrl_local.name(),
        control_shape_name=shape)




@dataclass
class RootSettings:

    # メンバ変数にリグデータを持たせるのは、
    # インスタンス化するたびに引数を入れなきゃいけない。
    # build rig, export 2回も同じ入力作業をしなきゃならない。
    # build_data で値をアトリビュートにセットしたら、
    # その後はいつでもインスタンス化して get_data できる。

    rig_module: str = "rigModule"
    module_name: str = "moduleName"
    control: str = "control"
    target: str = "target"
    end_control: str = "endControl"
    control_shape_name: str = "controlShapeName"

    def build_data(
        self,
        target,
        rig_module,
        module_name,
        controls,
        controlled_target: str,
        end_control,
        control_shape_name):
        controls =  ",".join(controls)
        arg_values = list(locals().values())[2:]
        for field, arg_value in zip(fields(self), arg_values):
            long_name = getattr(self, field.name)
            target.addAttr(long_name, type="string")
            target.plug(long_name).set(arg_value)

    def get_controls(self, target) -> str:
        return target.plug(self.control).get()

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
    