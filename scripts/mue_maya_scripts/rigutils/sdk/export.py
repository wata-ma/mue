import json
from typing import Literal
from pathlib import Path

from maya import cmds

import cymel.main as cm

from . import settings as sdk_settings
from . import main as sdk_main


###############################
# export sdk value
###############################
def main(
    inf_root,
    dir_path: Path = Path("D:/mue-maya-scripts/samples/settings/postprocess"),
    file_name="sdk"):

    dir_path.mkdir(parents=True, exist_ok=True)
    path = dir_path / f"{file_name}.json"
    _clear_export_file(path)
    sdk_nodes = _collect_sdk_nodes(inf_root)      
    sdk_node_data_ls = []
    for sdk_node_ in sdk_nodes:
        sdk_node = cm.O(sdk_node_)
        data = create_data(sdk_node)
        sdk_node_data_ls.append(data)

    data_dict = {"sdkNodes": sdk_node_data_ls}
    with open(path, "w", encoding="utf-8") as f:
        json.dump(
            data_dict,
            f,
            indent=4,
            ensure_ascii=False
        )


def _collect_sdk_nodes(root):
    sdk_nodes = []
    for joint_ in cmds.ls(root, type="joint", dag=True):
        joint = cm.O(joint_)
        sdk_nodes_pos = sdk_main.get_sdk_nodes(joint, True, False, False)
        if sdk_nodes_pos:
            sdk_nodes.extend(sdk_nodes_pos)
        sdk_nodes_rot = sdk_main.get_sdk_nodes(joint, False, True, False)
        if sdk_nodes_rot:
            sdk_nodes.extend(sdk_nodes_rot)
        sdk_nodes_scale = sdk_main.get_sdk_nodes(joint, False, False, True)
        if sdk_nodes_scale:
            sdk_nodes.extend(sdk_nodes_scale)
    return sdk_nodes


def _clear_export_file(path):
    with open(path, "w", encoding="utf-8") as f:
        json.dump({"helperNodes": []}, f, indent=4)


def create_data(sdk_node):
    settings = sdk_settings.Settings()
    driver_type = sdk_node.plug(settings.driverType).get()
    driven_attr = sdk_node.plug(settings.drivenAttr).get()
    
    if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT.value:
        if driven_attr == "t":
            return create_sdk_data_one_axis_rot_driver_pos_driven(sdk_node)
        if driven_attr == "r":
            return create_sdk_data_one_axis_rot_driver_rot_driven(sdk_node)
        if driven_attr == "s":
            return create_sdk_data_one_axis_rot_driver_scale_driven(sdk_node)
        
    if driver_type == sdk_settings.DriverType.POSITION.value:
        if driven_attr == "t":
            return create_sdk_data_position_driver_pos_driven(sdk_node)
        if driven_attr == "r":
            return create_sdk_data_position_driver_rot_driven(sdk_node)
        if driven_attr == "s":
            return create_sdk_data_position_driver_scale_driven(sdk_node)

    if driver_type == sdk_settings.DriverType.THREE_AXIS_ROT.value:
        if driven_attr == "t":
            return _create_sdk_data_bend_driver_pos_driven(sdk_node)
        if driven_attr == "r":
            return _create_sdk_data_bend_driver_rot_driven(sdk_node)
        if driven_attr == "s":
            return _create_sdk_data_bend_driver_scale_driven(sdk_node)


# -----------------------------------
# POSITION DRIVER
# -----------------------------------
def create_sdk_data_position_driver_pos_driven(sdk_node):
    data = {}
    # UE 関数の引数で使う。
    driver_axis = _get_driver_axis(sdk_node)
    data["driverNode"] = _get_driver_node(sdk_node)
    data["keyT"] = _get_key_t_for_ue(sdk_node, driver_axis)
    data["keyTranslation"] = _get_key_vectors_for_ue(sdk_node, driver_axis)   
    data["driverAxis"] = driver_axis
    settings = sdk_settings.Settings()
    data["drivenNode"] = sdk_node.plug(settings.drivenNode).get()
    # UE でどの関数を使うかを判定するために使う。
    data["drivenAttr"] = "t"
    data["driverType"]  = sdk_settings.DriverType.POSITION.value
    return data


