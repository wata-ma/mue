from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import cymel.main as cm

from . import build as build_clavicle
from .. import ui


class ClavicleWidget(QtWidgets.QWidget):
    def __init__(self, prebuild_widget, *args, **kwargs):
        super(ClavicleWidget, self).__init__(*args, **kwargs)
        layout = QtWidgets.QFormLayout()


        self.target_root_line_edit = QtWidgets.QLineEdit()
        self.target_root_line_edit.setReadOnly(True)
        layout.addRow("Clavicle joint", self.target_root_line_edit)
        
        self.target_end_line_edit = QtWidgets.QLineEdit()
        self.target_end_line_edit.setReadOnly(True)
        layout.addRow("Clavicle end joint", self.target_end_line_edit)

        self.targets_parent_line_edit = QtWidgets.QLineEdit()
        self.targets_parent_line_edit.setReadOnly(True)
        layout.addRow("Clavicle parent joint", self.targets_parent_line_edit)

        ui.build_module_base_layout(self, layout, self.on_set_clicked, self.on_build_clicked, self.on_swap_side_clicked)
        self.prebuild_widget = prebuild_widget

    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.target_root_line_edit.setText(selection[0])
        self.target_end_line_edit.setText(selection[1])
        self.targets_parent_line_edit.setText(selection[-1])


    def on_build_clicked(self):
        text_target_root = self.target_root_line_edit.text()
        target_root = cm.nt.Joint(text_target_root)
        
        text_target_end = self.target_end_line_edit.text()
        target_end = cm.nt.Joint(text_target_end)
        
        text_target_parent = self.targets_parent_line_edit.text()
        target_parent = cm.nt.Joint(text_target_parent)
        
        build_clavicle.main(target_root, target_end, target_parent, self.prebuild_widget.Naming)


    def on_swap_side_clicked(self):
        naming = self.prebuild_widget.Naming
        ui.swap_side_lineedits(
            (
                self.target_root_line_edit,
                self.target_end_line_edit,
                self.targets_parent_line_edit
            ),
            naming
        )