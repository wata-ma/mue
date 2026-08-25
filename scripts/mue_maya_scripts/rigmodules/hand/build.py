from math import exp

from maya import cmds

import cymel.main as cm

import json
from pathlib import Path
from .. import export_data_for_ue


import scripts.mue_maya_scripts.rigutils.sdks.sdk as sdk
import mue_maya_scripts.rigutils.transform as mue_transform
import mue_maya_scripts.riggimmicks.target as mue_target
import mue_maya_scripts.riggimmicks.fkSDKChain as mue_fk_sdk_chain
from mue_maya_scripts.rigmodules import settings_attr

from . import controls as mue_hand_ctrls

def main(targets_root, target_parent, naming):
    setup_grp = _create_setup_grp(target_parent.name() + "_setup_grp", target_parent)
    sdk_driver_ctrl = mue_hand_ctrls.create_sdk_driver_control(targets_root[0], target_parent, naming)
    
    sdk_driver_ctrl.addAttr(longName="fist", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    sdk_driver_ctrl.addAttr(longName="spread", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    sdk_driver_ctrl.addAttr(longName="open", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    sdk_driver_ctrl.addAttr(longName="editSDK", attributeType="bool", keyable=False, defaultValue=0)
    cmds.setAttr(sdk_driver_ctrl.editSDK.name(), e=True, channelBox=True)
    sdk_driver_ctrl.editSDK.connectTo(setup_grp.visibility)
    if naming.is_left(targets_root[0].name()):
        module_name = "left_hand"
    elif naming.is_right(targets_root[0].name()):
        module_name = "right_hand"
    
    targets_list = []
    for target_root in targets_root:
        targets_ = [target_root.name()] + cmds.listRelatives(target_root, allDescendents=True, type="joint")[::-1]
        targets = [cm.nt.Joint(target) for target in targets_]
        targets_list.append(targets)
        targets_sdk = mue_target.duplicate_target_chain(target_root.name())
        cmds.parent(targets_sdk[0], setup_grp)

        ctrls = mue_hand_ctrls.create(targets, target_parent)
        rev = cm.O(cmds.createNode("reverse"))
        sdk_driver_ctrl.editSDK.connectTo(rev.inputX)

        for ctrl_ in ctrls:
            rev.outputX.connectTo(ctrl_.visibility)
        mue_hand_ctrls.apply_curves(ctrls, naming)

        # SDK
        ctrls_sdk = mue_hand_ctrls.create_sdk(targets_sdk, setup_grp)
        mue_hand_ctrls.apply_curves(ctrls_sdk, naming, "octagon")

        mue_fk_sdk_chain.build(ctrls, ctrls_sdk, targets, targets_sdk, target_parent, setup_grp)

        for ctrl_sdk in ctrls_sdk:
            sdk.initialize_sdk(sdk_driver_ctrl.fist, ctrl_sdk, r=True)
            sdk.initialize_sdk(sdk_driver_ctrl.spread, ctrl_sdk, r=True)
            sdk.initialize_sdk(sdk_driver_ctrl.open, ctrl_sdk, r=True)
    
    with open(Path(__file__).parent.parent / "settings_path.json", "r" ) as f:
        data = json.load(f)
    hand_file_path = Path(data["dir_path"]) / ("rig_modules/left_hand.json")
    hand_file_path.touch(exist_ok=True)
    export_data_for_ue.clear_export_file(hand_file_path)
    for targets in targets_list:
        data = create_finger_data("_mue", module_name, targets[0], targets[-1], target_parent, "octagon")
        export_data_for_ue.export_data(hand_file_path, data)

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
    return setup_grp