def create_sdk_data_position_driver_rot_driven(sdk_node):
    data = {}
    # UE 関数の引数で使う。
    driver_axis = _get_driver_axis(sdk_node)
    data["driverNode"] = _get_driver_node(sdk_node)
    data["keyT"] = _get_key_t_for_ue(sdk_node, driver_axis)
    data["keyRotation"] = _get_key_rotations_for_ue(sdk_node, driver_axis)   
    data["driverAxis"] = driver_axis
    settings = sdk_settings.Settings()
    data["drivenNode"] = sdk_node.plug(settings.drivenNode).get()
    # UE でどの関数を使うかを判定するために使う。
    data["drivenAttr"] = "r"
    data["driverType"]  = sdk_settings.DriverType.POSITION.value
    return data


def create_sdk_data_position_driver_scale_driven(sdk_node):
    data = {}
    # UE 関数の引数で使う。
    driver_axis = _get_driver_axis(sdk_node)
    data["driverNode"] = _get_driver_node(sdk_node)
    data["keyT"] = _get_key_t_for_ue(sdk_node, driver_axis)
    data["keyScale"] = _get_key_vectors_for_ue(sdk_node, driver_axis)   
    data["driverAxis"] = driver_axis
    settings = sdk_settings.Settings()
    data["drivenNode"] = sdk_node.plug(settings.drivenNode).get()
    # UE でどの関数を使うかを判定するために使う。
    data["drivenAttr"] = "s"
    data["driverType"]  = sdk_settings.DriverType.POSITION.value
    return data


# -----------------------------------
# ONE AXIS ROT DRIVER
# -----------------------------------
def create_sdk_data_one_axis_rot_driver_pos_driven(sdk_node):
    data = {}
    # UE 関数の引数で使う。
    driver_axis = _get_driver_axis(sdk_node)
    data["driverNode"] = _get_driver_node(sdk_node)
    data["keyT"] = _get_key_t_for_ue(sdk_node, driver_axis)
    data["keyTranslation"] = _get_key_vectors_for_ue(sdk_node, driver_axis)   
    data["driverAxis"] = driver_axis
    settings = sdk_settings.Settings()
    data["drivenNode"] = sdk_node.plug(settings.drivenNode).get()
    # UE でどの関数を使うかを判定するために使う。
    data["drivenAttr"] = "t"
    data["driverType"]  = sdk_settings.DriverType.ONE_AXIS_ROT.value
    return data


def create_sdk_data_one_axis_rot_driver_rot_driven(sdk_node):
    data = {}
    # UE 関数の引数で使う。
    driver_axis = _get_driver_axis(sdk_node)
    data["driverNode"] = _get_driver_node(sdk_node)
    data["keyT"] = _get_key_t_for_ue(sdk_node, driver_axis)
    data["keyRotation"] = _get_key_rotations_for_ue(sdk_node, driver_axis)   
    data["driverAxis"] = driver_axis
    settings = sdk_settings.Settings()
    data["drivenNode"] = sdk_node.plug(settings.drivenNode).get()
    # UE でどの関数を使うかを判定するために使う。
    data["drivenAttr"] = "r"
    data["driverType"]  = sdk_settings.DriverType.ONE_AXIS_ROT.value
    return data


def create_sdk_data_one_axis_rot_driver_scale_driven(sdk_node):
    data = {}
    # UE 関数の引数で使う。
    driver_axis = _get_driver_axis(sdk_node)
    data["driverNode"] = _get_driver_node(sdk_node)
    data["keyT"] = _get_key_t_for_ue(sdk_node, driver_axis)
    data["keyScale"] = _get_key_vectors_for_ue(sdk_node, driver_axis)   
    data["driverAxis"] = driver_axis
    settings = sdk_settings.Settings()
    data["drivenNode"] = sdk_node.plug(settings.drivenNode).get()
    # UE でどの関数を使うかを判定するために使う。
    data["drivenAttr"] = "s"
    data["driverType"]  = sdk_settings.DriverType.ONE_AXIS_ROT.value
    return data


# -----------------------------------
# THREE AXIS ROT DRIVER
# -----------------------------------
def _create_sdk_data_bend_driver_pos_driven(sdk_node):
    data = {}
    # UE 関数の引数で使う。
    driver_axis = _get_bend_driver_axis(sdk_node)
    data["driverNode"] = _get_driver_node(sdk_node)
    data["keyT"] = _get_key_t_for_ue(sdk_node, driver_axis)
    data["keyTranslation"] = _get_key_vectors_for_ue(sdk_node, driver_axis)
    data["axisOrient"] = _get_axis_orient(sdk_node)    
    data["driverAxis"] = driver_axis
    settings = sdk_settings.Settings()
    data["drivenNode"] = sdk_node.plug(settings.drivenNode).get()
    # UE でどの関数を使うかを判定するために使う。
    data["drivenAttr"] = "t"
    data["driverType"]  = sdk_settings.DriverType.THREE_AXIS_ROT.value
    return data


