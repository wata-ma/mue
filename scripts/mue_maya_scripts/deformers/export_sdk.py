import cymel.main as cm


def create_sdk_data_one_axis_rot_driver_rot_driven(sdk_node, driven_node, helper_node):
    driver_attr = sdk_node.inputT.source()
    driver_node = driver_attr.node()
    key_rot_list = []
    for i in sdk_node.plug(f"keys").indices():
        e = cm.E(sdk_node.plug(f"keys[{i}].keyRotate").get())
        x = e.x
        y = -1 * e.y
        z = -1 * e.z
        key_rot_list.append(cm.E(x, y, z).asD())
        
    key_t_list = [sdk_node.plug(f"keys[{i}].keyT").get() * -1 for i in sdk_node.plug(f"keys").indices()][::-1]
    data = {}
    data["driverNode"] = driver_node.name()
    data["driverAttr"] = driver_attr.attrName().replace(".r", "")
    data["drivenNode"] = driven_node.name()
    data["drivenAttr"] = "r"
    data["helperNode"] = helper_node.name()
    data["keyRotation"] = key_rot_list[::-1]
    data["keyT"] = key_t_list
    return data


"""
import cymel.main as cm

import mue_maya_scripts.deformers.sdk_editor as sdk_editor


driven_node, helper_node = cm.selection
sdk_nodes = sdk_editor.get_sdk_nodes(driven_node, driven_attr_r=True)
sdk_node = sdk_nodes[0]
sdk_node = cm.O(sdk_node)
data = create_sdk_data_one_axis_rot_driver_rot_driven(sdk_node, driven_node, helper_node)
for key, value in data.items():
    print(f"{key}: {value}")
"""


def create_sdk_data_one_axis_rot_driver_pos_driven(sdk_node, driven_node, helper_node):
    driver_attr = sdk_node.inputT.source()
    driver_node = driver_attr.node()
    key_rot_list = []
    for i in sdk_node.plug(f"keys").indices():
        v = cm.Vector(sdk_node.plug(f"keys[{i}].keyVector").get())
        x = v.x
        y = -1 * v.y
        z = v.z
        key_rot_list.append([x, y, z])
        
    key_t_list = [sdk_node.plug(f"keys[{i}].keyT").get() * -1 for i in sdk_node.plug(f"keys").indices()][::-1]
    data = {}
    data["driverNode"] = driver_node.name()
    data["driverAttr"] = driver_attr.attrName().replace(".r", "")
    data["drivenNode"] = driven_node.name()
    data["drivenAttr"] = "t"
    data["helperNode"] = helper_node.name()
    data["keyTranslation"] = key_rot_list[::-1]
    data["keyT"] = key_t_list
    return data

"""
import cymel.main as cm

import mue_maya_scripts.deformers.sdk_editor as sdk_editor
import mue_maya_scripts.deformers.export_sdk as export_sdk

import importlib
importlib.reload(export_sdk)


driven_node, helper_node = cm.selection
sdk_nodes = sdk_editor.get_sdk_nodes(driven_node, driven_attr_r=True)
sdk_node = sdk_nodes[0]
sdk_node = cm.O(sdk_node)
data = export_sdk.create_sdk_data_one_axis_rot_driver_pos_driven(sdk_node, driven_node, helper_node)
for key, value in data.items():
    print(f"{key}: {value}")
"""