import json
from pathlib import Path

from maya import cmds

try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

from mue_maya_scripts.dependencies import cymel as cm

from . import build as build_head
from ... import control_shape
from ...gui import widget as gui_widget


class HeadWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(HeadWidget, self).__init__(*args, **kwargs)

        form_layout = QtWidgets.QFormLayout()

        self.target_line_edit = QtWidgets.QLineEdit()
        self.target_line_edit.setReadOnly(True)
        form_layout.addRow("Joint", self.target_line_edit)

        self.target_parent_line_edit = QtWidgets.QLineEdit()
        self.target_parent_line_edit.setReadOnly(True)
        form_layout.addRow("Parent Joint", self.target_parent_line_edit)


        gui_widget.build_module_base_layout(self, form_layout, self.on_set_clicked, self.on_build_clicked, self.on_swap_side_clicked)


    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.target_line_edit.setText(selection[0])
        self.target_parent_line_edit.setText(selection[1])


    def on_build_clicked(self):
        text_target = self.target_line_edit.text()
        target = cm.nt.Transform(text_target)
        text_target_parent = self.target_parent_line_edit.text()
        target_parent = cm.nt.Transform(text_target_parent)
        build_head.main(
            target,
            target_parent
        )


    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits(
            (
                self.target_line_edit,
                self.target_parent_line_edit
            )
        )
