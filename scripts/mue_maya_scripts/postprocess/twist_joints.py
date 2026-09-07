import json
from dataclasses import dataclass, fields
from pathlib import Path

import maya.cmds as cmds
import maya.api.OpenMaya as om2

import cymel.main as cm

from mue_maya_scripts.rigutils import rotation


@dataclass
class Settings:
    twistJoints: str = "twistJoints"
    sourceJoint: str = "sourceJoint"
    
    def add_attr(self, first_twist_joint):
        first_twist_joint.addAttr(self.twistJoints, type="string")
        first_twist_joint.addAttr(self.sourceJoint, type="string")

    def set_attr(self, twist_joints, source_joint):
        twist_joints[0].plug(self.twistJoints).set(",".join([jnt.name() for jnt in twist_joints]))
        twist_joints[0].plug(self.sourceJoint).set(source_joint.name())

    def get_data(self, first_twist_joint):
        data = {}
        twist_joints_str = first_twist_joint.plug(self.twistJoints).get()
        if "," in twist_joints_str:
            twist_joints = twist_joints_str.split(",")
        else:
            twist_joints = [twist_joints_str]
        
        data["twistJoints"] = twist_joints
        data["sourceJoint"] = first_twist_joint.plug(self.sourceJoint).get()
        return data


def export(
    inf_root,
    dir_path: Path = Path("D:/mue-maya-scripts/samples/settings/postprocess"),
    file_name="twist_nodes"):
    
    dir_path.mkdir(parents=True, exist_ok=True)
    path = dir_path / f"{file_name}.json"
    clear_export_file(path)
    
    settings = Settings()
    twist_node_data_ls = []
    for target in cmds.ls(inf_root, dag=True, type="joint"):
        target = cm.O(target)
        try:
            target.plug(settings.twistJoints).get()        
        except:
            continue
        data = create_data(target)
        twist_node_data_ls.append(data)

    data_dict = {"twistNodes": twist_node_data_ls}
    with open(path, "w", encoding="utf-8") as f:
        json.dump(
            data_dict,
            f,
            indent=4,
            ensure_ascii=False
        )


def create_data(twist_joints):
    settings = Settings()
    data = settings.get_data(twist_joints)
    return data


def clear_export_file(path):
    with open(path, "w", encoding="utf-8") as f:
        json.dump({"helperNodes": []}, f, indent=4)



def create(src, src_end, num_twist_joints, parent, reverse_order=False):
    """
     reverse_order=True のとき、src から src_end にかけて twist_1, 2, 3... と配置される。
     src = hand, src_end = lowerArm のとき、
     hand から twist_1, 2, 3, lowerArm となる。

    Args:
        src (_type_): _description_
        src_end (_type_): _description_
        num_twist_joints (_type_): _description_
        parent (_type_): _description_
        reverse_order (bool, optional): _description_. Defaults to False.

    Returns:
        _type_: _description_
    """
    num_ls = [f"{num:02}" for num in range(1, num_twist_joints + 1)]
    twist_joints = [cm.O(cmds.createNode("joint", name=src.name() + "_" + num + "_twist")) for num in num_ls]
    cmds.parent(twist_joints, parent)
    
    _distributeTransformsBetween(src.name(), src_end.name(), twist_joints)

    
    if reverse_order:
        for twist in twist_joints:
            cmds.matchTransform(twist, src ,position=False, rotation=True)
            cmds.makeIdentity(twist, apply=True)
        settings = Settings()
        twist_joints = twist_joints[::-1]
        settings.add_attr(twist_joints[0])
        settings.set_attr(twist_joints, src)
        return twist_joints
    for twist in twist_joints:
        [jnt.jointOrient.set((0, 0, 0)) for jnt in twist_joints]
    settings = Settings()
    settings.add_attr(twist_joints[0])
    settings.set_attr(twist_joints, src)
    return twist_joints


def build(src, twist_joints):
    dr = rotation.decompose(src)
    dr.to_twists(twist_joints)


def _distributeTransformsBetween(from_node, to_node, twist_joints):
    srcWorldPos = cmds.xform(from_node, translation=True, query=True, worldSpace=True)
    srcVec = om2.MVector(srcWorldPos)

    dstWorldPos = cmds.xform(to_node, translation=True, query=True, worldSpace=True)
    dstVec = om2.MVector(dstWorldPos)
    
    numNodes = len(twist_joints)
    i = 1
    
    srcToDstVec = (dstVec - srcVec) 
    for node_ in twist_joints:
        posVec = srcVec + srcToDstVec * i/(numNodes + 1)
        cmds.xform(
            node_,
            translation=(posVec.x, posVec.y, posVec.z),
            worldSpace=True)
        i += 1