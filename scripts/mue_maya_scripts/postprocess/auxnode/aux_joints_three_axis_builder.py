try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import cymel.main as cm

from . import aux_joint_three_axis_rot_driver
from ...gui import widget as gui_widget

class Widget(QtWidgets.QWidget):
    def __init__(self, parent=None, *args, **kwargs):
        super(Widget, self).__init__(parent, *args, **kwargs)
        form_layout = QtWidgets.QFormLayout()

        self.driver_node_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("Driver Node", self.driver_node_line_edit)

        #################################################################################################################
        # helper
        #################################################################################################################
        self.create_helper_node_box = QtWidgets.QCheckBox()
        form_layout.addRow("Create Helper Node",self.create_helper_node_box)       

        self.twist_box = QtWidgets.QCheckBox()
        form_layout.addRow("Twist",self.twist_box)

        self.parent_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("Parent", self.parent_line_edit)
        # Create Helper Node の状態に応じて切り替え
        self.create_helper_node_box.toggled.connect(
            self.twist_box.setEnabled
        )
        self.twist_box.setEnabled(False)
        self.twist_box.setChecked(True)
        self.parent_line_edit.setEnabled(True)

        #################################################################################################################
        # Aux Joint
        #################################################################################################################
        self.aux_joint_name_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("Aux Joint Name", self.aux_joint_name_line_edit)

        #################################################################################################################
        # Driver Rotation Axis
        #################################################################################################################
        self.button_group_rot_axis = QtWidgets.QButtonGroup(self)

        self.btn_y_axis = QtWidgets.QRadioButton("Y")
        self.button_group_rot_axis.addButton(self.btn_y_axis, 0)
        self.btn_z_axis = QtWidgets.QRadioButton("Z")
        self.button_group_rot_axis.addButton(self.btn_z_axis, 1)

        layout_radio = QtWidgets.QHBoxLayout()
        layout_radio.addWidget(self.btn_y_axis)
        self.btn_y_axis.setChecked(True)
        layout_radio.addWidget(self.btn_z_axis)

        form_layout.addRow("Driver Rotation Axis", layout_radio)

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
        
        form_layout.addRow("Driven Attribute", layout_radio)

        gui_widget.build_module_base_layout(
            self, form_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked,
            set_button_name="Set Driver And Parent")




    def on_set_clicked(self):
        driver, parent = cm.selection
        self.driver_node_line_edit.setText(driver.name())
        self.parent_line_edit.setText(parent.name())


    def on_build_clicked(self):
        # TODO: raise error if helper node already exists and create helper node box is checked.
        driver_node = cm.O(self.driver_node_line_edit.text())
        driver_ry = self.btn_y_axis.isChecked()
        driver_rz = self.btn_z_axis.isChecked()
        aux_name = self.aux_joint_name_line_edit.text()
        parent = cm.O(self.parent_line_edit.text())        
        create_helper_node = self.create_helper_node_box.isChecked()
        twist = self.twist_box.isChecked()        
        driven_s = self.btn_s.isChecked()
        driven_r = self.btn_r.isChecked()
        driven_t = self.btn_t.isChecked()            

        aux_joint_three_axis_rot_driver.build(
            driver_node=driver_node,
            driver_ry=driver_ry,
            driver_rz=driver_rz,
            aux_name=aux_name,
            parent=parent,
            create_helper_node=create_helper_node,
            twist=twist,
            driven_s=driven_s,
            driven_r=driven_r,
            driven_t=driven_t
        )


    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits(
            (
                self.driver_node_line_edit,
                self.target_parent_line_edit
            )
        )