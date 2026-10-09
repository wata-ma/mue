from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import cymel.main as cm

from . import build as build_spine
from ...gui import widget as gui_widget

class SpineWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(SpineWidget, self).__init__(*args, **kwargs)
        module_layout = QtWidgets.QFormLayout()

        self.targets_line_edit = QtWidgets.QLineEdit()
        self.targets_line_edit.setReadOnly(True)
        module_layout.addRow("Spine joints", self.targets_line_edit)
        
        self.targets_parent_line_edit = QtWidgets.QLineEdit()
        self.targets_parent_line_edit.setReadOnly(True)
        module_layout.addRow("Spine parent joint", self.targets_parent_line_edit)

        self.seg0_jnt_nun_spinbox = QtWidgets.QSpinBox()
        self.seg0_jnt_nun_spinbox.setMinimum(2)
        self.seg0_jnt_nun_spinbox.setMaximum(100)
        self.seg0_jnt_nun_spinbox.setValue(2)
        module_layout.addRow("Num chain segment 0", self.seg0_jnt_nun_spinbox)

        self.seg1_jnt_nun_spinbox = QtWidgets.QSpinBox()
        self.seg1_jnt_nun_spinbox.setMinimum(2)
        self.seg1_jnt_nun_spinbox.setMaximum(100)
        self.seg1_jnt_nun_spinbox.setValue(2)
        module_layout.addRow("Num chain segment 1", self.seg1_jnt_nun_spinbox)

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
        settings_grp_name = "spine_setup_grp"
        seg0_jnt_nun_value = self.seg0_jnt_nun_spinbox.value()
        seg1_jnt_nun_value = self.seg1_jnt_nun_spinbox.value()
        
        build_spine.main(targets, seg0_jnt_nun_value, seg1_jnt_nun_value, cm.nt.Transform(text_targets_parent), settings_grp_name)