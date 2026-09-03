import json
from dataclasses import dataclass, fields
from pathlib import Path

import maya.cmds as cmds

import cymel.main as cm

from mue_maya_scripts.rigutils import rotation


def build(target, bend_joint=None):
    dr = rotation.decompose(target)
    if bend_joint:
        target_bend = bend_joint
    if not bend_joint:
        target_bend = cm.O(cmds.createNode("joint", name=target.name() + "_bend"))
        cmds.matchTransform(target_bend, target)
        cmds.makeIdentity(target_bend, apply=True)
        target_bend.setParent(cmds.listRelatives(target, parent=True)[0])
        settings = Settings()
        settings.add_attr(target_bend)
        settings.set_attr(target_bend, target)
    dr.to_bend(target_bend)
    return target_bend


@dataclass
class Settings:
    bendJoint: str = "bendJoint"
    sourceJoint: str = "sourceJoint"
    
    def add_attr(self, bend_joint):
        bend_joint.addAttr(self.bendJoint, type="message")
        bend_joint.addAttr(self.sourceJoint, type="string")

    def set_attr(self, bend_joint, source_joint):
        bend_joint.plug(self.sourceJoint).set(source_joint.name())

    def get_data(self, bend_joint):
        data = {}
        for field in fields(self)[1:]:
            long_name = getattr(self, field.name)
            value = bend_joint.plug(long_name).get()
            data[long_name] = value
        data["bendJoint"] = bend_joint.name()
        return data


def export(
    inf_root,
    dir_path: Path = Path("D:/mue-maya-scripts/samples/settings/postprocess"),
    file_name="bend_node"):
    
    dir_path.mkdir(parents=True, exist_ok=True)
    path = dir_path / f"{file_name}.json"
    clear_export_file(path)
    
    settings = Settings()
    bend_node_data_ls = []
    for target in cmds.ls(inf_root, dag=True, type="joint"):
        target = cm.O(target)
        try:
            target.plug(settings.bendJoint).get()        
        except:
            continue
        data = create_data(target)
        bend_node_data_ls.append(data)

    data_dict = {"bendNodes": bend_node_data_ls}
    with open(path, "w", encoding="utf-8") as f:
        json.dump(
            data_dict,
            f,
            indent=4,
            ensure_ascii=False
        )


def create_data(bend_joint):
    settings = Settings()
    data = settings.get_data(bend_joint)
    return data


def clear_export_file(path):
    with open(path, "w", encoding="utf-8") as f:
        json.dump({"helperNodes": []}, f, indent=4)