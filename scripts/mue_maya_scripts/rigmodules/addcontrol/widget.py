from pathlib import Path
import os
import json


from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import cymel.main as cm

from . import build as add_ctrl_build
from .. import ui
from ... import control_shape


class AddControlWidget(QtWidgets.QWidget):
    def __init__(self, prebuild_widget, *args, **kwargs):
        super(AddControlWidget, self).__init__(*args, **kwargs)

        form_layout = QtWidgets.QFormLayout()
        self.module_name_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("Module Name", self.module_name_line_edit)
        self.target_line_edit = QtWidgets.QLineEdit()
        self.target_line_edit.setReadOnly(True)
        form_layout.addRow("Joint", self.target_line_edit)

        self.target_parent_line_edit = QtWidgets.QLineEdit()
        self.target_parent_line_edit.setReadOnly(True)
        form_layout.addRow("Parent Joint", self.target_parent_line_edit)

        self.curve_name_box = QtWidgets.QComboBox()
        form_layout.addRow("Curve Name", self.curve_name_box)
        for curve_name in control_shape.CurveName:
           self.curve_name_box.addItem(curve_name.name.lower(), curve_name)


        vector_layout = QtWidgets.QHBoxLayout()

        self.spin_x = QtWidgets.QDoubleSpinBox()
        self.spin_x.setValue(1)  
        self.spin_x.setRange(1, 999)
        self.spin_y = QtWidgets.QDoubleSpinBox()
        self.spin_y.setValue(1)
        self.spin_y.setRange(1, 999)
        self.spin_z = QtWidgets.QDoubleSpinBox()
        self.spin_z.setValue(1)
        self.spin_z.setRange(1, 999)

        for spin in (self.spin_x, self.spin_y, self.spin_z):
            spin.setDecimals(3)
            vector_layout.addWidget(spin)

        form_layout.addRow("Curve Size", vector_layout)


        self.curve_size_presets_box = QtWidgets.QComboBox()
        form_layout.addRow("Curve Size Presets", self.curve_size_presets_box)
        for curve_size in control_shape.CurveSizePresets:
           self.curve_size_presets_box.addItem(curve_size.name.lower(), curve_size)
        self.curve_size_presets_box.currentIndexChanged.connect(lambda _: self.on_curve_size_presets_changed())
        
        ui.build_module_base_layout(self, form_layout, self.on_set_clicked, self.on_build_clicked, self.on_swap_side_clicked)
        self.prebuild_widget = prebuild_widget
        try:
            self.initialize_value()
        except:
            pass


    def initialize_value(self):
        with open(Path(__file__).parent / "ui_data.json", "r" ) as f:
            data = json.load(f)
        self.module_name_line_edit.setText(data["module_name"])
        self.target_line_edit.setText(data["target"])
        self.target_parent_line_edit.setText(data["parent_target"])
        self.curve_name_box.setCurrentIndex(data["curve_name"])
        self.spin_x.setValue(data["curve_size"][0])
        self.spin_y.setValue(data["curve_size"][1])
        self.spin_z.setValue(data["curve_size"][2])
        self.curve_size_presets_box.setCurrentIndex(data["curve_size_presets"])

    def on_curve_size_presets_changed(self):
        self.spin_x.setValue(self.curve_size_presets_box.currentData().size[0])
        self.spin_y.setValue(self.curve_size_presets_box.currentData().size[1])
        self.spin_z.setValue(self.curve_size_presets_box.currentData().size[2])


    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.target_line_edit.setText(selection[0])
        self.target_parent_line_edit.setText(selection[1])
        

    def on_build_clicked(self):
        text_module_name = self.module_name_line_edit.text()
        text_target = self.target_line_edit.text()
        target = cm.nt.Transform(text_target)
        text_target_parent = self.target_parent_line_edit.text()
        target_parent = cm.nt.Transform(text_target_parent)
        curve_name = self.curve_name_box.currentData()
        curve_size = (self.spin_x.value(), self.spin_y.value(), self.spin_z.value())
        add_ctrl_build.main(
            text_module_name,
            target,
            target_parent,
            self.prebuild_widget.Naming,
            shape_size=curve_size,
            shape_name=curve_name)

        # export to json file


        export_add_control_data(
            str(Path(__file__).parent / "ui_data.json"),
            text_module_name,
            text_target,
            text_target_parent,
            self.curve_name_box.currentIndex(),
            curve_size,
            self.curve_size_presets_box.currentIndex())
    
    def on_swap_side_clicked(self):
        naming = self.prebuild_widget.Naming
        ui.swap_side_lineedits(
            (
                self.target_line_edit,
                self.target_parent_line_edit
            ),
            naming

        )

def export_add_control_data(
    rig_settings_path: str,
    module_name,
    target,
    parent_target,
    curve_name,
    curve_size,
    curve_size_presets):
    
    module_data = {
        "module_name": module_name,
        "target": target,
        "parent_target": parent_target,
        "curve_name": curve_name,
        "curve_size": curve_size,
        "curve_size_presets": curve_size_presets 
    }
    with open(rig_settings_path, "w", encoding="utf-8") as f:
        json.dump(
            module_data,
            f,
            indent=4,
            ensure_ascii=False
        )