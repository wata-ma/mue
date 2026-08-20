try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

from ..rigmodules import ui

import maya.cmds as cmds
import cymel.main as cm


from ..rigutils import sdk as sdk
from . import helper_joint as helper_joint
from . import aux_joint


class Widget(QtWidgets.QWidget):
    def __init__(self, parent=None, *args, **kwargs):
        super(Widget, self).__init__(parent, *args, **kwargs)
        form_layout = QtWidgets.QFormLayout()

        self.driver_node_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("Driver Node", self.driver_node_line_edit)

        self.create_helper_button = QtWidgets.QPushButton("Create Aux Helper Joint")
        self.create_helper_button.clicked.connect(ui.Callback(self.on_create_helper_button_clicked))
        self.create_helper_button.setSizePolicy(
                QtWidgets.QSizePolicy.Expanding,
                QtWidgets.QSizePolicy.Fixed
            )
        form_layout.addRow(self.create_helper_button)

        self.create_helper_no_twist_button = QtWidgets.QPushButton("Create Aux Helper No Twist Joint")
        self.create_helper_no_twist_button.clicked.connect(ui.Callback(self.on_create_helper_no_twist_button_clicked))
        self.create_helper_no_twist_button.setSizePolicy(
                QtWidgets.QSizePolicy.Expanding,
                QtWidgets.QSizePolicy.Fixed
            )
        form_layout.addRow(self.create_helper_no_twist_button)

        self.helper_joint_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("Aux Helper Joint", self.helper_joint_line_edit)

        self.aux_joint_name_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("Aux Joint Name", self.aux_joint_name_line_edit)
        
        # Driver Rotation Axis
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

        # Driven Attribute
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

        ui.build_module_base_layout(self, form_layout, self.on_set_clicked, self.on_build_clicked, self.on_swap_side_clicked)


    def on_create_helper_button_clicked(self):
        driver_node = cm.O(self.driver_node_line_edit.text())
        helper = helper_joint.build_half_bend_joint(driver_node, True)
        self.helper_joint_line_edit.setText(helper.name())


    def on_create_helper_no_twist_button_clicked(self):
        driver_node = cm.O(self.driver_node_line_edit.text())
        helper = helper_joint.build_half_bend_joint(driver_node, False)
        self.helper_joint_line_edit.setText(helper.name())


    def on_set_clicked(self):
        selection = cm.selection
        if len(selection) == 1:
            self.driver_node_line_edit.setText(selection[0].name())
            return
        self.driver_node_line_edit.setText(selection[0].name())
        self.helper_joint_line_edit.setText(selection[1].name())


    def on_build_clicked(self):
        driver_node = cm.O(self.driver_node_line_edit.text())
        init_rotation_driver_three_axis(
            driver_node, 
            self.aux_joint_name_line_edit.text(),
            self.helper_joint_line_edit.text(),
            driver_ry=self.btn_y_axis.isChecked(),
            driver_rz=self.btn_z_axis.isChecked(),
            
            driven_s=self.btn_s.isChecked(),
            driven_r=self.btn_r.isChecked(),
            driven_t=self.btn_t.isChecked())

    
    def on_swap_side_clicked(self):
        ui.swap_side_lineedits(
            (
                self.driver_node_line_edit,
                self.target_parent_line_edit
            )
        )


def init_rotation_driver_three_axis(
    driver_node,
    aux_name,
    aux_helper,
    driver_ry=False,
    driver_rz=False,
    driven_s=False,
    driven_r=False,
    driven_t=False):
    """_summary_

    Args:
        driver_joint (cm.nt.Joint): _description_
        aux_name (str): _description_
        aux_helper (cm.nt.Joint): _description_
        driver_ry (bool): _description_
        driver_rz (bool): _description_
        driven_s (bool): _description_
        driven_r (bool): _description_
        driven_t (bool): _description_

    Returns:
        _type_: _description_
    """
    if cmds.objExists(aux_name):
        aux = cm.O(aux_name)
    else:
        aux = aux_joint.create(aux_name, aux_helper)
    sdk_driver = sdk.initialize_bend_driver(driver_node, driver_ry, driver_rz)
    return sdk.initialize_bend_driven(sdk_driver, aux, driven_s, driven_r, driven_t)