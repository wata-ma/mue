from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

from mue_maya_scripts.dependencies import cymel as cm

from . import build as build_root
from ...gui import widget as gui_widget

class RootWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(RootWidget, self).__init__(*args, **kwargs)

        form_layout = QtWidgets.QFormLayout()
        self.target_root_line_edit = QtWidgets.QLineEdit()
        self.target_root_line_edit.setReadOnly(True)
        form_layout.addRow("Root Transform", self.target_root_line_edit)

        gui_widget.build_module_base_layout(self, form_layout, self.on_set_clicked, self.on_build_clicked)

    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.target_root_line_edit.setText(selection[0])

    def on_build_clicked(self):
        text_root = self.target_root_line_edit.text()
        target = cm.nt.Transform(text_root)
        build_root.main(target)