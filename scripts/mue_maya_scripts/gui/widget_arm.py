from maya import cmds
from PySide2 import QtWidgets, QtCore

import cymel.main as cm

import mue_maya_scripts.rigmodules.body.arm as mue_arm


class MainWindow(QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Module")
        self.resize(180, 20)

        widget = ArmWidget()
        self.setCentralWidget(widget)


class ArmWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(ArmWidget, self).__init__(*args, **kwargs)

        self.target_root_line_edit = QtWidgets.QLineEdit()
        self.target_root_line_edit.setReadOnly(True)
        
        self.target_mid_line_edit = QtWidgets.QLineEdit()
        self.target_mid_line_edit.setReadOnly(True)

        self.target_end_line_edit = QtWidgets.QLineEdit()
        self.target_end_line_edit.setReadOnly(True)

        self.target_root_parent_line_edit = QtWidgets.QLineEdit()
        self.target_root_parent_line_edit.setReadOnly(True)

        self.set_button = QtWidgets.QPushButton("Set")
        self.build_button = QtWidgets.QPushButton("Build")
        policy = QtWidgets.QSizePolicy.Expanding
        self.set_button.setSizePolicy(policy, policy)
        self.build_button.setSizePolicy(policy, policy)
        button_layout = QtWidgets.QHBoxLayout()
        button_layout.addWidget(self.set_button)
        button_layout.addWidget(self.build_button)

        layout = QtWidgets.QFormLayout()
        self.setLayout(layout)

        layout.addRow("Upper Arm Joint", self.target_root_line_edit)
        layout.addRow("Forearm Joint", self.target_mid_line_edit)
        layout.addRow("Hand Joint", self.target_end_line_edit)
        layout.addRow("Upper Arm Parent Joint", self.target_root_parent_line_edit)
        

        layout.addRow("", button_layout)

        self.set_button.clicked.connect(self.on_set_clicked)
        self.build_button.clicked.connect(self.on_build_clicked)
            
    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.target_root_line_edit.setText(selection[0])
        self.target_mid_line_edit.setText(selection[1])
        self.target_end_line_edit.setText(selection[2])
        self.target_root_parent_line_edit.setText(selection[3])

    def on_build_clicked(self):
        text_root = self.target_root_line_edit.text()
        text_mid = self.target_mid_line_edit.text()
        text_end = self.target_end_line_edit.text()
        text_root_parent = self.target_root_parent_line_edit.text()
        targets = (cm.nt.Transform(text_root), cm.nt.Transform(text_mid), cm.nt.Transform(text_end))
        mue_arm.build(targets, cm.nt.Transform(text_root_parent))


main_window = MainWindow()
main_window.show()