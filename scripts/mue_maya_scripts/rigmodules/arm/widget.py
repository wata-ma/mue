from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets
import cymel.main as cm

from . import build as build_arm
from .. import ui


class ArmWidget(QtWidgets.QWidget):
    def __init__(self, prebuild_widget, *args, **kwargs):
        super(ArmWidget, self).__init__(*args, **kwargs)

        layout = QtWidgets.QFormLayout()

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

        # Primary Axis Button
        self.button_group_primary_axis = QtWidgets.QButtonGroup(self)
        layout_radio = QtWidgets.QHBoxLayout()
        self._buttons = {}
        for enum_member in build_arm.PrimaryAxis:
            btn = QtWidgets.QRadioButton(enum_member.name)
            self.button_group_primary_axis.addButton(
                btn,
                enum_member.value
            )
            self._buttons[enum_member] = btn
            layout_radio.addWidget(btn)
        self._buttons[
            build_arm.PrimaryAxis.POSITIVE_X
        ].setChecked(True)
        layout.addRow("Primary Axis", layout_radio)

        # Secondary Axis Button
        self.button_group_secondary_axis = QtWidgets.QButtonGroup(self)
        layout_radio = QtWidgets.QHBoxLayout()
        self._buttons = {}
        for enum_member in build_arm.SecondaryAxis:
            btn = QtWidgets.QRadioButton(enum_member.name)
            self.button_group_secondary_axis.addButton(
                btn,
                enum_member.value
            )
            self._buttons[enum_member] = btn
            layout_radio.addWidget(btn)
        self._buttons[
            build_arm.SecondaryAxis.POSITIVE_Y
        ].setChecked(True)
        layout.addRow("Secondary Axis", layout_radio)

        
        ui.build_module_base_layout(self, layout, self.on_set_clicked, self.on_build_clicked, self.on_swap_side_clicked)
        self.prebuild_widget = prebuild_widget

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
        primary_axis = build_arm.SecondaryAxis(self.button_group_primary_axis.checkedId())
        secondary_axis = build_arm.SecondaryAxis(self.button_group_secondary_axis.checkedId())
        build_arm.main(targets, cm.nt.Transform(text_root_parent), self.prebuild_widget.Naming, primary_axis,secondary_axis)


    def on_swap_side_clicked(self):
        ui.swap_side_lineedits(
            (
                self.target_root_line_edit,
                self.target_mid_line_edit,
                self.target_end_line_edit,
                self.target_root_parent_line_edit,
            ),
            self.prebuild_widget.Naming
        )