import json
from pathlib import Path

import maya.cmds as cmds

import cymel.main as cm

from . import settings_attr
from .. import control_shape

# ここでデータを ue 用に編集して、エクスポートする。
def main(root_rig, settings_dir: Path = Path("D:\mue-maya-scripts\samples\settings")):
    rig_module_settings_dir = settings_dir / "rig_modules"
    rig_module_settings_dir.mkdir(parents=True, exist_ok=True)

    add_control_file_path = rig_module_settings_dir / ("add_control.json")
    add_control_file_path.touch(exist_ok=True)

    chain_file_path = rig_module_settings_dir / ("chain.json")
    chain_file_path.touch(exist_ok=True)
    _clear_export_file(add_control_file_path)
    _clear_export_file(chain_file_path)
    scene_axis_is_y = cmds.upAxis(q=True, axis=True) == "y"
    for target in cmds.ls(root_rig, dag=True, type="joint"):
        target = cm.O(target)
        if not settings_attr.has_settings_attr(target):
            continue
        shape_name = target.controlShape.get()
        control_shape_ = cmds.listRelatives(target.control.get(), children=True, shapes=True)[0]
        shape_size = control_shape.get_scale(cm.O(control_shape_), shape_name)
        shape_offset = control_shape.get_offset(cm.O(control_shape_))
        if scene_axis_is_y:
            shape_name = shape_name.replace("_y", "_z")
        if target.rigModule.get() == "addControl":
            _export_add_control_data(
                add_control_file_path,
                "_mue",
                target.moduleName.get(),
                target.target.get(),
                target.parentTarget.get(),
                shape_name,
                shape_size,
                shape_offset)
            
        
        elif target.rigModule.get() == "chain":
            _export_chain_data(
                chain_file_path,
                "_mue",
                target.moduleName.get(),
                target.targets.get().split(","),
                target.parentTarget.get())
        print(f"{target.moduleName.get()} rig module was exported.")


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
    _export(rig_settings_path, module_name, module_data)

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
    _export(rig_settings_path, module_name, module_data)

def _export(rig_settings_path, module_name, module_data):
    try:
        # 既存ファイルを読む
        with open(rig_settings_path, "r", encoding="utf-8") as f:
            file = json.load(f)
        target = module_data.get("target") or module_data["targets"][0]
        for key, value in list(file["modules"].items()):
            if value.get("target") == target:
                del file["modules"][key]
                break
    except (FileNotFoundError, json.JSONDecodeError):
        # 初回生成
        file = {
            "modules": {}
        }
    # 同じtargetを持つモジュールを削除


    # module追加
    file["modules"][module_name] = module_data
    # 保存
    with open(rig_settings_path, "w", encoding="utf-8") as f:
        json.dump(
            file,
            f,
            indent=4,
            ensure_ascii=False
        )
        
def _clear_export_file(path):
    with open(path, "w", encoding="utf-8") as f:
        json.dump({"modules": {}}, f, indent=4)