try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import maya.cmds as cmds

import cymel.main as cm

from . import aux_joint_pos_driver
from ...rigmodules import ui


class Widget(QtWidgets.QWidget):
    def __init__(self, parent=None, *args, **kwargs):
        super(Widget, self).__init__(parent, *args, **kwargs)
        main_layout = QtWidgets.QFormLayout()

        self.driver_node_line_edit = QtWidgets.QLineEdit()
        main_layout.addRow("Driver Node", self.driver_node_line_edit)

        #################################################################################################################
        # Helper Node
        #################################################################################################################
        self.create_helper_node_box = QtWidgets.QCheckBox()
        main_layout.addRow("Create Helper Node",self.create_helper_node_box)       

        
        self.parent_line_edit = QtWidgets.QLineEdit()
        main_layout.addRow("Parent", self.parent_line_edit)

        self.parent_line_edit.setEnabled(True)

        #################################################################################################################
        # Aux Joint
        #################################################################################################################
        self.aux_joint_name_line_edit = QtWidgets.QLineEdit()
        main_layout.addRow("Aux Joint Name", self.aux_joint_name_line_edit)

        ################################################################################################################
        # Driver Rotation Axis
        ################################################################################################################
        
        self.btn_grp_pos_axis = QtWidgets.QButtonGroup()
        self.btn_x_axis = QtWidgets.QRadioButton("X")
        self.btn_y_axis = QtWidgets.QRadioButton("Y")
        self.btn_z_axis = QtWidgets.QRadioButton("Z")
        self.btn_grp_pos_axis.addButton(self.btn_x_axis, 0)
        self.btn_grp_pos_axis.addButton(self.btn_y_axis, 1)
        self.btn_grp_pos_axis.addButton(self.btn_z_axis, 2)

        layout_radio = QtWidgets.QHBoxLayout()
        layout_radio.addWidget(self.btn_x_axis)
        self.btn_x_axis.setChecked(True)
        layout_radio.addWidget(self.btn_y_axis)
        layout_radio.addWidget(self.btn_z_axis)
        
        main_layout.addRow("Driver Pos Axis", layout_radio)

        #################################################################################################################
        # Driven Attribute
        #################################################################################################################
        self.button_group_driven = QtWidgets.QButtonGroup(self)

        self.btn_t = QtWidgets.QRadioButton("Translate")
        self.button_group_driven.addButton(self.btn_t, 0)
        self.btn_r = QtWidgets.QRadioButton("Rotate")
        self.button_group_driven.addButton(self.btn_r, 1)
        self.btn_s = QtWidgets.QRadioButton("Scale")
        self.button_group_driven.addButton(self.btn_s, 2)

        layout_radio = QtWidgets.QHBoxLayout()
        layout_radio.addWidget(self.btn_t)
        self.btn_t.setChecked(True)
        layout_radio.addWidget(self.btn_r)
        layout_radio.addWidget(self.btn_s)

        main_layout.addRow("Driven Attribute", layout_radio)

        ui.build_module_base_layout(
            self,
            main_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked,
            "Set Driver And Parent")


    def on_set_clicked(self):
        driver, parent = cm.selection
        self.driver_node_line_edit.setText(driver.name())
        self.parent_line_edit.setText(parent.name())


    def on_build_clicked(self):

        driver_node = cm.O(self.driver_node_line_edit.text())
        driver_rx = self.btn_x_axis.isChecked()
        driver_ry = self.btn_y_axis.isChecked()
        driver_rz = self.btn_z_axis.isChecked()
        aux_name = self.aux_joint_name_line_edit.text()
        parent = cm.O(self.parent_line_edit.text())        
        create_helper_node = self.create_helper_node_box.isChecked()
        driven_s = self.btn_s.isChecked()
        driven_r = self.btn_r.isChecked()
        driven_t = self.btn_t.isChecked()       

        aux_joint_pos_driver.build(
            driver_node,
            driver_rx,
            driver_ry,
            driver_rz,
            aux_name,
            parent,
            create_helper_node,
            driven_s,
            driven_r,
            driven_t
        )


    def on_swap_side_clicked(self):
        ui.swap_side_lineedits(
            (
                self.driver_node_line_edit,
                self.target_parent_line_edit
            )
        )