from maya import cmds
from PySide2 import QtWidgets, QtCore

import cymel.main as cm

import mue_maya_scripts.rigmodules.root as mue_root


class RootWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(RootWidget, self).__init__(*args, **kwargs)

        layout = QtWidgets.QFormLayout()
        self.setLayout(layout)

        self.target_root_line_edit = QtWidgets.QLineEdit()
        self.target_root_line_edit.setReadOnly(True)
        layout.addRow("Root Transform", self.target_root_line_edit)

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


    def on_build_clicked(self):
        text_root = self.target_root_line_edit.text()
        target = cm.nt.Transform(text_root)
        mue_root.build(target)

"""
main_window = MainWindow()
main_window.show()
"""