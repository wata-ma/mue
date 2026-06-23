from maya import cmds
from PySide2 import QtWidgets, QtCore

import cymel.main as cm

import mue_maya_scripts.rigmodules.body.spine as mue_spine


class SpineWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(SpineWidget, self).__init__(*args, **kwargs)
        layout = QtWidgets.QFormLayout()
        self.setLayout(layout)


        self.targets_line_edit = QtWidgets.QLineEdit()
        self.targets_line_edit.setReadOnly(True)
        layout.addRow("Spine joints", self.targets_line_edit)
        
        self.targets_parent_line_edit = QtWidgets.QLineEdit()
        self.targets_parent_line_edit.setReadOnly(True)
        layout.addRow("Spine parent joint", self.targets_parent_line_edit)

        self.seg0_jnt_nun_spinbox = QtWidgets.QSpinBox()
        self.seg0_jnt_nun_spinbox.setMinimum(2)
        self.seg0_jnt_nun_spinbox.setMaximum(100)
        self.seg0_jnt_nun_spinbox.setValue(2)
        layout.addRow("Num chain segment 0", self.seg0_jnt_nun_spinbox)

        self.seg1_jnt_nun_spinbox = QtWidgets.QSpinBox()
        self.seg1_jnt_nun_spinbox.setMinimum(2)
        self.seg1_jnt_nun_spinbox.setMaximum(100)
        self.seg1_jnt_nun_spinbox.setValue(2)
        layout.addRow("Num chain segment 1", self.seg1_jnt_nun_spinbox)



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
        # list をset しているからエラー
        self.targets_line_edit.setText(", ".join(selection[:-1]))

        self.targets_parent_line_edit.setText(selection[-1])

    def on_build_clicked(self):
        text_targets = self.targets_line_edit.text()
        targets_ = text_targets.split(", ")
        targets = [cm.nt.Joint(target) for target in targets_]
        text_targets_parent = self.targets_parent_line_edit.text()
        settings_grp_name = "spine_setup_grp"
        seg0_jnt_nun_value = self.seg0_jnt_nun_spinbox.value()
        seg1_jnt_nun_value = self.seg1_jnt_nun_spinbox.value()
        
        mue_spine.build(targets, seg0_jnt_nun_value, seg1_jnt_nun_value, cm.nt.Transform(text_targets_parent), settings_grp_name)