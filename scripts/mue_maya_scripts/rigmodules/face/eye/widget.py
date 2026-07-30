from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import cymel.main as cm

from . import build as build_eye
from ... import ui


class EyeWidget(QtWidgets.QWidget):
    def __init__(self, prebuild_widget, *args, **kwargs):
        super(EyeWidget, self).__init__(*args, **kwargs)
        module_layout = QtWidgets.QFormLayout()


        self.target_main_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Eye Ball Joint", self.target_main_line_edit)

        self.targets_eyelid_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Eyelid Joints", self.targets_eyelid_line_edit)


        # Parent Control
        self.targets_parent_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Eye Parent Control", self.targets_parent_line_edit)



        ui.build_module_base_layout(self, module_layout, self.on_set_clicked, self.on_build_clicked, self.on_swap_side_clicked)

        self.prebuild_widget = prebuild_widget



       
    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.target_main_line_edit.setText(selection[0])
        self.targets_eyelid_line_edit.setText(", ".join(selection[1:-1]))
        self.targets_parent_line_edit.setText(selection[-1])


    def on_build_clicked(self):
        # Up
        target_main_ = self.target_main_line_edit.text()
        target_main = cm.O(target_main_)
        
        text_targets = self.targets_eyelid_line_edit.text()
        targets_eyelid_ = text_targets.split(", ")
        targets_eyelid = [cm.nt.Joint(target) for target in targets_eyelid_]


        text_targets_parent = self.targets_parent_line_edit.text()
        targets_parent = cm.O(text_targets_parent)
        
        build_eye.main(
           target_main,
           targets_eyelid,
           targets_parent,

           self.prebuild_widget.Naming)

    def on_swap_side_clicked(self):
        ui.swap_side_lineedits(
            (
                self.target_main_line_edit,
                self.targets_eyelid_line_edit,
                self.targets_parent_line_edit,
            ),
            self.prebuild_widget.Naming
        )