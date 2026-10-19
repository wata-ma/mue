from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

from mue_maya_scripts.dependencies import cymel as cm

from . import build as build_hand
from ...gui import widget as gui_widget

# TODO: fingers とthumb を分ける。


class HandWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(HandWidget, self).__init__(*args, **kwargs)
        module_layout = QtWidgets.QFormLayout()


        self.targets_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Fingers thumb root joints", self.targets_line_edit)
        
        self.targets_parent_line_edit = QtWidgets.QLineEdit()
        module_layout.addRow("Fingers thumb parent joint", self.targets_parent_line_edit)

        
        gui_widget.build_module_base_layout(self, module_layout, self.on_set_clicked, self.on_build_clicked, self.on_swap_side_clicked)



    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.targets_line_edit.setText(", ".join(selection[:-1]))
        self.targets_parent_line_edit.setText(selection[-1])


    def on_build_clicked(self):
        text_targets = self.targets_line_edit.text()
        targets_ = text_targets.split(", ")
        targets = [cm.nt.Joint(target) for target in targets_]
        text_targets_parent = self.targets_parent_line_edit.text()
        build_hand.main(targets, cm.nt.Transform(text_targets_parent))


    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits(
            (
                self.targets_line_edit,
                self.targets_parent_line_edit
            )
        )