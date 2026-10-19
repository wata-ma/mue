import maya.cmds as cmds

from ....gui import qt
from ....dependencies import cymel as cm

from . import build as build_eyeball
from ....gui import widget as gui_widget
from ....constants import XYZ

class Widget(qt.QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(Widget, self).__init__(*args, **kwargs)
        layout = qt.QtWidgets.QFormLayout()

        self.inf_eyeball_line_edit = qt.QtWidgets.QLineEdit()
        layout.addRow("Eyeball Influence", self.inf_eyeball_line_edit)

        self.inf_eyeball_parent_line_edit = qt.QtWidgets.QLineEdit()
        layout.addRow("Parent Influence", self.inf_eyeball_parent_line_edit)

        self.primary_axis = gui_widget.EnumRadioButtons(
            XYZ,
            XYZ.X,
        )
        layout.addRow("Primary Axis", self.primary_axis)

        self.negative_direction_checkbox = qt.QtWidgets.QCheckBox()
        layout.addRow("Negative Direction", self.negative_direction_checkbox)

        gui_widget.build_module_base_layout(
            self,
            layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked
        )


    def on_set_clicked(self):
        sl = cmds.ls(selection=True)
        self.inf_eyeball_line_edit.setText(sl[0])
        self.inf_eyeball_parent_line_edit.setText(sl[1])


    def on_build_clicked(self):
        text_target_root = self.inf_eyeball_line_edit.text()
        inf_root = cm.nt.Joint(text_target_root)
        
        text_target_parent = self.inf_eyeball_parent_line_edit.text()
        inf_parent = cm.O(text_target_parent)
        
        build_eyeball.main(
            inf_root, inf_parent,
            self.primary_axis.value(),
            self.negative_direction_checkbox.isChecked()
        )


    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits(
            (
                self.inf_eyeball_line_edit,
                self.inf_eyeball_parent_line_edit
            )
        )