from maya import cmds
from PySide2 import QtWidgets, QtCore

import cymel.main as cm

from . import build as arm_build
from .. import ui


class ArmWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(ArmWidget, self).__init__(*args, **kwargs)

        layout = QtWidgets.QFormLayout()
        self.setLayout(layout)

        self.target_root_line_edit = QtWidgets.QLineEdit()
        self.target_root_line_edit.setReadOnly(True)
        layout.addRow("Upper Arm Joint", self.target_root_line_edit)        

        self.target_mid_line_edit = QtWidgets.QLineEdit()
        self.target_mid_line_edit.setReadOnly(True)
        layout.addRow("Forearm Joint", self.target_mid_line_edit)

        self.target_end_line_edit = QtWidgets.QLineEdit()
        self.target_end_line_edit.setReadOnly(True)
        layout.addRow("Hand Joint", self.target_end_line_edit)

        self.target_root_parent_line_edit = QtWidgets.QLineEdit()
        self.target_root_parent_line_edit.setReadOnly(True)
        layout.addRow("Upper Arm Parent Joint", self.target_root_parent_line_edit)

        # Secondary Axis Button
        self.button_group = QtWidgets.QButtonGroup(self)
        layout_radio = QtWidgets.QHBoxLayout()
        self._buttons = {}
        for enum_member in arm_build.SecondaryAxis:
            btn = QtWidgets.QRadioButton(enum_member.name)
            self.button_group.addButton(
                btn,
                enum_member.value
            )
            self._buttons[enum_member] = btn
            layout_radio.addWidget(btn)
        self._buttons[
            arm_build.SecondaryAxis.POSITIVE_Y
        ].setChecked(True)
        layout.addRow("Secondary Axis", layout_radio)

        button_layout = ui.create_module_buttons(self.on_set_clicked, self.on_build_clicked, self.on_swap_side_clicked)
        layout.addRow("", button_layout)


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
        upvector = arm_build.SecondaryAxis(self.button_group.checkedId())
        arm_build.main(targets, cm.nt.Transform(text_root_parent), upvector)


    def on_swap_side_clicked(self):
        ui.swap_side_lineedits(
            (
                self.target_root_line_edit,
                self.target_mid_line_edit,
                self.target_end_line_edit,
                self.target_root_parent_line_edit,
            )
        )