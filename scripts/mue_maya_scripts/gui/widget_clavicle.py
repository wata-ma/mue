from maya import cmds
from PySide2 import QtWidgets, QtCore

import cymel.main as cm

import mue_maya_scripts.rigmodules.body.clavicle as mue_clavicle


class ClavicleWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(ClavicleWidget, self).__init__(*args, **kwargs)
        layout = QtWidgets.QFormLayout()
        self.setLayout(layout)

        self.target_root_line_edit = QtWidgets.QLineEdit()
        self.target_root_line_edit.setReadOnly(True)
        layout.addRow("Clavicle joint", self.target_root_line_edit)
        
        self.target_end_line_edit = QtWidgets.QLineEdit()
        self.target_end_line_edit.setReadOnly(True)
        layout.addRow("Clavicle end joint", self.target_end_line_edit)

        self.targets_parent_line_edit = QtWidgets.QLineEdit()
        self.targets_parent_line_edit.setReadOnly(True)
        layout.addRow("Clavicle parent joint", self.targets_parent_line_edit)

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
        
        mue_clavicle.build(target_root, target_end, target_parent)