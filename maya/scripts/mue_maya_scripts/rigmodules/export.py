import json
from pathlib import Path

import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from .root import data as root_data
from .addcontrol import data as addCtrl_data
from .spine import data as spine_data
from .head import data as head_data
from .clavicle import data as clavicle_data
from .arm import data as arm_data
from .hand import data as hand_data
from .legfoot import data as legFoot_data
from .legrevfoot import data as legRevFoot_data
from .face import data as face_data


def main(
    root_rig,
    rig_joint_suffix = "_mue",
    settings_path: Path = Path("D:/mue-maya-scripts/samples/settings/control_rig.json")
    ):
    settings_path_parent = settings_path.parent
    settings_path_parent.mkdir(parents=True, exist_ok=True)

    scene_axis_is_y = cmds.upAxis(q=True, axis=True) == "y"
    modules = []
    root_rig = cm.O(root_rig)
    data = root_data.create(root_rig, scene_axis_is_y)
    modules.append(data)
    for target in cmds.ls(root_rig, dag=True, type="joint"):
        target = cm.O(target)
        try:
            rig_module = target.rigModule.get()        
        except:
            continue

        if rig_module == "addControl":
            data = addCtrl_data.create(target, scene_axis_is_y)
            modules.append(data)

        elif rig_module == "spine":
            data = spine_data.create(target, scene_axis_is_y)
            modules.append(data)

        elif rig_module == "head":
            data = head_data.create(target, scene_axis_is_y)
            modules.append(data)

        elif rig_module == "clavicle":
            data = clavicle_data.create(target, scene_axis_is_y)
            modules.append(data)

        elif rig_module == "arm":
            data = arm_data.create(target, scene_axis_is_y, parent_module=modules[-1]["rigModule"])
            modules.append(data)

        elif rig_module == "hand":
            data = hand_data.create(target, scene_axis_is_y)
            modules.append(data)

        elif rig_module == "legFoot":
            data = legFoot_data.create(target, scene_axis_is_y)
            modules.append(data)

        elif rig_module == "legRevFoot":
            data = legRevFoot_data.create(target, scene_axis_is_y)
            modules.append(data)

        elif rig_module == "mouth" or rig_module == "eyeball" or rig_module == "eyelid" or rig_module == "eyebrow":
            data = face_data.create(target, scene_axis_is_y)
            modules.append(data)

    data_dict = {"modules": modules}
    data = remove_rig_joint_suffix(data_dict, rig_joint_suffix)
    with open(settings_path, "w", encoding="utf-8") as f:
        json.dump(
            data,
            f,
            indent=4,
            ensure_ascii=False
        )


def remove_rig_joint_suffix(data, suffix="_mue"):
    if isinstance(data, dict):
        return {
            key: remove_rig_joint_suffix(value, suffix)
            for key, value in data.items()
        }
    if isinstance(data, list):
        return [
            remove_rig_joint_suffix(value, suffix)
            for value in data
        ]
    if isinstance(data, str):
        return data.replace(suffix, "")
    return data