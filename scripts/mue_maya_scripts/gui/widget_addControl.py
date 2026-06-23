from maya import cmds
from PySide2 import QtWidgets, QtCore

import cymel.main as cm

import mue_maya_scripts.rigmodules.addControl as mue_add_ctrl


class AddControlWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(AddControlWidget, self).__init__(*args, **kwargs)

        layout = QtWidgets.QFormLayout()
        self.setLayout(layout)

        self.target_line_edit = QtWidgets.QLineEdit()
        self.target_line_edit.setReadOnly(True)
        layout.addRow("Joint", self.target_line_edit)
        self.target_parent_line_edit = QtWidgets.QLineEdit()
        self.target_parent_line_edit.setReadOnly(True)
        layout.addRow("Parent Joint", self.target_parent_line_edit)

        self.set_button = QtWidgets.QPushButton("Set")
        self.build_button = QtWidgets.QPushButton("Build")
        policy = QtWidgets.QSizePolicy.Expanding
        self.set_button.setSizePolicy(policy, policy)
        self.build_button.setSizePolicy(policy, policy)
        button_layout = QtWidgets.QHBoxLayout()
        button_layout.addWidget(self.set_button)
        button_layout.addWidget(self.build_button)
        layout.addRow("", button_layout)

        self.set_button.clicked.connect(self.on_set_clicked)
        self.build_button.clicked.connect(self.on_build_clicked)
            
    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.target_line_edit.setText(selection[0])
        self.target_parent_line_edit.setText(selection[1])


    def on_build_clicked(self):
        text_target = self.target_line_edit.text()
        target = cm.nt.Transform(text_target)
        text_target_parent = self.target_parent_line_edit.text()
        target_parent = cm.nt.Transform(text_target_parent)
        mue_add_ctrl.build(target, target_parent)