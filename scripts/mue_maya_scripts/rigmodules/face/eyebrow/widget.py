from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import cymel.main as cm

from . import build as build_eyebrow
from ... import ui


class EyebrowWidget(QtWidgets.QWidget):
    def __init__(self, prebuild_widget, *args, **kwargs):
        super(EyebrowWidget, self).__init__(*args, **kwargs)
        module_layout = QtWidgets.QFormLayout()


        self.targets_eyebrow_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Eyebrow Joints", self.targets_eyebrow_line_edit)

        # Parent Control
        self.targets_parent_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Eyebrow Parent Control", self.targets_parent_line_edit)


        ui.build_module_base_layout(self, module_layout, self.on_set_clicked, self.on_build_clicked, self.on_swap_side_clicked)

        self.prebuild_widget = prebuild_widget



       
    def on_set_clicked(self):
        selection = cmds.ls(selection=True)

        self.targets_eyebrow_line_edit.setText(", ".join(selection[0:-1]))
        self.targets_parent_line_edit.setText(selection[-1])


    def on_build_clicked(self):
        
        text_targets = self.targets_eyebrow_line_edit.text()
        targets_eyebrow_ = text_targets.split(", ")
        targets_eyebrow = [cm.nt.Joint(target) for target in targets_eyebrow_]


        text_targets_parent = self.targets_parent_line_edit.text()
        targets_parent = cm.O(text_targets_parent)
        
        build_eyebrow.main(
           targets_eyebrow,
           targets_parent,

           self.prebuild_widget.Naming)

    def on_swap_side_clicked(self):
        ui.swap_side_lineedits(
            (
                self.targets_eyebrow_line_edit,
                self.targets_parent_line_edit,
            ),
            self.prebuild_widget.Naming
        )