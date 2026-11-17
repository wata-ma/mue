import maya.cmds as cmds

from ..dependencies import cymel as cm

from ..constants import XYZ
from ..rigutils import naming
from ..gui import qt, maya_window
from ..gui import widget as gui_widget
from ..postprocess import bend_joint, twist_joints, helper_node
from ..postprocess.auxnode import sdk_node, aux_joint_one_axis_rot_driver, aux_joint_three_axis_rot_driver, aux_joint_pos_driver


def show():
    main_window = _MainWindow(parent=maya_window.get())
    main_window.show()


class _MainWindow(qt.QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(_MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Postprocess Builder")
        self.resize(450, 400)

        main_tabs = qt.QtWidgets.QTabWidget()
        self.setCentralWidget(main_tabs)

        helper_node_builder_widget = _HelperNodeBuilderWidget()
        main_tabs.addTab(helper_node_builder_widget, "Helper Node")

        sdk_builder_widget = _SdkBuilderWidget()
        main_tabs.addTab(sdk_builder_widget, "Set Driven Key")

        bend_joint_builder_widget = _BendJointBuilderWidget()
        main_tabs.addTab(bend_joint_builder_widget, "Bend Joint")

        twist_joint_builder_widget = _TwistJointBuilderWidget()
        main_tabs.addTab(twist_joint_builder_widget, "Twist Joint")


class _HelperNodeBuilderWidget(qt.QtWidgets.QWidget):
    def __init__(self, parent=None, *args, **kwargs):
        super().__init__(parent, *args, **kwargs)

        form_layout = qt.QtWidgets.QFormLayout()

        # Driver Node
        self.driver_node_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow(
            "Driver Node",
            self.driver_node_line_edit
        )

        # Parent
        self.parent_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow(
            "Parent",
            self.parent_line_edit
        )

        # Driver Type
        self.driver_type_combo = qt.QtWidgets.QComboBox()
        self.driver_type_combo.addItems([
            "One Axis Rotation",
            "Three Axis Rotation"
        ])
        form_layout.addRow(
            "Driver Type",
            self.driver_type_combo
        )

        # Rotation Axis
        self.axis_group = qt.QtWidgets.QButtonGroup(self)

        self.btn_y_axis = qt.QtWidgets.QRadioButton("Y")
        self.btn_z_axis = qt.QtWidgets.QRadioButton("Z")

        self.axis_group.addButton(self.btn_y_axis)
        self.axis_group.addButton(self.btn_z_axis)

        self.btn_y_axis.setChecked(True)

        axis_layout = qt.QtWidgets.QHBoxLayout()
        axis_layout.addWidget(self.btn_y_axis)
        axis_layout.addWidget(self.btn_z_axis)

        form_layout.addRow("Rotation Axis", axis_layout)

        self.twist_axis_btns = gui_widget.EnumRadioButtons(XYZ, XYZ.X)
        form_layout.addRow("Twist Axis", self.twist_axis_btns)

        # Twist
        self.twist_box = qt.QtWidgets.QCheckBox()
        self.twist_box.setChecked(True)

        form_layout.addRow("Twist", self.twist_box)

        # Driver Typeに応じてUIを切り替える
        self.driver_type_combo.currentIndexChanged.connect(
            self.update_widgets
        )
        self.update_widgets()

        self.build_both_sides = qt.QtWidgets.QCheckBox()
        self.build_both_sides.setChecked(True)
        form_layout.addRow("Build Both Sides", self.build_both_sides)

        gui_widget.build_module_base_layout(
            self,
            form_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked,
            "Set Driver And Parent"
        )

    def update_widgets(self, *_):
        one_axis = self.driver_type_combo.currentIndex() == 0

        self.btn_y_axis.setEnabled(one_axis)
        self.btn_z_axis.setEnabled(one_axis)
        self.twist_axis_btns.setEnabled(not one_axis)
        self.parent_line_edit.setEnabled(not one_axis)
        self.twist_box.setEnabled(not one_axis)

    def on_set_clicked(self):
        selection = cm.selection()

        if not selection:
            raise ValueError("Select a driver node.")

        driver = selection[0]
        self.driver_node_line_edit.setText(driver.name())

        if len(selection) >= 2:
            parent = selection[1].name()
        else:
            parents = cmds.listRelatives(
                driver.name(),
                parent=True
            ) or []
            parent = parents[0] if parents else ""

        self.parent_line_edit.setText(parent)

    def on_build_clicked(self):
        driver_node_name = self.driver_node_line_edit.text()
        driver_node = cm.O(driver_node_name)

        one_axis = self.driver_type_combo.currentIndex() == 0

        if one_axis:
            ry = self.btn_y_axis.isChecked()
            rz = self.btn_z_axis.isChecked()

            suffix = "_half_ry" if ry else "_half_rz"
            helper_name = driver_node.name() + suffix

            if cmds.objExists(helper_name):
                raise ValueError(
                    f'Helper node "{helper_name}" already exists.'
                )

            helper_node.build_half_rot_joint(
                driver_node,
                ry=ry,
                rz=rz
            )

            if self.build_both_sides.isChecked():
                opp_driver_node_name = naming.swap_side(driver_node_name)
                helper_node.build_half_rot_joint(
                    cm.O(opp_driver_node_name),
                    ry=ry,
                    rz=rz
                )
            return
        parent_name = self.parent_line_edit.text()
        parent = cm.O(parent_name)
        helper_node.build_half_bend_joint_if_not_exists(
            driver_node,
            parent,
            self.twist_box.isChecked(),
            self.twist_axis_btns.value()
        )
        if self.build_both_sides.isChecked():
            opp_driver_node_name = naming.swap_side(driver_node_name)
            opp_parent_name = naming.swap_side(parent_name)
            helper_node.build_half_bend_joint_if_not_exists(
                cm.O(opp_driver_node_name),
                cm.O(opp_parent_name),
                self.twist_box.isChecked(),
                self.twist_axis_btns.value()
            )
        return

    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits((
            self.driver_node_line_edit,
            self.parent_line_edit
        ))


# -----------------------------------------------------------------------------
# Set driven key builder
# -----------------------------------------------------------------------------
class _SdkBuilderWidget(qt.QtWidgets.QWidget):

    def __init__(self, parent=None, *args, **kwargs):
        super(_SdkBuilderWidget, self).__init__(
            parent, *args, **kwargs
        )

        form_layout = qt.QtWidgets.QFormLayout()

        # --------------------------------------------------
        # Driver Type
        # --------------------------------------------------

        self.driver_type_combo = qt.QtWidgets.QComboBox()
        self.driver_type_combo.addItems([
            "Rotation (One Axis)",
            "Rotation (Three Axes)",
            "Position",
        ])
        form_layout.addRow(
            "Driver Type",
            self.driver_type_combo
        )

        # --------------------------------------------------
        # Driver Node
        # --------------------------------------------------

        self.driver_node_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow(
            "Driver Node",
            self.driver_node_line_edit
        )

        # --------------------------------------------------
        # Aux Joint
        # --------------------------------------------------

        self.aux_joint_name_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow(
            "Aux Joint Name",
            self.aux_joint_name_line_edit
        )

        # --------------------------------------------------
        # Parent
        # --------------------------------------------------

        self.parent_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow(
            "Parent",
            self.parent_line_edit
        )

        # --------------------------------------------------
        # Driver Axis
        # --------------------------------------------------

        self.axis_group = qt.QtWidgets.QButtonGroup(self)

        self.btn_x_axis = qt.QtWidgets.QRadioButton("X")
        self.btn_y_axis = qt.QtWidgets.QRadioButton("Y")
        self.btn_z_axis = qt.QtWidgets.QRadioButton("Z")

        self.axis_group.addButton(self.btn_x_axis)
        self.axis_group.addButton(self.btn_y_axis)
        self.axis_group.addButton(self.btn_z_axis)

        self.btn_y_axis.setChecked(True)

        axis_layout = qt.QtWidgets.QHBoxLayout()
        axis_layout.addWidget(self.btn_x_axis)
        axis_layout.addWidget(self.btn_y_axis)
        axis_layout.addWidget(self.btn_z_axis)

        self.axis_label = qt.QtWidgets.QLabel(
            "Driver Rotation Axis"
        )
        form_layout.addRow(self.axis_label, axis_layout)

        # --------------------------------------------------
        # Driven Attribute
        # --------------------------------------------------

        self.btn_t = qt.QtWidgets.QCheckBox("Translate")
        self.btn_r = qt.QtWidgets.QCheckBox("Rotate")
        self.btn_s = qt.QtWidgets.QCheckBox("Scale")

        self.btn_t.setChecked(True)

        driven_layout = qt.QtWidgets.QHBoxLayout()
        driven_layout.addWidget(self.btn_t)
        driven_layout.addWidget(self.btn_r)
        driven_layout.addWidget(self.btn_s)

        form_layout.addRow(
            "Driven Attribute",
            driven_layout
        )

        # --------------------------------------------------
        # Build Both Sides
        # --------------------------------------------------

        self.build_both_sides = qt.QtWidgets.QCheckBox()
        self.build_both_sides.setChecked(True)

        form_layout.addRow(
            "Build Both Sides",
            self.build_both_sides
        )

        # --------------------------------------------------
        # Main Layout
        # --------------------------------------------------

        gui_widget.build_module_base_layout(
            self,
            form_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked,
            "Set Driver And Parent"
        )

        # --------------------------------------------------
        # Driver Type Switching
        # --------------------------------------------------

        self._rotation_axis = "y"
        self._position_axis = "x"
        self._current_mode = 0

        self.driver_type_combo.currentIndexChanged.connect(
            self.on_driver_type_changed
        )
        self.on_driver_type_changed(0)

    def _get_driver_axis(self):
        if self.btn_x_axis.isChecked():
            return "x"
        if self.btn_y_axis.isChecked():
            return "y"
        return "z"

    def on_driver_type_changed(self, index):
        axis = self._get_driver_axis()

        if self._current_mode == 2:
            self._position_axis = axis
        else:
            self._rotation_axis = axis

        is_position = index == 2

        self.axis_label.setText(
            "Driver Position Axis"
            if is_position
            else "Driver Rotation Axis"
        )

        self.btn_x_axis.setVisible(is_position)

        axis = (
            self._position_axis
            if is_position
            else self._rotation_axis
        )

        buttons = {
            "x": self.btn_x_axis,
            "y": self.btn_y_axis,
            "z": self.btn_z_axis,
        }
        buttons[axis].setChecked(True)

        self._current_mode = index

    # --------------------------------------------------
    # Set
    # --------------------------------------------------

    def on_set_clicked(self):
        selection = cm.selection()

        if not 1 <= len(selection) <= 2:
            raise ValueError(
                "Select one or two nodes."
            )

        self.driver_node_line_edit.setText(
            selection[0].name()
        )
        self.parent_line_edit.setText(
            selection[-1].name()
        )

    # --------------------------------------------------
    # Swap Side
    # --------------------------------------------------

    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits((
            self.driver_node_line_edit,
            self.parent_line_edit,
            self.aux_joint_name_line_edit
        ))

    # --------------------------------------------------
    # Build Settings
    # --------------------------------------------------

    def _get_build_settings(self):
        return {
            "driver_type": self.driver_type_combo.currentIndex(),
            "driver_name": self.driver_node_line_edit.text().strip(),
            "aux_name": self.aux_joint_name_line_edit.text().strip(),
            "parent_name": self.parent_line_edit.text().strip(),
            "axis": self._get_driver_axis(),
            "driven_t": self.btn_t.isChecked(),
            "driven_r": self.btn_r.isChecked(),
            "driven_s": self.btn_s.isChecked(),
        }

    def _get_mirrored_settings(self, settings):
        mirrored = settings.copy()

        for key in ("driver_name", "aux_name", "parent_name"):
            mirrored[key] = naming.swap_side(settings[key])

        if mirrored["driver_name"] == settings["driver_name"]:
            raise ValueError(
                "Cannot determine the opposite driver node."
            )

        if mirrored["aux_name"] == settings["aux_name"]:
            raise ValueError(
                "Cannot determine the opposite aux joint name."
            )

        return mirrored

    def _validate_build_settings(self, settings):
        driver_name = settings["driver_name"]
        parent_name = settings["parent_name"]
        aux_name = settings["aux_name"]

        if not aux_name:
            raise ValueError("Enter an aux joint name.")

        for name, label in (
            (driver_name, "Driver Node"),
            (parent_name, "Parent"),
        ):
            if not name or not cmds.objExists(name):
                raise ValueError(
                    f'{label} "{name}" does not exist.'
                )

        if not any((
            settings["driven_t"],
            settings["driven_r"],
            settings["driven_s"],
        )):
            raise ValueError(
                "Select at least one driven attribute."
            )

        sdk_node.validate_driver_node(cm.O(driver_name))

    # --------------------------------------------------
    # Build
    # --------------------------------------------------

    def _build(self, settings):
        axis = settings["axis"]
        driver_type = settings["driver_type"]

        kwargs = {
            "driver_node": cm.O(settings["driver_name"]),
            "driver_ry": axis == "y",
            "driver_rz": axis == "z",
            "aux_name": settings["aux_name"],
            "parent": cm.O(settings["parent_name"]),
            "driven_s": settings["driven_s"],
            "driven_r": settings["driven_r"],
            "driven_t": settings["driven_t"],
        }

        if driver_type == 0:
            return aux_joint_one_axis_rot_driver.build(
                **kwargs
            )

        if driver_type == 1:
            return aux_joint_three_axis_rot_driver.build(
                **kwargs
            )

        if driver_type == 2:
            kwargs["driver_rx"] = axis == "x"

            return aux_joint_pos_driver.build(
                **kwargs
            )

        raise ValueError(
            f"Unsupported driver type: {driver_type}"
        )

    def on_build_clicked(self):
        settings = self._get_build_settings()
        build_settings = [settings]

        if self.build_both_sides.isChecked():
            mirrored = self._get_mirrored_settings(settings)

            # 右側のAux Jointは左側を基準にミラーする。
            if naming.is_right(settings["aux_name"]):
                build_settings = [mirrored, settings]
            else:
                build_settings = [settings, mirrored]

        # ビルド前に両側を検証する。
        for item in build_settings:
            self._validate_build_settings(item)

        for item in build_settings:
            self._build(item)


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
        self.connect_to_t.setChecked(True)
        self.connect_to_s = qt.QtWidgets.QCheckBox()
        form_layout.addRow("Connect To Bend Joint Scale", self.connect_to_s)
        self.connect_to_s.setChecked(True)
        self.twist_axis_btns = gui_widget.EnumRadioButtons(XYZ, XYZ.X)
        form_layout.addRow("Twist Axis", self.twist_axis_btns)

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
            self.connect_to_s.isChecked(),
            self.twist_axis_btns.value()
        )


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

        self.driver_twist_axis = gui_widget.EnumRadioButtons(
            XYZ,
            XYZ.X,
        )
        form_layout.addRow("Driver Twist Axis", self.driver_twist_axis)


        self.twist_jnt_twist_axis = gui_widget.EnumRadioButtons(
            XYZ,
            XYZ.X,
        )
        form_layout.addRow("Twist Jnt Twist Axis", self.twist_jnt_twist_axis)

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
        driver_twist_axis = self.driver_twist_axis.value()
        twist_jnt_twist_axis = self.twist_jnt_twist_axis.value()
        twist_joints.build(
            src_target,
            twist_joints_,
            start=src_target,
            end=end_src_target,
            driver_twist_axis=driver_twist_axis,
            twist_jnt_twist_axis=twist_jnt_twist_axis,
            reverse_order=reverse_order
        )
