import json


from pathlib import Path

import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm


from . import bend_joint, twist_joints, helper_node
from ..rigutils.sdk import collect_data as collect_sdk_data


def main(
    inf_root,
    settings_path: Path = Path("D:/mue-maya-scripts/samples/settings/postprocess.json")
    ):
    settings_path_parent = settings_path.parent
    settings_path_parent.mkdir(parents=True, exist_ok=True)
    clear_export_file(settings_path)
    

    bend_node_data_ls = []
    twist_node_data_ls = []
    helper_node_data_ls = []
    sdk_data_ls = collect_sdk_data.main(inf_root)
    
    for target_name in cmds.ls(inf_root, dag=True, type="joint"):
        target = cm.O(target_name)
        if cmds.attributeQuery(bend_joint.Settings().bendJoint, node=target_name, exists=True):
            data = bend_joint.Settings().get_data(target)
            bend_node_data_ls.append(data)
            continue
        elif cmds.attributeQuery(twist_joints.Settings().twistJoints, node=target_name, exists=True):
            data = twist_joints.Settings().get_data(target)
            twist_node_data_ls.append(data)
            continue
        elif cmds.attributeQuery(helper_node.Settings().helperNode, node=target_name, exists=True):
            data = helper_node.Settings().get_data(target)
            helper_node_data_ls.append(data)
    
    main_data = {
        "bendNodes": bend_node_data_ls,
        "twistNodes": twist_node_data_ls,
        "helperNodes": helper_node_data_ls,
        "sdk": sdk_data_ls
    }

    with open(settings_path, "w", encoding="utf-8") as f:
        json.dump(
            main_data,
            f,
            indent=4,
            ensure_ascii=False
        )


def clear_export_file(path):
    with open(path, "w", encoding="utf-8") as f:
        json.dump({"helperNodes": []}, f, indent=4)