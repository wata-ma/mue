from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import cymel.main as cm

from ...constants import XYZ
from . import build as build_leg_rev_foot
from .. import ui


class LegRevFootWidget(QtWidgets.QWidget):
    def __init__(self, prebuild_widget, *args, **kwargs):
        super(LegRevFootWidget, self).__init__(*args, **kwargs)

        module_layout = QtWidgets.QFormLayout()

        self.target_root_line_edit = QtWidgets.QLineEdit()
        self.target_root_line_edit.setReadOnly(True)
        module_layout.addRow("Thigh Joint", self.target_root_line_edit)

        self.target_mid_line_edit = QtWidgets.QLineEdit()
        self.target_mid_line_edit.setReadOnly(True)
        module_layout.addRow("Calf Joint", self.target_mid_line_edit)

        self.target_end_line_edit = QtWidgets.QLineEdit()
        self.target_end_line_edit.setReadOnly(True)
        module_layout.addRow("Foot Joint", self.target_end_line_edit)

        self.target_ball_line_edit = QtWidgets.QLineEdit()
        self.target_ball_line_edit.setReadOnly(True)
        module_layout.addRow("Ball Joint", self.target_ball_line_edit)

        self.target_toe_line_edit = QtWidgets.QLineEdit()
        self.target_toe_line_edit.setReadOnly(True)
        module_layout.addRow("Toe Joint", self.target_toe_line_edit)

        self.target_heel_line_edit = QtWidgets.QLineEdit()
        self.target_heel_line_edit.setReadOnly(True)
        module_layout.addRow("heel Joint", self.target_heel_line_edit)

        self.target_root_parent_line_edit = QtWidgets.QLineEdit()
        self.target_root_parent_line_edit.setReadOnly(True)
        module_layout.addRow("Leg Parent Joint", self.target_root_parent_line_edit)
        
        # Ball Rotate Button
        self.button_group_ball_rotate_axis = QtWidgets.QButtonGroup()
        layout_radio = QtWidgets.QHBoxLayout()
        self._buttons = {}
        for enum_member in XYZ:
            btn = QtWidgets.QRadioButton(enum_member.name)
            self.button_group_ball_rotate_axis.addButton(
                btn,
                enum_member.value
            )
            self._buttons[enum_member] = btn
            layout_radio.addWidget(btn)
        self._buttons[
            XYZ.Y
        ].setChecked(True)
        module_layout.addRow("Ball Rotate Axis", layout_radio)
        
        # Primary Axis Button
        self.button_group_primary_axis = QtWidgets.QButtonGroup(self)
        layout_radio = QtWidgets.QHBoxLayout()
        self._buttons = {}
        for enum_member in build_leg_rev_foot.PrimaryAxis:
            btn = QtWidgets.QRadioButton(enum_member.name)
            self.button_group_primary_axis.addButton(
                btn,
                enum_member.value
            )
            self._buttons[enum_member] = btn
            layout_radio.addWidget(btn)
        self._buttons[
            build_leg_rev_foot.PrimaryAxis.POSITIVE_X
        ].setChecked(True)
        module_layout.addRow("Primary Axis", layout_radio)

        # Secondary Axis Button
        self.button_group_secondary_axis = QtWidgets.QButtonGroup(self)
        layout_radio = QtWidgets.QHBoxLayout()
        self._buttons = {}
        for enum_member in build_leg_rev_foot.SecondaryAxis:
            btn = QtWidgets.QRadioButton(enum_member.name)
            self.button_group_secondary_axis.addButton(
                btn,
                enum_member.value
            )
            self._buttons[enum_member] = btn
            layout_radio.addWidget(btn)
        self._buttons[
            build_leg_rev_foot.SecondaryAxis.POSITIVE_Y
        ].setChecked(True)
        module_layout.addRow("Secondary Axis", layout_radio)
        self.prebuild_widget = prebuild_widget
        ui.build_module_base_layout(self, module_layout, self.on_set_clicked, self.on_build_clicked, self.on_swap_side_clicked)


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
        ball_rotate_axis = XYZ(self.button_group_ball_rotate_axis.checkedId())
        primary_axis = build_leg_rev_foot.SecondaryAxis(self.button_group_primary_axis.checkedId())
        secondary_axis = build_leg_rev_foot.SecondaryAxis(self.button_group_secondary_axis.checkedId())
        build_leg_rev_foot.main(
            targets,
            cm.nt.Joint(text_toe), cm.nt.Joint(text_heel),
            cm.nt.Transform(text_root_parent),
            ball_rotate_axis,
            primary_axis,
            secondary_axis)


    def on_swap_side_clicked(self):
        ui.swap_side_lineedits(
            (
                self.target_root_line_edit,
                self.target_mid_line_edit,
                self.target_end_line_edit,
                self.target_ball_line_edit,
                self.target_toe_line_edit,
                self.target_heel_line_edit,
                self.target_root_parent_line_edit
            )
        )