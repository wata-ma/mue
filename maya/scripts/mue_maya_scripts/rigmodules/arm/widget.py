from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets
from mue_maya_scripts.dependencies import cymel as cm

from . import build as build_arm
from ...gui import widget as gui_widget

class ArmWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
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
        self.primary_axis = gui_widget.EnumRadioButtons(
            build_arm.PrimaryAxis,
            build_arm.PrimaryAxis.POSITIVE_X,
        )
        layout.addRow("Primary Axis", self.primary_axis)

        self.secondary_axis = gui_widget.EnumRadioButtons(
            build_arm.SecondaryAxis,
            build_arm.SecondaryAxis.POSITIVE_Y,
        )
        layout.addRow("Secondary Axis", self.secondary_axis)

        
        gui_widget.build_module_base_layout(self, layout, self.on_set_clicked, self.on_build_clicked, self.on_swap_side_clicked)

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
        primary_axis = self.primary_axis.value()
        secondary_axis = self.secondary_axis.value()
        build_arm.main(targets, cm.nt.Transform(text_root_parent), primary_axis, secondary_axis)


    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits(
            (
                self.target_root_line_edit,
                self.target_mid_line_edit,
                self.target_end_line_edit,
                self.target_root_parent_line_edit,
            )
        )