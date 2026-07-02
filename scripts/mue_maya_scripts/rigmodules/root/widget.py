from maya import cmds
from PySide2 import QtWidgets, QtCore

import cymel.main as cm

from . import build as build_root
from .. import ui

class RootWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(RootWidget, self).__init__(*args, **kwargs)

        layout = QtWidgets.QFormLayout()
        self.setLayout(layout)

        self.target_root_line_edit = QtWidgets.QLineEdit()
        self.target_root_line_edit.setReadOnly(True)
        layout.addRow("Root Transform", self.target_root_line_edit)

        button_layout = ui.create_module_buttons(self.on_set_clicked, self.on_build_clicked)
        layout.addRow("", button_layout)
            
    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.target_root_line_edit.setText(selection[0])

    def on_build_clicked(self):
        text_root = self.target_root_line_edit.text()
        target = cm.nt.Transform(text_root)
        build_root.main(target)