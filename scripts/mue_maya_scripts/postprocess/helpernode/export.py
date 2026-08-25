import json
from typing import Literal

from maya import cmds
import cymel.main as cm

from . import settings as helper_node_settings
from ...rigutils.sdk import settings as sdk_settings

# helper node name
# driver node name
# driver type
# twist
###############################
# export sdk value
###############################
def main(dir_path, name, root):
    dir_path.mkdir(parents=True, exist_ok=True)
    path = dir_path / f"{name}.json"
    clear_export_file(path)
    
    settings = helper_node_settings.Settings()
    helper_node_data_ls = []
    for target in cmds.ls(root, dag=True, type="joint"):
        target = cm.O(target)
        try:
            target.plug(settings.helperNode).get()        
        except:
            continue
        data = create_data(target)
        helper_node_data_ls.append(data)

    data_dict = {"helperNodes": helper_node_data_ls}
    with open(path, "w", encoding="utf-8") as f:
        json.dump(
            data_dict,
            f,
            indent=4,
            ensure_ascii=False
        )


def clear_export_file(path):
    with open(path, "w", encoding="utf-8") as f:
        json.dump({"helperNodes": []}, f, indent=4)


def create_data(helper_node):

    settings = helper_node_settings.Settings()
    helper_node_name = helper_node.name()
    driver_type = helper_node.plug(settings.driverType).get()
    driver_node = helper_node.plug(settings.driverNode).get()
    twist = helper_node.plug(settings.twist).get()
    data = {}    
    data["helperNode"] = helper_node_name
    data["driverType"] = driver_type
    data["driverNode"] = driver_node
    data["twist"] = twist
    return data