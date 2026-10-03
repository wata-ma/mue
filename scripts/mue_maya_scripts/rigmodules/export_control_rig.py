import json
from pathlib import Path

import maya.cmds as cmds

import cymel.main as cm

from .root import build as build_root
from .addcontrol import build as build_addCtrl
from .spine1 import build as build_spine
from .clavicle import build as build_clavicle
from .arm import build as build_arm
from .hand import build as build_hand
from .legfoot import build as build_legFoot
from .legrevfoot import build as build_legRevFoot
from .face.mouth import build as build_mouth
from .face.eye import build as build_eye
from .face.eyebrow import build as build_eyebrow
from .. import control_shape


def has_rig_module_attr(target):
    return cmds.attributeQuery("rigModule", node=target, exists=True)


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


def create_root_rig_data(
    settings: build_root.RootSettings,
    root_rig,
    scene_axis_is_y: bool):

    controls = settings.get_controls(root_rig).split(",")
    control_shape_list = [
        cmds.listRelatives(ctrl, children=True, shapes=True)[0] for ctrl in controls]
    shape_name = settings.get_control_shape_name(root_rig)
    control_shape_size = [
        control_shape.get_scale(cm.O(control_shape_), shape_name)
        for control_shape_ in control_shape_list]
    control_shape_offset = [
        control_shape.get_offset(cm.O(control_shape_))
        for control_shape_ in control_shape_list]

    if scene_axis_is_y:
        if "_y" in shape_name:
            shape_name = shape_name.replace("_y", "_z")
        elif "_z" in shape_name:
            shape_name = shape_name.replace("_z", "_y")
        control_shape_offset = [[offset[0], offset[1]*-1, offset[2]] for offset in control_shape_offset]
    data = settings.get_data(root_rig)
    data[settings.control_shape_name] = shape_name
    data["control_shape_offset"] = control_shape_offset
    data["control_shape_size"] = control_shape_size
    data["control_shape_rgb"] = control_shape.get_rgb(control_shape_list[0])
    return data


def create_spine_rig_data(
    settings,
    target,
    scene_axis_is_y: bool
):
    shape_name = settings.get_fk_control_shape_name(target)
    controls = settings.get_fk_control(target).split(",")                
    control_shape_list = [
        cmds.listRelatives(fk_ctrl, children=True, shapes=True)[0]
        for fk_ctrl in controls]
    control_shape_size = [
        control_shape.get_scale(cm.O(control_shape_), shape_name)
        for control_shape_ in control_shape_list]
    control_shape_offset = [
        control_shape.get_offset(cm.O(control_shape_))
        for control_shape_ in control_shape_list]
    if scene_axis_is_y:
        if "_y" in shape_name:
            shape_name = shape_name.replace("_y", "_z")
        elif "_z" in shape_name:
            shape_name = shape_name.replace("_z", "_y")
    data = settings.get_data(target)
    data[settings.fk_control_shape_name] = shape_name
    data["fk_control_shape_offset"] = control_shape_offset
    data["fk_control_shape_size"] = control_shape_size
    data["fk_control_shape_rgb"] = control_shape.get_rgb(control_shape_list[0])
    return data


def create_face_rig_data(
    settings,
    target,
    scene_axis_is_y: bool
):
    shape_name = settings.get_control_shape_name(target)
    controls = settings.get_control(target).split(",")                
    control_shape_list = [
        cmds.listRelatives(ctrl, children=True, shapes=True)[0]
        for ctrl in controls]
    control_shape_size = [
        control_shape.get_scale(cm.O(control_shape_), shape_name)
        for control_shape_ in control_shape_list]
    control_shape_offset = [
        control_shape.get_offset(cm.O(control_shape_))
        for control_shape_ in control_shape_list]
    if scene_axis_is_y:
        if "_y" in shape_name:
            shape_name = shape_name.replace("_y", "_z")
            control_shape_offset = [[offset[0], offset[1]*-1, offset[2]] for offset in control_shape_offset]
        elif "_z" in shape_name:
            shape_name = shape_name.replace("_z", "_y")
            control_shape_offset = [[offset[0]*-1, offset[1], offset[2]] for offset in control_shape_offset]
    data = settings.get_data(target)
    data[settings.control_shape_name] = shape_name
    data["control_shape_offset"] = control_shape_offset
    data["control_shape_size"] = control_shape_size
    data["control_shape_rgb"] = [control_shape.get_rgb(control_shape_) for control_shape_ in control_shape_list]
    return data


