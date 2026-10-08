from dataclasses import dataclass, fields

from maya import cmds

import cymel.main as cm
from ... import utils as rig_module_utils

from .... import control as mue_ctrl
from .... import control_shape as control_shape

from ....rigutils import hierarchy, rig_skeleton
from ....rigutils import naming as mue_naming
from ....rigutils.sdk import main as sdk
from ....rigutils.sdk import settings as sdk_settings


# TODO: (feat) eyeball の制御が手つかず
@dataclass
class Settings:

    # メンバ変数にリグデータを持たせるのは、
    # インスタンス化するたびに引数を入れなきゃいけない。
    # build rig, export 2回も同じ入力作業をしなきゃならない。
    # build_data で値をアトリビュートにセットしたら、
    # その後はいつでもインスタンス化して get_data できる。

    rig_module: str = "rigModule"
    module_name: str = "moduleName"
    controls: str = "control"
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
        controls: list,
        parent_control,
        targets: list,
        parent_target,
        end_control,
        control_shape_name):
        
        controls =  ",".join(controls)
        targets = ",".join(targets)
        
        arg_values = list(locals().values())[2:]
        for field, arg_value in zip(fields(self), arg_values):
            long_name = getattr(self, field.name)
            target.addAttr(long_name, type="string")
            target.plug(long_name).set(arg_value)


    def get_control_shape_name(self, target):
        return target.plug(self.control_shape_name).get()
    
    
    def get_parent_control(self, parent_target):
        return parent_target.plug(self.end_control).get()

    
    def get_control(self, target) -> str:
        return target.plug(self.controls).get()
    
    
    def get_data(self, target):
        data = {}
        for field in fields(self):
            long_name = getattr(self, field.name)
            value = target.plug(long_name).get()
            if "," in value:
                value = value.split(",")
            data[long_name] = value
        return data


