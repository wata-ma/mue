from maya import cmds
from PySide2 import QtWidgets, QtCore

import cymel.main as cm

from . import build as build_spine1
from .. import ui


class Spine1Widget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(Spine1Widget, self).__init__(*args, **kwargs)
        layout = QtWidgets.QFormLayout()
        self.setLayout(layout)

        self.targets_line_edit = QtWidgets.QLineEdit()
        self.targets_line_edit.setReadOnly(True)
        layout.addRow("Spine joints", self.targets_line_edit)
        
        self.targets_parent_line_edit = QtWidgets.QLineEdit()
        self.targets_parent_line_edit.setReadOnly(True)
        layout.addRow("Spine parent joint", self.targets_parent_line_edit)

        button_layout = ui.create_module_buttons(self.on_set_clicked, self.on_build_clicked)
        layout.addRow("", button_layout)
            
    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.targets_line_edit.setText(", ".join(selection[:-1]))
        self.targets_parent_line_edit.setText(selection[-1])

    def on_build_clicked(self):
        text_targets = self.targets_line_edit.text()
        targets_ = text_targets.split(", ")
        targets = [cm.nt.Joint(target) for target in targets_]
        text_targets_parent = self.targets_parent_line_edit.text()

        build_spine1.main(targets, cm.nt.Transform(text_targets_parent))