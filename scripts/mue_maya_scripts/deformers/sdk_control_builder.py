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


        self.sdk_control_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("SDK Control Name", self.sdk_control_line_edit)
        self.driver_attr_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("Driver Attribute", self.driver_attr_line_edit)


        # Driven Attribute
        self.button_group_driven = QtWidgets.QButtonGroup(self)

        self.btn_t = QtWidgets.QRadioButton("Translate")
        self.button_group_driven.addButton(self.btn_t, 0)

        self.btn_r = QtWidgets.QRadioButton("Rotate")
        self.button_group_driven.addButton(self.btn_r, 1)

        self.btn_s = QtWidgets.QRadioButton("Scale")
        self.button_group_driven.addButton(self.btn_s, 1)

        layout_radio = QtWidgets.QHBoxLayout()
        layout_radio.addWidget(self.btn_t)
        self.btn_t.setChecked(True)
        layout_radio.addWidget(self.btn_r)        
        layout_radio.addWidget(self.btn_s)
        
        form_layout.addRow("Driven Attribute", layout_radio)

        ui.build_module_base_layout(self, form_layout, self.on_set_clicked, self.on_build_clicked, self.on_swap_side_clicked)
        

    def on_set_clicked(self):
        sl = cmds.ls(sl=True)
        attr_name = cmds.channelBox("mainChannelBox", query=True, selectedMainAttributes=True)[0]
        self.driver_attr_line_edit.setText(sl[1] + "." + attr_name)
        sdk_control = sl[0]
        self.sdk_control_line_edit.setText(sdk_control)
                


    def on_build_clicked(self):
        driver_attr = cm.Plug(self.driver_attr_line_edit.text())
        sdk_control = cm.O(self.sdk_control_line_edit.text())
        sdk.initialize_sdk(
            driver_attr,
            sdk_control,
            s=self.btn_s.isChecked(),
            r=self.btn_r.isChecked(),
            t=self.btn_t.isChecked())



    
    def on_swap_side_clicked(self):
        ui.swap_side_lineedits(
            (
                self.driver_attr_line_edit,
                self.sdk_control_line_edit
            )
        )