def main(infs, parent_inf, frames=None, driver_attrs=None):
    # TODO: (fix) frames=(0) だとエラー
    # TODO: (feat) editSDK=True の時のvisibilityの切り替え。
    # TODO: (fix): main_ctrl 見づらい。
    targets = rig_skeleton.prepare_rig_joints(infs)
    parent_target = rig_skeleton.get_or_create_rig_joint(parent_inf)
    if mue_naming.is_left(targets[0].name()):
        module_name = "left_eyebrow"
    elif mue_naming.is_right(targets[0].name()):
        module_name = "right_eyebrow"
    else:
        module_name = "eyebrow"
    setup_grp_name = f"{module_name}_setup_grp"
            
    setup_grp = cm.O(cmds.createNode("transform", name=setup_grp_name))
    rig_root = hierarchy.find_top_parent(parent_target)
    cmds.parent(setup_grp, rig_root)

    # main control
    target_end_in = targets[0]
    target_end_out = targets[-1]

    vec_target_end_out = cm.Vector(target_end_out.worldMatrix.get().asT())
    vec_target_end_in = cm.Vector(target_end_in.worldMatrix.get().asT())


    main_target_pos = (vec_target_end_in + vec_target_end_out) * 0.5
    main_target = cm.O(cmds.createNode("transform", name=targets[0].name() + "_main"))
    main_target.t.set(main_target_pos)
    main_ctrl = mue_ctrl.Control.createNode(main_target, "_ctrl", parent_target)
    cmds.delete(main_target)

    main_ctrl.addAttr(
        longName="up",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    main_ctrl.addAttr(
        longName="down",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    main_ctrl.addAttr(
        longName="inUp",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    main_ctrl.addAttr(
        longName="outUp",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    main_ctrl.addAttr(
        longName="editSDK", attributeType="bool", keyable=False, defaultValue=0)
    cmds.setAttr(main_ctrl.editSDK.name(), e=True, channelBox=True)
    main_ctrl.editSDK.connectTo(setup_grp.visibility)


    len_out_to_in = (vec_target_end_out - vec_target_end_in).length()
    control_shape.apply_to_control(
        main_ctrl,
        "square_z",
        scale=(len_out_to_in * 0.5, len_out_to_in * 0.25, 1),
        world_axis=True)
    shape_size = (0.25, 0.25, 1)
    rev = cm.O(cmds.createNode("reverse"))
    driver_type = sdk_settings.DriverType.ADD_ATTR_DOUBLE
    ctrls = []
    ctrl_shape = "octagon_z"
    for target in targets:
        ctrl_ = mue_ctrl.Control.createNode(target, "_ctrl", main_ctrl)
        ctrls.append(ctrl_.name())
        control_shape.apply_to_control(ctrl_, ctrl_shape, scale=shape_size, world_axis=True)
        
        sdk_ctrl = mue_ctrl.Control.createNode(target, "_sdk_ctrl", setup_grp)
        control_shape.apply_to_control(sdk_ctrl, ctrl_shape, scale=shape_size, world_axis=True)
        if frames:
            retarget_parent_constraint(target, sdk_ctrl, frames)
        sdk_ctrl_constrain_ctrl_dst(sdk_ctrl, ctrl_.dst)
        ctrl_constrain_target(main_ctrl, ctrl_, sdk_ctrl, target, parent_target)
        sdk.initialize_sdk(main_ctrl.up, sdk_ctrl, driver_type, t=True)
        sdk.initialize_sdk(main_ctrl.down, sdk_ctrl, driver_type, t=True)
        sdk.initialize_sdk(main_ctrl.inUp, sdk_ctrl, driver_type, t=True)
        sdk.initialize_sdk(main_ctrl.outUp, sdk_ctrl, driver_type, t=True)

        sdk.initialize_sdk(main_ctrl.up, sdk_ctrl, driver_type, r=True)
        sdk.initialize_sdk(main_ctrl.down, sdk_ctrl, driver_type, r=True)
        sdk.initialize_sdk(main_ctrl.inUp, sdk_ctrl, driver_type, r=True)
        sdk.initialize_sdk(main_ctrl.outUp, sdk_ctrl, driver_type, r=True)

        sdk.initialize_sdk(main_ctrl.up, sdk_ctrl, driver_type, s=True)
        sdk.initialize_sdk(main_ctrl.down, sdk_ctrl, driver_type, s=True)
        sdk.initialize_sdk(main_ctrl.inUp, sdk_ctrl, driver_type, s=True)
        sdk.initialize_sdk(main_ctrl.outUp, sdk_ctrl, driver_type, s=True)
        rev.outputX.connectTo(ctrl_.visibility)

    main_ctrl.editSDK.connectTo(rev.inputX)

    # -------------------------------------------------------------------------
    # Finalize
    # -------------------------------------------------------------------------
    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)
    rig_module_utils.lock_and_hide_setup_visibility_attr(setup_grp)
    settings = Settings()
    parent_module_target = hierarchy.find_parent_with_attr(targets[0].name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    settings.build_data(
        targets[0],
        "eyebrow",
        module_name,
        ctrls,
        parent_control,
        [target.name() for target in targets],
        parent_target,
        main_ctrl,
        ctrl_shape
    )

    child_targets = hierarchy.find_children_with_attr(
        targets[0].name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, main_ctrl.name())

def retarget_parent_constraint(inf, ctrl, frames):
    
    current_time = cmds.currentTime(query=True)
    cmds.currentTime(0)
    # ctrl が現在のフレームで値が入っていると、その値でkeyframeが打たれてしまう。
    # しかし、ctrl じゃなくてinf の場合、makeIdentity 出来ない。
    #cmds.makeIdentity(ctrl, apply=False)
    cmds.setKeyframe(ctrl)

    for frame in frames:
        cmds.currentTime(frame)
        cmds.matchTransform(ctrl, inf)
        cmds.setKeyframe(ctrl)

    cmds.currentTime(current_time)


def sdk_ctrl_constrain_ctrl_dst(sdk_ctrl, ctrl_dst):
    sdk_ctrl.tx.connectTo(ctrl_dst.tx)
    sdk_ctrl.ty.connectTo(ctrl_dst.ty)
    sdk_ctrl.tz.connectTo(ctrl_dst.tz)
    sdk_ctrl.rx.connectTo(ctrl_dst.rx)
    sdk_ctrl.ry.connectTo(ctrl_dst.ry)
    sdk_ctrl.rz.connectTo(ctrl_dst.rz)
    sdk_ctrl.sx.connectTo(ctrl_dst.sx)
    sdk_ctrl.sy.connectTo(ctrl_dst.sy)
    sdk_ctrl.sz.connectTo(ctrl_dst.sz)
    

def ctrl_constrain_target(main_ctrl, ctrl, ctrl_sdk, target, ctrl_parent):
    # この関数実行前は、target にはanim node が接続されている。
    # T
    mm_pos = cm.O(cmds.createNode("multMatrix", name=ctrl + "_posConstraint_mm"))

    ctrl.matrixSum.connectTo(mm_pos.matrixIn[0])
    main_ctrl.matrixSum.connectTo(mm_pos.matrixIn[1])
    dm_pos = cm.O(cmds.createNode("decomposeMatrix", name=ctrl + "_posConstraint_dm"))
    mm_pos.matrixSum.connectTo(dm_pos.inputMatrix)
    # anim node が接続されているから、force=True にしないとエラーになる。
    cmds.connectAttr(dm_pos.outputTranslateX.name(), target.translateX.name(), force=True)
    cmds.connectAttr(dm_pos.outputTranslateY.name(), target.translateY.name(), force=True)
    cmds.connectAttr(dm_pos.outputTranslateZ.name(), target.translateZ.name(), force=True)
    # R
    mm_rot = cm.O(cmds.createNode("multMatrix", name=ctrl + "_rotConstraint_mm"))
    ctrl.matrixSum.connectTo(mm_rot.matrixIn[0])
    main_ctrl.matrixSum.connectTo(mm_rot.matrixIn[1])

    compose_s_mat = cm.O(cmds.createNode("composeMatrix", name=ctrl_parent + "_preventShear_cm"))
    ctrl_parent.scale.connectTo(compose_s_mat.inputScale)
    compose_s_mat.outputMatrix.connectTo(mm_rot.matrixIn[2])

    jo = target.jointOrient.get()
    inv_jo_mat = cm.E(jo).asM().inverse()
    mm_rot.matrixIn[3].set(inv_jo_mat)

    dm_rot = cm.O(cmds.createNode("decomposeMatrix", name=ctrl + "_rotConstraint_dm"))
    mm_rot.matrixSum.connectTo(dm_rot.inputMatrix)
    cmds.connectAttr(dm_rot.outputRotateX.name(), target.rotateX.name(), force=True)
    cmds.connectAttr(dm_rot.outputRotateY.name(), target.rotateY.name(), force=True)
    cmds.connectAttr(dm_rot.outputRotateZ.name(), target.rotateZ.name(), force=True)
    
    # S
    # TODO: multiply divide の名前
    # 3つのコントローラのlocal scale を掛けるだけ
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl.scale.connectTo(md.input1)
    ctrl_sdk.scale.connectTo(md.input2)

    md1 = cm.O(cmds.createNode("multiplyDivide"))
    md.output.connectTo(md1.input1)
    main_ctrl.scale.connectTo(md1.input2)

    md1.ox.connectTo(target.sx)
    md1.oy.connectTo(target.sy)
    md1.oz.connectTo(target.sz)


def convert_anim_curve_to_sdk(sdk_ctrl, frames, driver_attr):
    pass


def delete_rig(ctrl_ls, sdk_ctrl_ls, target_ls, frames):
    # TODO: リグ削除時にアニメーションが消えちゃうから、ctrl→target のリターゲットも必要。
    #       pair blend が勝手に生成される。
    #       rotation のみつながっている。
    #       pair blend を削除したら、anim node が自動的にtarget に接続される。
    #       target に、blend decompose matrix というアトリビュートが追加される。
    for sdk, target in zip(sdk_ctrl_ls, target_ls):
        retarget_parent_constraint(sdk, target, frames)
        cmds.delete(sdk)
    for ctrl in ctrl_ls:
        cmds.delete(ctrl)
        # delete pair blend node


# TODO: build 後anim curve node が残る。


def export_control_shapes():
# TODO: build 後、shapes を調整→delete_rig()したら、せっかく調整したshapes を削除することになる。
#       shapes を外部に保存する。
    pass


def import_control_shapes():
    pass
