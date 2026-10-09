from dataclasses import dataclass, fields

try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

from maya import cmds

import cymel.main as cm

from ..rigutils import joint, rotation
from ..gui import widget as gui_widget

def build(target, bend_joint_name, connect_to_t=True, connect_to_s=True):
    dr = rotation.decompose(target)
    if cmds.objExists(bend_joint_name):
        target_bend = cm.O(bend_joint_name)
    else:
        target_bend = cm.O(cmds.createNode("joint", name=bend_joint_name))
        cmds.matchTransform(target_bend, target)
        cmds.makeIdentity(target_bend, apply=True)
        joint.set_joint_orient(target_bend.name(), target.jointOrient.get())
        target_bend.setParent(cmds.listRelatives(target, parent=True)[0])
    settings = Settings()
    try:
        settings.add_attr(target_bend)
    except:
        print("Settings attributes are already added to " + bend_joint_name + ".")
    settings.set_attr(target_bend, target)
    dr.to_bend(target_bend)
    if connect_to_t:
        target.tx.connectTo(target_bend.tx)
        target.ty.connectTo(target_bend.ty)
        target.tz.connectTo(target_bend.tz)
    if connect_to_s:
        target.sx.connectTo(target_bend.sx)
        target.sy.connectTo(target_bend.sy)
        target.sz.connectTo(target_bend.sz)
                
                
    return target_bend


@dataclass
class Settings:
    postprocess: str = "postprocess"
    bendJoint: str = "bendJoint"
    sourceJoint: str = "sourceJoint"

    def add_attr(self, bend_joint):
        bend_joint.addAttr(self.postprocess, type="message")
        bend_joint.addAttr(self.bendJoint, type="message")
        bend_joint.addAttr(self.sourceJoint, type="string")

    def set_attr(self, bend_joint, source_joint):
        bend_joint.plug(self.sourceJoint).set(source_joint.name())

    def delete_attr(self, bend_joint):
        for field in fields(self):
            attr_name = getattr(self, field.name)
            if cmds.attributeQuery(attr_name, node=bend_joint.name(), exists=True):
                cmds.deleteAttr(bend_joint.name() + f".{attr_name}")

    def get_data(self, bend_joint):
        data = {}
        for field in fields(self)[2:]:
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
        form_layout.addRow("Target Joint", self.target_line_edit)
        self.bend_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("Bend Joint Name", self.bend_line_edit)

        self.connect_to_t = QtWidgets.QCheckBox()
        form_layout.addRow("Connect To Bend Joint Pos", self.connect_to_t)

        self.connect_to_s = QtWidgets.QCheckBox()
        form_layout.addRow("Connect To Bend Joint Scale", self.connect_to_s)

        gui_widget.build_module_base_layout(self, form_layout, self.on_set_clicked, self.on_build_clicked)

    def on_set_clicked(self):
        sl = cmds.ls(selection=True)
        if len(sl) == 1:
            target_name = sl[0]
            self.target_line_edit.setText(target_name)
            self.bend_line_edit.setText(target_name + "_bend")
            return
        target_name, bend_target_name = sl
        self.target_line_edit.setText(target_name)
        self.bend_line_edit.setText(bend_target_name)
                
    def on_build_clicked(self):
        text_target = self.target_line_edit.text()
        target = cm.nt.Joint(text_target)
        build(
            target,
            self.bend_line_edit.text(),
            self.connect_to_t.isChecked(),
            self.connect_to_s.isChecked())