from dataclasses import dataclass, fields

try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

from maya import cmds

import cymel.main as cm

from ..rigutils import joint, rotation
from ..rigmodules import ui


def build(target, bend_joint=None):
    dr = rotation.decompose(target)
    if bend_joint:
        target_bend = bend_joint
    if not bend_joint:
        target_bend = cm.O(cmds.createNode("joint", name=target.name() + "_bend"))
        cmds.matchTransform(target_bend, target)
        cmds.makeIdentity(target_bend, apply=True)
        joint.set_joint_orient(target_bend.name(), target.jointOrient.get())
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


class BuilderWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(BuilderWidget, self).__init__(*args, **kwargs)

        form_layout = QtWidgets.QFormLayout()
        self.target_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("Joint", self.target_line_edit)


        ui.build_module_base_layout(self, form_layout, self.on_set_clicked, self.on_build_clicked)

    def on_set_clicked(self):
        self.target_line_edit.setText(cmds.ls(selection=True)[0])

    def on_build_clicked(self):
        text_target = self.target_line_edit.text()
        target = cm.nt.Joint(text_target)
        build(target)