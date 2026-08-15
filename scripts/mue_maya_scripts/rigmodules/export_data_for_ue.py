import json
from pathlib import Path

import maya.cmds as cmds

import cymel.main as cm

from .root import build as build_root
from .addcontrol import build as build_addCtrl
from .spine1 import build as build_spine
from .clavicle import build as build_clavicle
from .arm import build as build_arm
from .legfoot import build as build_legFoot
from .. import control_shape


def has_rig_module_attr(target):
    return cmds.attributeQuery("rigModule", node=target, exists=True)
# ここでデータを ue 用に編集して、エクスポートする。
def main(root_rig, dir_path: Path = Path("D:/mue-maya-scripts/samples/settings"), name="miku"):
    dir_path.mkdir(parents=True, exist_ok=True)
    path = dir_path / f"{name}.json"
    clear_export_file(path)
    scene_axis_is_y = cmds.upAxis(q=True, axis=True) == "y"
    modules = []
    # ------------------------------------------------------------------------------------
    # root
    # ------------------------------------------------------------------------------------
    settings = build_root.RootSettings()
    root_rig = cm.O(root_rig)
    controls = settings.get_controls(root_rig).split(",")
    control_shape_list = [cmds.listRelatives(ctrl, children=True, shapes=True)[0] for ctrl in controls]
    shape_name = settings.get_control_shape_name(root_rig)
    if scene_axis_is_y:
        shape_name = shape_name.replace("_y", "_z")     
    control_shape_size = [control_shape.get_scale(cm.O(control_shape_), shape_name) for control_shape_ in control_shape_list]
    control_shape_offset = [control_shape.get_offset(cm.O(control_shape_)) for control_shape_ in control_shape_list]

       
    data = settings.get_data(root_rig)
    data[settings.control_shape_name] = shape_name
    data["control_shape_offset"] = control_shape_offset
    data["control_shape_size"] = control_shape_size
    modules.append(data)
    print(f"{root_rig.moduleName.get()} rig module was exported.")
    for target in cmds.ls(root_rig, dag=True, type="joint"):
        target = cm.O(target)
        try:
            rig_module = target.rigModule.get()        
        except:
            continue

            
        if rig_module == "addControl":
            
            settings = build_addCtrl.AddControlSettings()
            control = settings.get_control(target)
            
            control_shape_ = cmds.listRelatives(control, children=True, shapes=True)[0]
            shape_name = settings.get_control_shape_name(target)
            if scene_axis_is_y:
                shape_name = shape_name.replace("_y", "_z")
            
            fk_control_shape_size = control_shape.get_scale(cm.O(control_shape_), shape_name)
            fk_control_shape_offset = control_shape.get_offset(cm.O(control_shape_))
            
            data = settings.get_data(target)
            data[settings.control_shape_name] = shape_name
            data["control_shape_offset"] = fk_control_shape_offset
            data["control_shape_size"] = fk_control_shape_size
            modules.append(data)
            
        
        elif rig_module == "spine":
            settings = build_spine.SpineSettings()
            shape_name = settings.get_fk_control_shape_name(target)
            if scene_axis_is_y:
                shape_name = shape_name.replace("_y", "_z")
            fk_controls = settings.get_fk_control(target).split(",")                
            fk_control_shape_list = [cmds.listRelatives(fk_ctrl, children=True, shapes=True)[0] for fk_ctrl in fk_controls]
            fk_control_shape_size = [control_shape.get_scale(cm.O(control_shape_), shape_name) for control_shape_ in fk_control_shape_list]
            fk_control_shape_offset = [control_shape.get_offset(cm.O(control_shape_)) for control_shape_ in fk_control_shape_list]
        
            data = settings.get_data(target)
            data[settings.fk_control_shape_name] = shape_name
            data["fk_control_shape_offset"] = fk_control_shape_offset
            data["fk_control_shape_size"] = fk_control_shape_size
            modules.append(data)


        elif rig_module == "clavicle":
            settings = build_clavicle.ClavicleSettings()
            shape_name = settings.get_control_shape_name(target)
            if scene_axis_is_y:
                shape_name = shape_name.replace("_y", "_z")
            controls = settings.get_controls(target).split(",")
            control_shape_list = [cmds.listRelatives(ctrl, children=True, shapes=True)[0] for ctrl in controls]
            control_shape_size = [control_shape.get_scale(cm.O(control_shape_), shape_name) for control_shape_ in control_shape_list]
            control_shape_offset = [control_shape.get_offset(cm.O(control_shape_)) for control_shape_ in control_shape_list]
            
            data = settings.get_data(target)
            data[settings.control_shape_name] = shape_name
            data["control_shape_offset"] = control_shape_offset
            data["control_shape_size"] = control_shape_size   
            
            modules.append(data)


        elif rig_module == "arm":
            settings = build_arm.ArmSettings()
            shape_name = settings.get_fk_control_shape_name(target)
            if scene_axis_is_y:
                shape_name = shape_name.replace("_y", "_z")
            fk_controls = settings.get_fk_controls(target).split(",")
            fk_control_shape_list = [cmds.listRelatives(ctrl, children=True, shapes=True)[0] for ctrl in fk_controls]
            fk_control_shape_size = [control_shape.get_scale(cm.O(control_shape_), shape_name) for control_shape_ in fk_control_shape_list]
            fk_control_shape_offset = [control_shape.get_offset(cm.O(control_shape_)) for control_shape_ in fk_control_shape_list]
            data = settings.get_data(target)
            data[settings.fk_control_shape_name] = shape_name
            data["fk_control_shape_offset"] = fk_control_shape_offset
            data["fk_control_shape_size"] = fk_control_shape_size
            modules.append(data)


        elif rig_module == "legFoot":
            settings = build_legFoot.LegFootSettings()
            shape_name = settings.get_fk_control_shape_name(target)
            if scene_axis_is_y:
                shape_name = shape_name.replace("_y", "_z")
            fk_controls = settings.get_fk_controls(target).split(",")
            fk_control_shape_list = [cmds.listRelatives(ctrl, children=True, shapes=True)[0] for ctrl in fk_controls]
            fk_control_shape_size = [control_shape.get_scale(cm.O(control_shape_), shape_name) for control_shape_ in fk_control_shape_list]
            fk_control_shape_offset = [control_shape.get_offset(cm.O(control_shape_)) for control_shape_ in fk_control_shape_list]
            data = settings.get_data(target)
            data[settings.fk_control_shape_name] = shape_name
            data["fk_control_shape_offset"] = fk_control_shape_offset
            data["fk_control_shape_size"] = fk_control_shape_size
            modules.append(data)

        print(f"{target.moduleName.get()} rig module was exported.")
    
    # sort modules list
    sorted_modules = []
    sorted_modules.append(modules.pop(0))
    for module in modules:
        for sorted_module in sorted_modules:
            if module["parentControl"] == sorted_module["endControl"]:
                sorted_modules.append(module)
        
        
    data_dict = {"modules": sorted_modules}
    
    with open(path, "w", encoding="utf-8") as f:
        json.dump(
            data_dict,
            f,
            indent=4,
            ensure_ascii=False
        )
            
        


