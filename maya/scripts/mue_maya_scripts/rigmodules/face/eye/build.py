from dataclasses import dataclass, fields

from maya import cmds

from mue_maya_scripts.dependencies import cymel as cm

from .. import settings as face_settings
from ... import utils as rig_module_utils
from .... import control
from .... import control_shape as control_shape
from ....rigutils.sdk import main as sdk_main
from ....rigutils.sdk import settings as sdk_settings
from ....rigutils import  transform, hierarchy, rig_skeleton, naming


# TODO: (feat) eyeball の制御が手つかず
def main(inf_eyeball, infs, parent_inf, frames=None, driver_attrs=None):
    # TODO: (fix) frames=(0) だとエラー
    # TODO: (feat) editSDK=True の時のvisibilityの切り替え。
    # TODO: (fix): main_ctrl 見づらい。
    target_eyeball = rig_skeleton.prepare_rig_joint(inf_eyeball)
    targets = rig_skeleton.prepare_rig_joints(infs)
    target_parent = rig_skeleton.get_or_create_rig_joint(parent_inf)
    if naming.is_left(targets[0].name()):
        module_name = "left_eye"
    elif naming.is_right(targets[0].name()):
        module_name = "right_eye"
    else:
        module_name = "eye"
    setup_grp_name = f"{module_name}_setup_grp"  
    setup_grp = cm.O(cmds.createNode("transform", name=setup_grp_name))
    root_rig = hierarchy.find_top_parent(target_parent)
    cmds.parent(setup_grp, root_rig)
    # main control
    main_ctrl = control.Control.createNode(target_eyeball, "_ctrl", target_parent)
    radius = transform.get_distance(target_eyeball, targets[0])
    control_shape.apply_to_control(
        main_ctrl, "square_z", scale=(radius * 1.5, radius * 1.5, 1), offset=(0, 0, 1), world_axis=True)

    main_ctrl.addAttr(
        longName="blink", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    main_ctrl.addAttr(
        longName="wide", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    main_ctrl.addAttr(
        longName="squint", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    main_ctrl.addAttr(
        longName="editSDK", attributeType="bool", keyable=False, defaultValue=0)
    cmds.setAttr(main_ctrl.editSDK.name(), e=True, channelBox=True)
    main_ctrl.editSDK.connectTo(setup_grp.visibility)

    # tweak controls
    rev = cm.O(cmds.createNode("reverse"))
    shape_size = (0.25, 0.25, 1)
    all_tweak_ctrls = []
    all_tweak_ctrls.append(main_ctrl.name())
    tweak_ctrl_shape = "octagon_z"
    for target in targets:
        ctrl_ = control.Control.createNode(target, "_ctrl", main_ctrl)
        control_shape.apply_to_control(
            ctrl_, tweak_ctrl_shape, scale=shape_size, world_axis=True)
        all_tweak_ctrls.append(ctrl_.name())

        sdk_ctrl = control.Control.createNode(target, "_sdk_ctrl", setup_grp)
        control_shape.apply_to_control(
            sdk_ctrl, tweak_ctrl_shape, scale=shape_size, world_axis=True)
        if frames:
            retarget_parent_constraint(target, sdk_ctrl, frames)
        sdk_ctrl_constrain_ctrl_dst(sdk_ctrl, ctrl_.dst)
        ctrl_constrain_target(main_ctrl, ctrl_, sdk_ctrl, target, target_parent)

        driver_type = sdk_settings.DriverType.ADD_ATTR_DOUBLE
        sdk_main.initialize_sdk(main_ctrl.blink, sdk_ctrl, driver_type, t=True)
        sdk_main.initialize_sdk(main_ctrl.wide, sdk_ctrl, driver_type, t=True)
        sdk_main.initialize_sdk(main_ctrl.squint, sdk_ctrl, driver_type, t=True)

        sdk_main.initialize_sdk(main_ctrl.blink, sdk_ctrl, driver_type, r=True)
        sdk_main.initialize_sdk(main_ctrl.wide, sdk_ctrl, driver_type, r=True)
        sdk_main.initialize_sdk(main_ctrl.squint, sdk_ctrl, driver_type, r=True)

        sdk_main.initialize_sdk(main_ctrl.blink, sdk_ctrl, driver_type, s=True)
        sdk_main.initialize_sdk(main_ctrl.wide, sdk_ctrl, driver_type, s=True)
        sdk_main.initialize_sdk(main_ctrl.squint, sdk_ctrl, driver_type, s=True)
        rev.outputX.connectTo(ctrl_.visibility)

    main_ctrl.editSDK.connectTo(rev.inputX)

    # -------------------------------------------------------------------------
    # Finalize
    # -------------------------------------------------------------------------
    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)
    rig_module_utils.lock_and_hide_setup_visibility_attr(setup_grp)
    settings = face_settings.Settings()
    parent_module_target = hierarchy.find_parent_with_attr(
        target_eyeball.name(),
        "rigModule"
    )
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    settings.set_data(
        target_eyeball,
        rig_module="eye",
        module_name=module_name,
        controls=all_tweak_ctrls,
        parent_control=parent_control,
        target=[target.name() for target in [target_eyeball] + targets],
        parent_target=target_parent,
        end_control=main_ctrl,
        control_shape_name=tweak_ctrl_shape
    )

    child_targets = hierarchy.find_children_with_attr(
        target_eyeball.name(),
        "rigModule"
    )
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, main_ctrl.name())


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
