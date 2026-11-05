import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from ..gui import qt, maya_window
from ..gui import widget as gui_widget
from ..postprocess import bend_joint, twist_joints, helper_node
from ..postprocess.auxnode import (
    aux_joint_one_axis_rot_driver,
    aux_joint_three_axis_rot_driver,
    aux_joint_pos_driver,
    sdk_node,
)
from ..rigutils.sdk import settings as sdk_settings


def show():
    main_window = _MainWindow(parent=maya_window.get())
    main_window.show()


class _MainWindow(qt.QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(_MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Postprocess Builder")
        self.resize(800, 100)

        main_tabs = qt.QtWidgets.QTabWidget()
        self.setCentralWidget(main_tabs)

        main_tabs.addTab(_SdkBuilderWidget(), "SDK Builder")
        main_tabs.addTab(_HelperNodeBuilderWidget(), "Helper Node Builder")
        main_tabs.addTab(_BendJointBuilderWidget(), "Bend Joint Builder")
        main_tabs.addTab(_TwistJointBuilderWidget(), "Twist Joint Builder")


# -----------------------------------------------------------------------------
# SDKコントローラの新規作成
# -----------------------------------------------------------------------------
class _SdkBuilderWidget(qt.QtWidgets.QWidget):
    def __init__(self, parent=None, *args, **kwargs):
        super(_SdkBuilderWidget, self).__init__(parent, *args, **kwargs)

        self.widget_one_axis = _SdkDriverWidget(
            sdk_settings.DriverType.ONE_AXIS_ROT
        )
        self.widget_three_axis = _SdkDriverWidget(
            sdk_settings.DriverType.THREE_AXIS_ROT
        )
        self.widget_pos = _SdkDriverWidget(
            sdk_settings.DriverType.POSITION
        )

        self.stacked_widget = qt.QtWidgets.QStackedWidget()
        for widget in (
            self.widget_one_axis,
            self.widget_three_axis,
            self.widget_pos,
        ):
            self.stacked_widget.addWidget(widget)

        button_layout = qt.QtWidgets.QVBoxLayout()
        button_group = qt.QtWidgets.QButtonGroup(self)
        button_group.setExclusive(True)

        for label, widget in (
            ("One Axis", self.widget_one_axis),
            ("Three Axis", self.widget_three_axis),
            ("Position", self.widget_pos),
        ):
            button = qt.QtWidgets.QPushButton(label)
            button.setCheckable(True)
            button_group.addButton(button)
            button.clicked.connect(
                lambda checked=False, w=widget:
                self.stacked_widget.setCurrentWidget(w)
            )
            button_layout.addWidget(button)
            if widget == self.widget_one_axis:
                button.setChecked(True)

        button_layout.addStretch()
        main_layout = qt.QtWidgets.QHBoxLayout(self)
        main_layout.addLayout(button_layout)
        main_layout.addWidget(self.stacked_widget, 1)


class _SdkDriverWidget(qt.QtWidgets.QWidget):
    """新規SDKコントローラと最初のSDKノードを作る。"""

    def __init__(self, driver_type, parent=None):
        super(_SdkDriverWidget, self).__init__(parent)
        self.driver_type = driver_type
        form_layout = qt.QtWidgets.QFormLayout()

        self.driver_node_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow("Driver Node", self.driver_node_line_edit)

        self.parent_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow("Parent", self.parent_line_edit)

        self.aux_joint_name_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow("Aux Joint Name", self.aux_joint_name_line_edit)

        self.axis_buttons = qt.QtWidgets.QButtonGroup(self)
        axis_layout = qt.QtWidgets.QHBoxLayout()
        axes = ("X", "Y", "Z") if (
            driver_type == sdk_settings.DriverType.POSITION
        ) else ("Y", "Z")
        for axis in axes:
            button = qt.QtWidgets.QRadioButton(axis)
            self.axis_buttons.addButton(button)
            axis_layout.addWidget(button)
        self.axis_buttons.buttons()[0].setChecked(True)
        form_layout.addRow("Driver Axis", axis_layout)

        self.driven_buttons = qt.QtWidgets.QButtonGroup(self)
        driven_layout = qt.QtWidgets.QHBoxLayout()
        for label in ("Translate", "Rotate", "Scale"):
            button = qt.QtWidgets.QRadioButton(label)
            self.driven_buttons.addButton(button)
            driven_layout.addWidget(button)
        self.driven_buttons.buttons()[0].setChecked(True)
        form_layout.addRow("Driven Attribute", driven_layout)

        gui_widget.build_module_base_layout(
            self,
            form_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked,
            "Set Driver And Parent",
        )

    def on_set_clicked(self):
        selection = cm.selection()
        if len(selection) != 2:
            raise ValueError("Select the driver node, then the parent.")
        driver, parent = selection
        sdk_node.validate_driver_node(driver)
        self.driver_node_line_edit.setText(driver.name())
        self.parent_line_edit.setText(parent.name())

    def on_build_clicked(self):
        driver_node = cm.O(self.driver_node_line_edit.text())
        sdk_node.validate_driver_node(driver_node)
        aux_name = self.aux_joint_name_line_edit.text().strip()
        if not aux_name:
            raise ValueError("Enter Aux Joint Name.")
        if cmds.objExists(aux_name) or cmds.objExists(aux_name + "_sdk_ctrl"):
            raise ValueError(
                f'SDK controller "{aux_name}" already exists. '
                "Use the SDK Editor to add an SDK node."
            )
        parent = cm.O(self.parent_line_edit.text())

        axis = next(
            button.text().lower()
            for button in self.axis_buttons.buttons()
            if button.isChecked()
        )
        driven = next(
            button.text()
            for button in self.driven_buttons.buttons()
            if button.isChecked()
        )
        driven_s = driven == "Scale"
        driven_r = driven == "Rotate"
        driven_t = driven == "Translate"

        if self.driver_type == sdk_settings.DriverType.POSITION:
            return aux_joint_pos_driver.build(
                driver_node,
                axis == "x",
                axis == "y",
                axis == "z",
                aux_name,
                parent,
                driven_s,
                driven_r,
                driven_t,
            )

        builder = (
            aux_joint_one_axis_rot_driver
            if self.driver_type == sdk_settings.DriverType.ONE_AXIS_ROT
            else aux_joint_three_axis_rot_driver
        )
        return builder.build(
            driver_node,
            axis == "y",
            axis == "z",
            aux_name,
            parent,
            driven_s,
            driven_r,
            driven_t,
        )

    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits((
            self.driver_node_line_edit,
            self.parent_line_edit,
            self.aux_joint_name_line_edit,
        ))


# -----------------------------------------------------------------------------
# ヘルパーノードはSDKとは独立して生成する
# -----------------------------------------------------------------------------
class _HelperNodeBuilderWidget(qt.QtWidgets.QWidget):
    def __init__(self, parent=None):
        super(_HelperNodeBuilderWidget, self).__init__(parent)
        form_layout = qt.QtWidgets.QFormLayout()

        self.driver_node_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow("Driver Node", self.driver_node_line_edit)

        self.parent_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow("Parent", self.parent_line_edit)

        self.driver_type_combo = qt.QtWidgets.QComboBox()
        self.driver_type_combo.addItems(("One Axis", "Three Axis"))
        form_layout.addRow("Driver Type", self.driver_type_combo)

        axis_layout = qt.QtWidgets.QHBoxLayout()
        self.y_axis = qt.QtWidgets.QRadioButton("Y")
        self.z_axis = qt.QtWidgets.QRadioButton("Z")
        self.y_axis.setChecked(True)
        axis_layout.addWidget(self.y_axis)
        axis_layout.addWidget(self.z_axis)
        form_layout.addRow("Rotation Axis", axis_layout)

        self.twist_box = qt.QtWidgets.QCheckBox()
        self.twist_box.setChecked(True)
        form_layout.addRow("Twist", self.twist_box)

        self.driver_type_combo.currentIndexChanged.connect(
            self._update_mode
        )
        self._update_mode()

        gui_widget.build_module_base_layout(
            self,
            form_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked,
            "Set Driver And Parent",
        )

    def _update_mode(self, *_):
        three_axis = self.driver_type_combo.currentIndex() == 1
        self.parent_line_edit.setEnabled(three_axis)
        self.twist_box.setEnabled(three_axis)
        self.y_axis.setEnabled(not three_axis)
        self.z_axis.setEnabled(not three_axis)

    def on_set_clicked(self):
        selection = cm.selection()
        if not selection:
            raise ValueError("Select a driver node.")
        driver = selection[0]
        sdk_node.validate_driver_node(driver)
        self.driver_node_line_edit.setText(driver.name())
        if len(selection) >= 2:
            self.parent_line_edit.setText(selection[1].name())
        else:
            parents = cmds.listRelatives(driver, parent=True) or []
            self.parent_line_edit.setText(parents[0] if parents else "")

    def on_build_clicked(self):
        driver = cm.O(self.driver_node_line_edit.text())
        sdk_node.validate_driver_node(driver)

        if self.driver_type_combo.currentIndex() == 0:
            return helper_node.build_half_rot_joint(
                driver,
                ry=self.y_axis.isChecked(),
                rz=self.z_axis.isChecked(),
            )

        parent_name = self.parent_line_edit.text().strip()
        if not parent_name:
            raise ValueError("Enter Parent.")
        return helper_node.build_half_bend_joint_if_not_exists(
            driver, cm.O(parent_name), self.twist_box.isChecked()
        )

    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits((
            self.driver_node_line_edit,
            self.parent_line_edit,
        ))


# -----------------------------------------------------------------------------
# Bend joint builder
# -----------------------------------------------------------------------------
class _BendJointBuilderWidget(qt.QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(_BendJointBuilderWidget, self).__init__(*args, **kwargs)

        form_layout = qt.QtWidgets.QFormLayout()
        self.target_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow("Target Joint", self.target_line_edit)
        self.bend_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow("Bend Joint Name", self.bend_line_edit)

        self.connect_to_t = qt.QtWidgets.QCheckBox()
        form_layout.addRow("Connect To Bend Joint Pos", self.connect_to_t)

        self.connect_to_s = qt.QtWidgets.QCheckBox()
        form_layout.addRow("Connect To Bend Joint Scale", self.connect_to_s)

        gui_widget.build_module_base_layout(self, form_layout, self.on_set_clicked, self.on_build_clicked)

    def on_set_clicked(self):
        sl = cmds.ls(selection=True)
        if len(sl) == 1:
            target_name = sl[0]
            self.target_line_edit.setText(target_name)
            self.bend_line_edit.setText(target_name + "_bend")
            return
        target_name, bend_target_name = sl
        self.target_line_edit.setText(target_name)
        self.bend_line_edit.setText(bend_target_name)
                
    def on_build_clicked(self):
        text_target = self.target_line_edit.text()
        target = cm.nt.Joint(text_target)
        bend_joint.build(
            target,
            self.bend_line_edit.text(),
            self.connect_to_t.isChecked(),
            self.connect_to_s.isChecked())


# -----------------------------------------------------------------------------
# Twist joint builder
# -----------------------------------------------------------------------------
class _TwistJointBuilderWidget(qt.QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(_TwistJointBuilderWidget, self).__init__(*args, **kwargs)

        form_layout = qt.QtWidgets.QFormLayout()
        
        self.src_target_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow("Source Joint", self.src_target_line_edit)

        self.end_src_target_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow("Source End Joint", self.end_src_target_line_edit)

        self.twist_joints_parent_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow("Twist Joints Parent", self.twist_joints_parent_line_edit)

        self.num_twist_jnt_spinbox = qt.QtWidgets.QSpinBox()
        self.num_twist_jnt_spinbox.setMinimum(1)
        self.num_twist_jnt_spinbox.setMaximum(100)
        self.num_twist_jnt_spinbox.setValue(1)
        form_layout.addRow("Num Twist Joints", self.num_twist_jnt_spinbox)

        self.reverse_order_box = qt.QtWidgets.QCheckBox()
        form_layout.addRow("Reverse Order",self.reverse_order_box)    

        gui_widget.build_module_base_layout(
            self,
            form_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            set_button_name="Set Joint And Parent")


    def on_set_clicked(self):
        sl = cmds.ls(selection=True)
        self.src_target_line_edit.setText(sl[0])
        self.end_src_target_line_edit.setText(sl[1])
        if len(sl) == 2:
            self.twist_joints_parent_line_edit.setText(sl[1])
            return
        self.twist_joints_parent_line_edit.setText(sl[2])

    def on_build_clicked(self):
        src_target = cm.nt.Joint(self.src_target_line_edit.text())
        end_src_target = cm.nt.Joint(self.end_src_target_line_edit.text())
        parent = cm.O(self.twist_joints_parent_line_edit.text())
                
        num_twist_jnt = self.num_twist_jnt_spinbox.value()
        reverse_order = self.reverse_order_box.isChecked()
        if reverse_order:
            twist_joints_ = twist_joints.create_for_reverse_order(
                src_target,
                end_src_target,
                num_twist_jnt,
                parent
            )
        else:
            twist_joints_ = twist_joints.create(
                src_target,
                end_src_target,
                num_twist_jnt,
                parent
            )
        twist_joints.build(src_target, twist_joints_, start=src_target, end=end_src_target, reverse_order=reverse_order)