def _create_sdk_data_bend_driver_rot_driven(sdk_node):
    data = {}
    # UE 関数の引数で使う。
    driver_axis = _get_bend_driver_axis(sdk_node)
    data["driverNode"] = _get_driver_node(sdk_node)
    data["keyT"] = _get_key_t_for_ue(sdk_node, driver_axis)
    data["keyRotation"] = _get_key_rotations_for_ue(sdk_node, driver_axis)
    data["axisOrient"] = _get_axis_orient(sdk_node)    
    data["driverAxis"] = driver_axis
    settings = sdk_settings.Settings()
    data["drivenNode"] = sdk_node.plug(settings.drivenNode).get()
    # UE でどの関数を使うかを判定するために使う。
    data["drivenAttr"] = "r"
    data["driverType"]  = sdk_settings.DriverType.THREE_AXIS_ROT.value
    return data


def _create_sdk_data_bend_driver_scale_driven(sdk_node):
    data = {}
    # UE 関数の引数で使う。
    driver_axis = _get_bend_driver_axis(sdk_node)
    data["driverNode"] = _get_driver_node(sdk_node)
    data["keyT"] = _get_key_t_for_ue(sdk_node, driver_axis)
    data["keyScale"] = _get_key_vectors_for_ue(sdk_node, driver_axis)
    data["axisOrient"] = _get_axis_orient(sdk_node)    
    data["driverAxis"] = driver_axis
    settings = sdk_settings.Settings()
    data["drivenNode"] = sdk_node.plug(settings.drivenNode).get()
    # UE でどの関数を使うかを判定するために使う。
    data["drivenAttr"] = "s"
    data["driverType"]  = sdk_settings.DriverType.THREE_AXIS_ROT.value
    return data

# -----------------------------------
# GET VALUES
# -----------------------------------
def _get_key_t_for_ue(sdk_node, driver_axis: Literal["y", "z", "v", "h"]):
    if driver_axis == "y" or driver_axis == "h":
        return [sdk_node.plug(f"keys[{i}].keyT").get() for i in sdk_node.plug(f"keys").indices()]
    return [sdk_node.plug(f"keys[{i}].keyT").get() * -1 for i in sdk_node.plug(f"keys").indices()][::-1]


def _get_key_vectors_for_ue(sdk_node, driver_axis: Literal["y", "z", "v", "h"]):
    key_vec_list = []
    for i in sdk_node.plug(f"keys").indices():
        v = cm.Vector(sdk_node.plug(f"keys[{i}].keyVector").get())
        x = v.x
        y = -1 * v.y
        z = v.z
        key_vec_list.append([x, y, z])
    if driver_axis == "y" or driver_axis == "h":
        return key_vec_list
    return key_vec_list[::-1]


def _get_key_rotations_for_ue(sdk_node, driver_axis: Literal["y", "z", "v", "h"]):
    key_rot_list = []
    for i in sdk_node.plug(f"keys").indices():
        e = cm.E(sdk_node.plug(f"keys[{i}].keyRotate").get())
        x = e.x
        y = -1 * e.y
        z = -1 * e.z
        key_rot_list.append(cm.E(x, y, z).asD())
    if driver_axis == "y" or driver_axis == "h":
        return key_rot_list
    return key_rot_list[::-1]


def _get_bend_driver_axis(sdk_node):
    return sdk_node.plug("inputT").source().longName().replace("outBend", "").lower()

def _get_driver_axis(sdk_node):
    settings = sdk_settings.Settings()
    driver_type = sdk_node.plug(settings.driverType).get()

    if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT.value:
        return sdk_node.inputT.source().attrName().replace(".r", "")
    if driver_type == sdk_settings.DriverType.POSITION.value:
        return sdk_node.inputT.source().attrName().replace(".t", "")
    return sdk_node.plug("inputT").source().longName().replace("outBend", "").lower()
    
def _get_axis_orient(sdk_node):
    bend_driver_out_bend = sdk_node.plug("inputT").source()
    return cm.E(bend_driver_out_bend.node().axisOrient.get()).asD()


def _get_driver_node(sdk_node):
    driver_type = sdk_node.plug(sdk_settings.Settings().driverType).get()
    if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT.value:
        return sdk_node.plug("inputT").source().node().name()
    if driver_type == sdk_settings.DriverType.POSITION.value:
        return sdk_node.plug("inputT").source().node().name()
    bend_driver_out_bend = sdk_node.plug("inputT").source()
    bend_driver = bend_driver_out_bend.node()
    return bend_driver.plug("rotate").source().node().name()