from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import cymel.main as cm

from . import build as add_ctrl_build
from .. import ui


class AddControlWidget(QtWidgets.QWidget):
    def __init__(self, prebuild_widget, *args, **kwargs):
        super(AddControlWidget, self).__init__(*args, **kwargs)

        form_layout = QtWidgets.QFormLayout()

        self.target_line_edit = QtWidgets.QLineEdit()
        self.target_line_edit.setReadOnly(True)
        form_layout.addRow("Joint", self.target_line_edit)

        self.target_parent_line_edit = QtWidgets.QLineEdit()
        self.target_parent_line_edit.setReadOnly(True)
        form_layout.addRow("Parent Joint", self.target_parent_line_edit)

        
        ui.build_module_base_layout(self, form_layout, self.on_set_clicked, self.on_build_clicked, self.on_swap_side_clicked)
        self.prebuild_widget = prebuild_widget

    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.target_line_edit.setText(selection[0])
        self.target_parent_line_edit.setText(selection[1])


    def on_build_clicked(self):
        text_target = self.target_line_edit.text()
        target = cm.nt.Transform(text_target)
        text_target_parent = self.target_parent_line_edit.text()
        target_parent = cm.nt.Transform(text_target_parent)
        add_ctrl_build.main(target, target_parent, self.prebuild_widget.Naming)

    
    def on_swap_side_clicked(self):
        naming = self.prebuild_widget.Naming
        ui.swap_side_lineedits(
            (
                self.target_line_edit,
                self.target_parent_line_edit
            ),
            naming

        )