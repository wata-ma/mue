from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

from mue_maya_scripts.dependencies import cymel as cm

from ...constants import XYZ
from . import build as build_leg_rev_foot
from ...gui import widget as gui_widget
from ...constants import PrimaryAxis, SecondaryAxis


class LegRevFootWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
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
        module_layout.addRow("Toe Transform", self.target_toe_line_edit)

        self.target_heel_line_edit = QtWidgets.QLineEdit()
        self.target_heel_line_edit.setReadOnly(True)
        module_layout.addRow("heel Transform", self.target_heel_line_edit)

        self.target_root_parent_line_edit = QtWidgets.QLineEdit()
        self.target_root_parent_line_edit.setReadOnly(True)
        module_layout.addRow("Leg Parent Joint", self.target_root_parent_line_edit)
        
        self.primary_axis = gui_widget.EnumRadioButtons(
            PrimaryAxis,
            PrimaryAxis.POSITIVE_X,
        )
        module_layout.addRow("Primary Axis", self.primary_axis)

        self.secondary_axis = gui_widget.EnumRadioButtons(
            SecondaryAxis,
            SecondaryAxis.POSITIVE_Y,
        )
        module_layout.addRow("Secondary Axis", self.secondary_axis)

        gui_widget.build_module_base_layout(
            self, module_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked
        )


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
        targets = (
            cm.O(text_root),
            cm.O(text_mid),
            cm.O(text_end),
            cm.O(text_ball)
        )
        primary_axis = self.primary_axis.value()
        secondary_axis = self.secondary_axis.value()
        build_leg_rev_foot.main(
            targets,
            cm.O(text_toe),
            cm.O(text_heel),
            cm.O(text_root_parent),
            XYZ(1),
            primary_axis,
            secondary_axis
        )


    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits(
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