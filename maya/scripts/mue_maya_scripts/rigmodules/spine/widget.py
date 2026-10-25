from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

from ...dependencies import cymel as cm

from . import build as build_spine
from ...gui import widget as gui_widget

class Spine1Widget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(Spine1Widget, self).__init__(*args, **kwargs)
        module_layout = QtWidgets.QFormLayout()

        self.targets_line_edit = QtWidgets.QLineEdit()
        self.targets_line_edit.setReadOnly(True)
        module_layout.addRow("Spine joints", self.targets_line_edit)
        
        self.targets_parent_line_edit = QtWidgets.QLineEdit()
        self.targets_parent_line_edit.setReadOnly(True)
        module_layout.addRow("Spine parent joint", self.targets_parent_line_edit)
   
        gui_widget.build_module_base_layout(self, module_layout, self.on_set_clicked, self.on_build_clicked)

    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.targets_line_edit.setText(", ".join(selection[:-1]))
        self.targets_parent_line_edit.setText(selection[-1])


    def on_build_clicked(self):
        text_targets = self.targets_line_edit.text()
        targets_ = text_targets.split(", ")
        targets = [cm.nt.Joint(target) for target in targets_]
        text_targets_parent = self.targets_parent_line_edit.text()

        build_spine.main(targets, cm.O(text_targets_parent))
