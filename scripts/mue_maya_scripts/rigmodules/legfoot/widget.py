from maya import cmds
from PySide2 import QtWidgets, QtCore

import cymel.main as cm

from . import build as build_leg_foot


# TODO: up vector を指定するボタンを実装する。


class LegFootWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(LegFootWidget, self).__init__(*args, **kwargs)

        layout = QtWidgets.QFormLayout()
        self.setLayout(layout)

        self.target_root_line_edit = QtWidgets.QLineEdit()
        self.target_root_line_edit.setReadOnly(True)
        layout.addRow("Thigh Joint", self.target_root_line_edit)

        self.target_mid_line_edit = QtWidgets.QLineEdit()
        self.target_mid_line_edit.setReadOnly(True)
        layout.addRow("Calf Joint", self.target_mid_line_edit)

        self.target_end_line_edit = QtWidgets.QLineEdit()
        self.target_end_line_edit.setReadOnly(True)
        layout.addRow("Foot Joint", self.target_end_line_edit)

        self.target_ball_line_edit = QtWidgets.QLineEdit()
        self.target_ball_line_edit.setReadOnly(True)
        layout.addRow("Ball Joint", self.target_ball_line_edit)

        self.target_toe_line_edit = QtWidgets.QLineEdit()
        self.target_toe_line_edit.setReadOnly(True)
        layout.addRow("Toe Joint", self.target_toe_line_edit)

        self.target_heel_line_edit = QtWidgets.QLineEdit()
        self.target_heel_line_edit.setReadOnly(True)
        layout.addRow("heel Joint", self.target_heel_line_edit)

        self.target_root_parent_line_edit = QtWidgets.QLineEdit()
        self.target_root_parent_line_edit.setReadOnly(True)
        layout.addRow("Leg Parent Joint", self.target_root_parent_line_edit)

        # Secondary Axis Button
        self.button_group = QtWidgets.QButtonGroup(self)
        layout_radio = QtWidgets.QHBoxLayout()
        self._buttons = {}
        for enum_member in build_leg_foot.SecondaryAxis:
            btn = QtWidgets.QRadioButton(enum_member.name)
            self.button_group.addButton(
                btn,
                enum_member.value
            )
            self._buttons[enum_member] = btn
            layout_radio.addWidget(btn)
        self._buttons[
            build_leg_foot.SecondaryAxis.POSITIVE_Y
        ].setChecked(True)
        layout.addRow("Secondary Axis", layout_radio)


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
        self.target_mid_line_edit.setText(selection[1])
        self.target_end_line_edit.setText(selection[2])
        self.target_ball_line_edit.setText(selection[3])
        self.target_toe_line_edit.setText(selection[4])
        self.target_heel_line_edit.setText(selection[5])
        self.target_root_parent_line_edit.setText(selection[6])

    def on_build_clicked(self):
        text_root = self.target_root_line_edit.text()
        text_mid = self.target_mid_line_edit.text()
        text_end = self.target_end_line_edit.text()
        text_ball = self.target_ball_line_edit.text()
        text_toe = self.target_toe_line_edit.text()
        text_heel = self.target_heel_line_edit.text()

        text_root_parent = self.target_root_parent_line_edit.text()
        targets = (cm.nt.Transform(text_root), cm.nt.Transform(text_mid), cm.nt.Transform(text_end), cm.nt.Transform(text_ball))
        upvector = build_leg_foot.SecondaryAxis(self.button_group.checkedId())
        build_leg_foot.main(targets, cm.nt.Joint(text_toe), cm.nt.Joint(text_heel), cm.nt.Transform(text_root_parent), upvector)