def _export_add_control_data(
    rig_settings_path: str,
    suffix: str,
    module_name: str,
    target: str,
    parent_target: str,
    control_shape: str,
    control_scale,
    control_offset):
    # modify data for ue node 
    
    module_data = {
        "rig_module": "addControl",
        "target": target.replace(suffix, ""),
        "parent_target": parent_target.replace(suffix, ""),
        "parent_control": parent_target.replace(suffix, "") + "_ctrl",
        "module_name": module_name,
        "control_shape": control_shape,
        "control_scale": control_scale,
        "control_offset": control_offset
    }
    export_data(rig_settings_path, module_name, module_data)

def _export_chain_data(
    rig_settings_path: str,
    suffix: str,
    module_name: str,
    targets: list,
    parent_target: str):
    # modify data for ue node 
    root_target = targets[0]
    end_target = targets[-1]
    targets = [target.replace("_mue", "") for target in targets]
    parent_target = parent_target.replace("_mue", "")
    parent_control = parent_target + "_ctrl"
    control_name_list = [target + "_ctrl" for target in targets]
    module_data = {
        "rig_module": "chain",
        "module_name": module_name,
        "control_name_list": control_name_list,
        "target": root_target.replace(suffix, ""),
        "end_target": end_target.replace(suffix, ""),
        "parent_control": parent_control,
        "parent_target": parent_target,
        
    }
    export_data(rig_settings_path, module_data)

def _export_hand_data(
    rig_settings_path: str,
    target_suffix: str,
    control_suffix: str,
    module_name: str,
    root_target,
    end_target,
    parent_target: str,
    control_shape_name,
    control_shape_scale_list,
    control_shape_offset_list):
    # modify data for ue node 
    parent_target = parent_target.replace("_mue", "")
    module_data = {
        "rig_module": "hand",
        "module_name": module_name,
        "control_suffix": control_suffix,
        "target": root_target.replace(target_suffix, ""),
        "end_target": end_target.replace(target_suffix, ""),
        "parent_target": parent_target,
        "control_shape_name": control_shape_name,
        "control_shape_scale_list": control_shape_scale_list,
        "control_shape_offset_list": control_shape_offset_list
    }
    export_data(rig_settings_path, module_data)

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
        
def clear_export_file(path):
    with open(path, "w", encoding="utf-8") as f:
        json.dump({"modules": []}, f, indent=4)