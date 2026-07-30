from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import cymel.main as cm

from . import build as build_mouth
from ... import ui


class MouthWidget(QtWidgets.QWidget):
    def __init__(self, prebuild_widget, *args, **kwargs):
        super(MouthWidget, self).__init__(*args, **kwargs)
        module_layout = QtWidgets.QFormLayout()

        # Up
        self.set_up_targets_btn = QtWidgets.QPushButton("Set Up Top Joint And Button Left Joints")
        module_layout.addRow(self.set_up_targets_btn)
        self.set_up_targets_btn.clicked.connect(self.on_set_up_targets_clicked)

        self.target_up_top_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Up Top Lip Joint", self.target_up_top_line_edit)

        self.targets_up_left_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Up Left Lip Joints", self.targets_up_left_line_edit)

        # Button
        self.set_bottom_targets_btn = QtWidgets.QPushButton("Set Button Top Joint And Button Left Joints")
        module_layout.addRow(self.set_bottom_targets_btn)
        self.set_bottom_targets_btn.clicked.connect(self.on_set_bottom_targets_clicked)

        self.target_bottom_top_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Button Top Lip Joint", self.target_bottom_top_line_edit)

        self.targets_bottom_left_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Button Left Lip Joints", self.targets_bottom_left_line_edit)

        # Jaw
        self.target_jaw_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Jaw Joint", self.target_jaw_line_edit)

        self.target_jaw_tip_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Jaw Tip Joint", self.target_jaw_tip_line_edit)

        # Parent Control
        self.targets_parent_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Lip Parent Control", self.targets_parent_line_edit)



        ui.build_module_base_layout(self, module_layout, self.on_set_clicked, self.on_build_clicked)

        self.prebuild_widget = prebuild_widget

    def on_set_up_targets_clicked(self):
       selection = cmds.ls(selection=True)
       self.target_up_top_line_edit.setText(selection[0])
       self.targets_up_left_line_edit.setText(", ".join(selection[1:]))

    def on_set_bottom_targets_clicked(self):
       selection = cmds.ls(selection=True)
       self.target_bottom_top_line_edit.setText(selection[0])
       self.targets_bottom_left_line_edit.setText(", ".join(selection[1:]))
       
    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.target_jaw_line_edit.setText(selection[0])
        self.target_jaw_tip_line_edit.setText(selection[1])
        self.targets_parent_line_edit.setText(selection[2])


    def on_build_clicked(self):
        # Up
        target_up_top_ = self.target_up_top_line_edit.text()
        target_up_top = cm.nt.Joint(target_up_top_)
        
        text_targets = self.targets_up_left_line_edit.text()
        targets_up_left_ = text_targets.split(", ")
        targets_up_left = [cm.nt.Joint(target) for target in targets_up_left_]

        # Button
        target_bottom_top_ = self.target_bottom_top_line_edit.text()
        target_bottom_top = cm.nt.Joint(target_bottom_top_)
        
        text_targets = self.targets_bottom_left_line_edit.text()
        targets_bottom_left_ = text_targets.split(", ")
        targets_bottom_left = [cm.nt.Joint(target) for target in targets_bottom_left_]

        # Jaw
        text_target_jaw = self.target_jaw_line_edit.text()
        target_jaw = cm.nt.Joint(text_target_jaw)

        
        text_target_jaw_tip = self.target_jaw_tip_line_edit.text()
        target_jaw_tip = cm.O(text_target_jaw_tip)

        text_targets_parent = self.targets_parent_line_edit.text()
        targets_parent = cm.O(text_targets_parent)
        
        build_mouth.main(
           target_up_top,
           targets_up_left,
           target_bottom_top,
           targets_bottom_left,
           target_jaw,
           target_jaw_tip,
           targets_parent,
           self.prebuild_widget.Naming)