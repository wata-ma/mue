from typing import Literal

import cymel.main as cm

from . import settings as sdk_settings


###############################
# export sdk value
###############################

def main(sdk_node):

    settings = sdk_settings.Settings()
    driven_attr = sdk_node.plug(settings.drivenAttr).get()
    driver_type = sdk_node.plug(settings.driverType).get()

    if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT.value:
        if driven_attr == "t":
            return
            #return create_sdk_data_one_axis_rot_driver_pos_driven(sdk_node, )
        if driven_attr == "r":
            return
        
    if driver_type == sdk_settings.DriverType.THREE_AXIS_ROT.value:
        if driven_attr == "t":
            data = _create_sdk_data_bend_driver_pos_driven(sdk_node)
        if driven_attr == "r":
            data = _create_sdk_data_bend_driver_rot_driven(sdk_node)
    print(data)

    
    
        
def create_sdk_data_one_axis_rot_driver_pos_driven(sdk_node, driven_node, helper_node):
    driver_attr = sdk_node.inputT.source()
    driver_node = driver_attr.node()
    driver_axis = driver_attr.attrName().replace(".r", "")
    data = {}
    data["driverType"] = "oneAxisRotDriver"
    data["drivenAttr"] = "t"
    data["driverNode"] = driver_node.name()
    data["driverAxis"] = driver_axis
    data["drivenNode"] = driven_node.name()
    data["helperNode"] = helper_node.name()
    data["keyTranslation"] = _get_key_vectors_for_ue(sdk_node, driver_axis)
    data["keyT"] = _get_key_t_for_ue(sdk_node, driver_axis)
    return data


def create_sdk_data_one_axis_rot_driver_rot_driven(sdk_node):
    data = {}
    # UE 関数の引数で使う。
    driver_axis = _get_bend_driver_axis(sdk_node)
    data["driverNode"] = _get_three_axis_driver_node(sdk_node)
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


def _create_sdk_data_bend_driver_pos_driven(sdk_node):
    data = {}
    # UE 関数の引数で使う。
    driver_axis = _get_bend_driver_axis(sdk_node)
    data["driverNode"] = _get_three_axis_driver_node(sdk_node)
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
    bend_axis = _get_bend_driver_axis(sdk_node)

    data["driverAxis"] = bend_axis
    data["driverNode"] = _get_three_axis_driver_node(sdk_node)
    data["drivenAttr"] = "r"
    data["keyRotation"] = _get_key_rotations_for_ue(sdk_node, bend_axis)
    data["keyT"] = _get_key_t_for_ue(sdk_node, bend_axis)
    data["axisOrient"] = _get_axis_orient(sdk_node)
    return data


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

    return sdk_node.plug("inputT").source().longName().replace("outBend", "").lower()
    
def _get_axis_orient(sdk_node):
    bend_driver_out_bend = sdk_node.plug("inputT").source()
    return cm.E(bend_driver_out_bend.node().axisOrient.get()).asD()


def _get_three_axis_driver_node(sdk_node):
    bend_driver_out_bend = sdk_node.plug("inputT").source()
    bend_driver = bend_driver_out_bend.node()
    return bend_driver.plug("rotate").source().node().name()