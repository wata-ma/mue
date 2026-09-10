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