from dataclasses import dataclass, fields

from maya import cmds

import cymel.main as cm

import json

from . import controls as mue_hand_ctrls
from .. import utils as rig_module_utils
from ...import control_shape
from ...rigutils import hierarchy, rig_skeleton
from ...rigutils import naming as mue_naming
from ...rigutils import transform as mue_transform
from ...rigutils.sdk import main as sdk
from ...rigutils.sdk import settings as sdk_settings

from ...riggimmicks import target as mue_target
from ...riggimmicks import fkSDKChain as mue_fk_sdk_chain



def main(fingers_root_inf, inf_parent):
    target_parent = rig_skeleton.get_or_create_rig_joint(inf_parent)
    setup_grp = _create_setup_grp(target_parent.name() + "_setup_grp", target_parent)
    sdk_driver_ctrl = mue_hand_ctrls.create_sdk_driver_control(fingers_root_inf[0], target_parent)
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

    sdk_driver_ctrl.addAttr(
        longName="fist",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    sdk_driver_ctrl.addAttr(
        longName="spread",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    sdk_driver_ctrl.addAttr(
        longName="open",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    sdk_driver_ctrl.addAttr(
        longName="editSDK", attributeType="bool", keyable=False, defaultValue=0)
    cmds.setAttr(sdk_driver_ctrl.editSDK.name(), e=True, channelBox=True)
    sdk_driver_ctrl.editSDK.connectTo(setup_grp.visibility)
    
    finger_chains_ls = []    # 全ての index , middle, ring... のジョイントを格納する。
    finger_ctrls_ls = []
    shape_name = "cuboid_tall"
    for finger_root_inf in fingers_root_inf:
        descendents = cmds.listRelatives(
            finger_root_inf,
            allDescendents=True,
            type="joint"
        )[::-1]
        finger_chain_inf_ = [finger_root_inf.name()] + descendents
        finger_chain_rig_ = rig_skeleton.prepare_rig_joints(finger_chain_inf_)
        finger_chain_rig = [cm.nt.Joint(target) for target in finger_chain_rig_]
        finger_chains_ls.append(finger_chain_rig)
        finger_chain_sdk = mue_target.duplicate_target_chain(finger_root_inf.name())
        cmds.parent(finger_chain_sdk[0], setup_grp)

        ctrls = mue_hand_ctrls.create(finger_chain_rig, target_parent)
        finger_ctrls_ls.append(ctrls)
        rev = cm.O(cmds.createNode("reverse"))
        sdk_driver_ctrl.editSDK.connectTo(rev.inputX)

        for ctrl_ in ctrls:
            rev.outputX.connectTo(ctrl_.visibility)
        mue_hand_ctrls.apply_curves(ctrls, shape_name)

        # SDK
        ctrls_sdk = mue_hand_ctrls.create_sdk(finger_chain_sdk, setup_grp)
        sdk_shapes = mue_hand_ctrls.apply_curves(ctrls_sdk, "octagon")
        for shape in sdk_shapes:
            control_shape.set_shapes_color(control_shape.OverrideColor.LIGHT_BLUE, shape)

        mue_fk_sdk_chain.build(
            ctrls, ctrls_sdk, finger_chain_rig, finger_chain_sdk, target_parent, setup_grp)
        driver_type = sdk_settings.DriverType.ADD_ATTR_DOUBLE
        for ctrl_sdk in ctrls_sdk:
            sdk.initialize_sdk(sdk_driver_ctrl.fist, ctrl_sdk, driver_type, r=True)
            sdk.initialize_sdk(sdk_driver_ctrl.spread, ctrl_sdk, driver_type, r=True)
            sdk.initialize_sdk(sdk_driver_ctrl.open, ctrl_sdk, driver_type, r=True)
    
    if mue_naming.is_left(fingers_root_inf[0].name()):
        module_name = "left_hand"
    elif mue_naming.is_right(fingers_root_inf[0].name()):
        module_name = "right_hand"

    for finger_ctrls, finger_chain_rig in zip(finger_ctrls_ls, finger_chains_ls):
        settings = FingerSettings()
        parent_module_target = hierarchy.find_parent_with_attr(
            finger_chain_rig[0].name(), "rigModule")
        parent_control = settings.get_parent_control(cm.O(parent_module_target))
        
        module_target = finger_chain_rig[-1]
        end_ctrl = finger_ctrls[-1]
        settings.build_data(
            rig_module="hand",
            module_name=module_name,
            root_target=finger_chain_rig[0],
            module_target=module_target,
            controls=[ctrl.name() for ctrl in finger_ctrls],
            end_control=finger_ctrls[-1].name(),
            parent_control=parent_control,
            parent_target=target_parent.name(),
            control_shape_name=shape_name
        )
        child_targets = hierarchy.find_children_with_attr(
            module_target.name(), "rigModule")
        if not child_targets:
            pass
        rig_module_utils.update_child_rig_parent_controls(child_targets, end_ctrl.name())
    rig_module_utils.lock_and_hide_setup_visibility_attr(setup_grp)


@dataclass
class FingerSettings:

    # メンバ変数にリグデータを持たせるのは、
    # インスタンス化するたびに引数を入れなきゃいけない。
    # build rig, export 2回も同じ入力作業をしなきゃならない。
    # build_data で値をアトリビュートにセットしたら、
    # その後はいつでもインスタンス化して get_data できる。

    rig_module: str = "rigModule"
    module_name: str = "moduleName"

    target: str = "target"
    end_target: str = "endTarget"
    controls: str = "controls"
    end_control: str = "endControl"
    parent_control: str = "parentControl"
    parent_target: str = "parentTarget"    
    control_shape_name: str = "controlShapeName"

    def build_data(
        self,
        
        rig_module,
        module_name,
        root_target,
        module_target,
        controls,
        end_control,
        parent_control,
        parent_target,
        control_shape_name):
        
        controls = ",".join(controls)
        arg_values = list(locals().values())[1:]
        for field, arg_value in zip(fields(self), arg_values):
            long_name = getattr(self, field.name)
            module_target.addAttr(long_name, type="string")
            module_target.plug(long_name).set(arg_value)


    def get_control_shape_name(self, end_target) -> str:
        return end_target.plug(self.control_shape_name).get()


    def get_controls(self, end_target) -> str:
        return end_target.plug(self.controls).get()


    def get_parent_control(self, parent_target):
        return parent_target.plug("endControl").get()


    def get_data(self, end_target):
        data = {}
        for field in fields(self):
            long_name = getattr(self, field.name)
            value = end_target.plug(long_name).get()
            if "," in value:
                value = value.split(",")
            data[long_name] = value
        return data




def create_finger_data(
    target_suffix: str,
    module_name: str,
    root_target,
    end_target,
    parent_target: str,
    control_shape_name):
    # modify data for ue node 
    
    return {
        "module_name": module_name,
        "target": root_target.name().replace(target_suffix, ""),
        "end_target": end_target.name().replace(target_suffix, ""),
        "parent_target": parent_target.name().replace(target_suffix, ""),
        "control_shape_name": control_shape_name
    }

def export_data(rig_settings_path, module_data):
    try:
        # 既存ファイルを読む
        with open(rig_settings_path, "r", encoding="utf-8") as f:
            file = json.load(f)

    except (FileNotFoundError, json.JSONDecodeError):
        # 初回生成
        file = {
            "modules": []
        }

    # module追加
    file["modules"].append(module_data)

    # 保存
    with open(rig_settings_path, "w", encoding="utf-8") as f:
        json.dump(
            file,
            f,
            indent=4,
            ensure_ascii=False
        )
             
def duplicate_target_chain(target_root, suffix="_sdk"):
    target_chain = [target_root] + cmds.listRelatives(target_root, ad=True, type="joint")[::-1]
    targets_dup = []
    for target in target_chain:
        name = target + suffix
        mue_transform.duplicate(target, name)
        targets_dup.append(name)
    for i, target in enumerate(targets_dup[1:]):
        cmds.parent(target, targets_dup[i])
    return targets_dup


def _create_setup_grp(name, target_parent):
    setup_grp = cm.nt.Transform(cmds.createNode("transform", name=name))
    cmds.matchTransform(setup_grp, target_parent)
    rig_root = hierarchy.find_top_parent(target_parent)
    cmds.parent(setup_grp, rig_root)
    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)
    return setup_grp