def create_add_control_rig_data(
    settings: build_addCtrl.AddControlSettings, target, scene_axis_is_y: bool):
    control = settings.get_control(target)
    control_shape_ = cmds.listRelatives(control, children=True, shapes=True)[0]
    shape_name = settings.get_control_shape_name(target)    
    control_shape_size = control_shape.get_scale(cm.O(control_shape_), shape_name)
    control_shape_offset = control_shape.get_offset(cm.O(control_shape_))
    if scene_axis_is_y:
        if "_y" in shape_name:
            shape_name = shape_name.replace("_y", "_z")
        elif "_z" in shape_name:
            shape_name = shape_name.replace("_z", "_y")
        x = control_shape_offset[0]
        y = control_shape_offset[1]*-1
        z = control_shape_offset[2]
        control_shape_offset = [x, y, z]
    data = settings.get_data(target)
    data[settings.control_shape_name] = shape_name
    data["control_shape_offset"] = control_shape_offset
    data["control_shape_size"] = control_shape_size
    data["control_shape_rgb"] = control_shape.get_rgb(control_shape_)
    return data

    
def main(
    root_rig,
    rig_joint_suffix = "_mue",
    settings_path: Path = Path("D:/mue-maya-scripts/samples/settings/control_rig.json")
    ):
    settings_path_parent = settings_path.parent
    settings_path_parent.mkdir(parents=True, exist_ok=True)
    clear_export_file(settings_path)
    scene_axis_is_y = cmds.upAxis(q=True, axis=True) == "y"
    modules = []
    settings = build_root.RootSettings()
    root_rig = cm.O(root_rig)
    data = create_root_rig_data(settings, root_rig, scene_axis_is_y)
    modules.append(data)
    print("Append Root")
    for target in cmds.ls(root_rig, dag=True, type="joint"):
        target = cm.O(target)
        try:
            rig_module = target.rigModule.get()        
        except:
            continue


        if rig_module == "addControl":
            settings = build_addCtrl.AddControlSettings()
            data = create_add_control_rig_data(settings, target, scene_axis_is_y)
            modules.append(data)
            print("Append Add Control")
            print(data["moduleName"])

        elif rig_module == "spine":
            settings = build_spine.SpineSettings()
            shape_name = settings.get_fk_control_shape_name(target)
            controls = settings.get_fk_control(target).split(",")
            control_shape_list = [
                cmds.listRelatives(fk_ctrl, children=True, shapes=True)[0]
                for fk_ctrl in controls]
            control_shape_size = [
                control_shape.get_scale(cm.O(control_shape_), shape_name)
                for control_shape_ in control_shape_list]
            control_shape_offset = [control_shape.get_offset(cm.O(control_shape_))
                for control_shape_ in control_shape_list]
            if scene_axis_is_y:
                if "_y" in shape_name:
                    shape_name = shape_name.replace("_y", "_z")
                elif "_z" in shape_name:
                    shape_name = shape_name.replace("_z", "_y")
            data = settings.get_data(target)
            data[settings.fk_control_shape_name] = shape_name
            data["fk_control_shape_offset"] = control_shape_offset
            data["fk_control_shape_size"] = control_shape_size
            data["fk_control_shape_rgb"] = control_shape.get_rgb(control_shape_list[0])
            modules.append(data)
            print("Append Spine")

        elif rig_module == "clavicle":
            settings = build_clavicle.ClavicleSettings()
            shape_names = settings.get_control_shape_names(target)
            controls = settings.get_controls(target)
            control_shape_list = [
                cmds.listRelatives(ctrl, children=True, shapes=True)[0] for ctrl in controls]
            control_shape_size = [
                control_shape.get_scale(cm.O(control_shape_), shape_name) for control_shape_, shape_name in zip(control_shape_list, shape_names)]
            control_shape_offset = [control_shape.get_offset(cm.O(control_shape_)) for control_shape_ in control_shape_list]
            if scene_axis_is_y:
                shape_names = [
                    shape_name.replace("_y", "_z") for shape_name in shape_names]
            data = settings.get_data(target)
            data["controlShapeName"] = shape_names[0]
            data["endControlShapeName"] = shape_names[1]
            data["control_shape_offset"] = control_shape_offset
            data["control_shape_size"] = control_shape_size
            data["control_shape_rgb"] = control_shape.get_rgb(control_shape_list[0])
            modules.append(data)
            print("Append Clavicle")

        elif rig_module == "arm":
            settings = build_arm.ArmSettings()
            shape_name = settings.get_fk_control_shape_name(target)
            controls = settings.get_fk_controls(target).split(",")
            control_shape_list = [cmds.listRelatives(ctrl, children=True, shapes=True)[0]
                for ctrl in controls]
            control_shape_size = [control_shape.get_scale(cm.O(control_shape_), shape_name)
                for control_shape_ in control_shape_list]
            control_shape_offset = [control_shape.get_offset(cm.O(control_shape_))
                for control_shape_ in control_shape_list]
            if scene_axis_is_y:
                if "_y" in shape_name:
                    shape_name = shape_name.replace("_y", "_z")
            data = settings.get_data(target)
            data[settings.fk_control_shape_name] = shape_name
            data["fk_control_shape_offset"] = control_shape_offset
            data["fk_control_shape_size"] = control_shape_size
            data["fk_control_shape_rgb"] = control_shape.get_rgb(control_shape_list[0])
            parent_module = modules[-1]["rigModule"]
            data["create_dummy_space"] = parent_module == "clavicle"
            data["parent_target"] = target.plug(settings.parent_target).get()
            modules.append(data)


        elif rig_module == "hand":
            settings = build_hand.FingerSettings()
            shape_name = settings.get_control_shape_name(target)
            controls = settings.get_controls(target).split(",")
            control_shape_list = [cmds.listRelatives(ctrl, children=True, shapes=True)[0]
                for ctrl in controls]
            control_shape_size = [control_shape.get_scale(cm.O(control_shape_), shape_name)
                for control_shape_ in control_shape_list]
            control_shape_offset = [control_shape.get_offset(cm.O(control_shape_))
                for control_shape_ in control_shape_list]
            if scene_axis_is_y:
                if "_y" in shape_name:
                    shape_name = shape_name.replace("_y", "_z")
            data = settings.get_data(target)
            data["control_shape_offset"] = control_shape_offset
            data["control_shape_size"] = control_shape_size
            data["control_shape_rgb"] = control_shape.get_rgb(control_shape_list[0])
            modules.append(data)
            print("Append Hand")

        elif rig_module == "legFoot":
            settings = build_legFoot.LegFootSettings()
            shape_name = settings.get_fk_control_shape_name(target)
            controls = settings.get_fk_controls(target).split(",") + [target.plug(settings.ball_control).get()]
            control_shape_list = [
                cmds.listRelatives(ctrl, children=True, shapes=True)[0] for ctrl in controls]
            control_shape_size = [
                control_shape.get_scale(cm.O(control_shape_), shape_name) for control_shape_ in control_shape_list]
            control_shape_offset = [
                control_shape.get_offset(cm.O(control_shape_)) for control_shape_ in control_shape_list]
            if scene_axis_is_y:
                if "_y" in shape_name:
                    shape_name = shape_name.replace("_y", "_z")
            data = settings.get_data(target)
            data[settings.fk_control_shape_name] = shape_name
            data["fk_control_shape_offset"] = control_shape_offset
            data["fk_control_shape_size"] = control_shape_size
            data["fk_control_shape_rgb"] = control_shape.get_rgb(control_shape_list[0])
            modules.append(data)
            print("Append Leg")

        elif rig_module == "legRevFoot":
            settings = build_legRevFoot.LegFootSettings()
            shape_name = settings.get_fk_control_shape_name(target)
            controls = settings.get_fk_controls(target).split(",")
            control_shape_list = [
                cmds.listRelatives(ctrl, children=True, shapes=True)[0] for ctrl in controls]
            control_shape_size = [
                control_shape.get_scale(cm.O(control_shape_), shape_name) for control_shape_ in control_shape_list]
            control_shape_offset = [
                control_shape.get_offset(cm.O(control_shape_)) for control_shape_ in control_shape_list]
            if scene_axis_is_y:
                if "_y" in shape_name:
                    shape_name = shape_name.replace("_y", "_z")
            data = settings.get_data(target)
            data[settings.fk_control_shape_name] = shape_name
            data["fk_control_shape_offset"] = control_shape_offset
            data["fk_control_shape_size"] = control_shape_size
            data["fk_control_shape_rgb"] = control_shape.get_rgb(control_shape_list[0])
            modules.append(data)
            print("Append Leg")

        elif rig_module == "mouth" or rig_module == "eye" or rig_module == "eyebrow":
            settings = build_mouth.Settings()
            data = create_face_rig_data(settings, target, scene_axis_is_y)
            modules.append(data)

    # sort modules list
    # おそらくソートする必要なし。
    # 階層順にエクスポートしているので、ソートされた状態のはず。
    sorted_modules = []
    #sorted_modules.append(modules.pop(0))
    #for module in modules:
        #for sorted_module in sorted_modules:
            #if module["parentControl"] == sorted_module["endControl"]:
                #sorted_modules.append(module)
    data_dict = {"modules": modules}
    data = remove_rig_joint_suffix(data_dict, rig_joint_suffix)
    with open(settings_path, "w", encoding="utf-8") as f:
        json.dump(
            data,
            f,
            indent=4,
            ensure_ascii=False
        )


def clear_export_file(path):
    with open(path, "w", encoding="utf-8") as f:
        json.dump({"modules": []}, f, indent=4)