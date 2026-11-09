import maya.cmds as cmds

from ..dependencies import cymel as cm

from ..rigutils import naming
from ..gui import qt, maya_window
from ..gui import widget as gui_widget
from ..postprocess import bend_joint, twist_joints, helper_node
from ..postprocess.auxnode import aux_joint_one_axis_rot_driver, aux_joint_three_axis_rot_driver, aux_joint_pos_driver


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

        helper_node_builder_widget = _HelperNodeBuilderWidget()
        main_tabs.addTab(helper_node_builder_widget, "Helper Node Builder")

        sdk_builder_widget = _SdkBuilderWidget()
        main_tabs.addTab(sdk_builder_widget, "SDK Builder")

        bend_joint_builder_widget = _BendJointBuilderWidget()
        main_tabs.addTab(bend_joint_builder_widget, "Bend Joint Builder")

        twist_joint_builder_widget = _TwistJointBuilderWidget()
        main_tabs.addTab(twist_joint_builder_widget, "Twist Joint Builder")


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
            self.twist_box.isChecked()
        )
        if self.build_both_sides.isChecked():
            opp_driver_node_name = naming.swap_side(driver_node_name)
            opp_parent_name = naming.swap_side(parent_name)
            helper_node.build_half_bend_joint_if_not_exists(
                cm.O(opp_driver_node_name),
                cm.O(opp_parent_name),
                self.twist_box.isChecked()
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
        super(_SdkBuilderWidget, self).__init__(parent, *args, **kwargs)

        # --------------------------------------------------
        # 切り替えるWidget
        # --------------------------------------------------

        self.widget_pos = _PositionWidget()
        self.widget_one_axis = _OneAxisWidget()
        self.widget_three_axis = _ThreeAxisWidget()

        self.stacked_widget = qt.QtWidgets.QStackedWidget()
        self.stacked_widget.addWidget(self.widget_one_axis)
        self.stacked_widget.addWidget(self.widget_three_axis)
        self.stacked_widget.addWidget(self.widget_pos)
        # --------------------------------------------------
        # 切り替えボタン
        # --------------------------------------------------

        self.one_axis_button = qt.QtWidgets.QPushButton("One Axis")
        self.three_axis_button = qt.QtWidgets.QPushButton("Three Axis")
        self.pos_button = qt.QtWidgets.QPushButton("Position")

        self.one_axis_button.setCheckable(True)
        self.three_axis_button.setCheckable(True)
        self.pos_button.setCheckable(True)

        self.button_group = qt.QtWidgets.QButtonGroup(self)
        self.button_group.setExclusive(True)
        self.button_group.addButton(self.one_axis_button)
        self.button_group.addButton(self.three_axis_button)
        self.button_group.addButton(self.pos_button)

        self.one_axis_button.clicked.connect(
            lambda: self.stacked_widget.setCurrentWidget(
                self.widget_one_axis
            )
        )

        self.three_axis_button.clicked.connect(
            lambda: self.stacked_widget.setCurrentWidget(
                self.widget_three_axis
            )
        )
        self.pos_button.clicked.connect(
            lambda: self.stacked_widget.setCurrentWidget(
                self.widget_pos
            )
        )

        # --------------------------------------------------
        # ボタン
        # --------------------------------------------------

        button_layout = qt.QtWidgets.QVBoxLayout()
        button_layout.addWidget(self.one_axis_button)
        button_layout.addWidget(self.three_axis_button)
        button_layout.addWidget(self.pos_button)
        button_layout.addStretch()

        # --------------------------------------------------
        # Main Layout
        # --------------------------------------------------

        main_layout = qt.QtWidgets.QHBoxLayout(self)

        main_layout.addLayout(button_layout)
        main_layout.addWidget(self.stacked_widget, 1)

        # 初期状態
        self.one_axis_button.setChecked(True)
        self.stacked_widget.setCurrentWidget(self.widget_one_axis)


class _PositionWidget(qt.QtWidgets.QWidget):
    def __init__(self, parent=None, *args, **kwargs):
        super(_PositionWidget, self).__init__(parent, *args, **kwargs)
        main_layout = qt.QtWidgets.QFormLayout()

        self.driver_node_line_edit = qt.QtWidgets.QLineEdit()
        main_layout.addRow("Driver Node", self.driver_node_line_edit)

        #----------------------------------------------------------------------
        # Aux Joint
        #----------------------------------------------------------------------
        self.aux_joint_name_line_edit = qt.QtWidgets.QLineEdit()
        main_layout.addRow("Aux Joint Name", self.aux_joint_name_line_edit)

        #----------------------------------------------------------------------
        # Parent
        #----------------------------------------------------------------------
        self.parent_line_edit = qt.QtWidgets.QLineEdit()
        main_layout.addRow("Parent", self.parent_line_edit)
        self.parent_line_edit.setEnabled(True)

        #----------------------------------------------------------------------
        # Driver Rotation Axis
        #----------------------------------------------------------------------
        self.btn_grp_pos_axis = qt.QtWidgets.QButtonGroup()
        self.btn_x_axis = qt.QtWidgets.QRadioButton("X")
        self.btn_y_axis = qt.QtWidgets.QRadioButton("Y")
        self.btn_z_axis = qt.QtWidgets.QRadioButton("Z")
        self.btn_grp_pos_axis.addButton(self.btn_x_axis, 0)
        self.btn_grp_pos_axis.addButton(self.btn_y_axis, 1)
        self.btn_grp_pos_axis.addButton(self.btn_z_axis, 2)

        layout_radio = qt.QtWidgets.QHBoxLayout()
        layout_radio.addWidget(self.btn_x_axis)
        self.btn_x_axis.setChecked(True)
        layout_radio.addWidget(self.btn_y_axis)
        layout_radio.addWidget(self.btn_z_axis)
        
        main_layout.addRow("Driver Pos Axis", layout_radio)

        #----------------------------------------------------------------------
        # Driven Attribute
        #----------------------------------------------------------------------
        self.btn_t = qt.QtWidgets.QCheckBox("Translate")
        self.btn_r = qt.QtWidgets.QCheckBox("Rotate")
        self.btn_s = qt.QtWidgets.QCheckBox("Scale")

        self.btn_t.setChecked(True)

        layout_radio = qt.QtWidgets.QHBoxLayout()
        layout_radio.addWidget(self.btn_t)
        layout_radio.addWidget(self.btn_r)
        layout_radio.addWidget(self.btn_s)

        main_layout.addRow("Driven Attribute", layout_radio)

        gui_widget.build_module_base_layout(
            self,
            main_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked,
            "Set Driver And Parent"
        )


    def on_set_clicked(self):
        sl = cm.selection()
        if len(sl) == 1:    
            self.driver_node_line_edit.setText(sl[0].name())
            self.parent_line_edit.setText(sl[0].name())
            return
        self.driver_node_line_edit.setText(sl[0].name())
        self.parent_line_edit.setText(sl[1].name())


    def on_build_clicked(self):

        driver_node = cm.O(self.driver_node_line_edit.text())
        driver_rx = self.btn_x_axis.isChecked()
        driver_ry = self.btn_y_axis.isChecked()
        driver_rz = self.btn_z_axis.isChecked()
        aux_name = self.aux_joint_name_line_edit.text()
        parent = cm.O(self.parent_line_edit.text())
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
            driven_s,
            driven_r,
            driven_t
        )


    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits(
            (
                self.driver_node_line_edit,
                self.parent_line_edit,
                self.aux_joint_name_line_edit
            )
        )


class _ThreeAxisWidget(qt.QtWidgets.QWidget):
    def __init__(self, parent=None, *args, **kwargs):
        super(_ThreeAxisWidget, self).__init__(parent, *args, **kwargs)
        form_layout = qt.QtWidgets.QFormLayout()

        self.driver_node_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow("Driver Node", self.driver_node_line_edit)

        #################################################################################################################
        # Aux Joint
        #################################################################################################################
        self.aux_joint_name_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow("Aux Joint Name", self.aux_joint_name_line_edit)
        #----------------------------------------------------------------------
        # Parent
        #----------------------------------------------------------------------
        self.parent_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow("Parent", self.parent_line_edit)
        self.parent_line_edit.setEnabled(True)
    
        #################################################################################################################
        # Driver Rotation Axis
        #################################################################################################################
        self.button_group_rot_axis = qt.QtWidgets.QButtonGroup(self)

        self.btn_y_axis = qt.QtWidgets.QRadioButton("Y")
        self.button_group_rot_axis.addButton(self.btn_y_axis, 0)
        self.btn_z_axis = qt.QtWidgets.QRadioButton("Z")
        self.button_group_rot_axis.addButton(self.btn_z_axis, 1)

        layout_radio = qt.QtWidgets.QHBoxLayout()
        layout_radio.addWidget(self.btn_y_axis)
        self.btn_y_axis.setChecked(True)
        layout_radio.addWidget(self.btn_z_axis)

        form_layout.addRow("Driver Rotation Axis", layout_radio)

        #----------------------------------------------------------------------
        # Driven Attribute
        #----------------------------------------------------------------------
        self.btn_t = qt.QtWidgets.QCheckBox("Translate")
        self.btn_r = qt.QtWidgets.QCheckBox("Rotate")
        self.btn_s = qt.QtWidgets.QCheckBox("Scale")

        self.btn_t.setChecked(True)

        layout_radio = qt.QtWidgets.QHBoxLayout()
        layout_radio.addWidget(self.btn_t)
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
        driver, parent = cm.selection()
        self.driver_node_line_edit.setText(driver.name())
        self.parent_line_edit.setText(parent.name())


    def on_build_clicked(self):
        # TODO: raise error if helper node already exists and create helper node box is checked.
        driver_node = cm.O(self.driver_node_line_edit.text())
        driver_ry = self.btn_y_axis.isChecked()
        driver_rz = self.btn_z_axis.isChecked()
        aux_name = self.aux_joint_name_line_edit.text()
        parent = cm.O(self.parent_line_edit.text())  
        driven_s = self.btn_s.isChecked()
        driven_r = self.btn_r.isChecked()
        driven_t = self.btn_t.isChecked()            

        aux_joint_three_axis_rot_driver.build(
            driver_node=driver_node,
            driver_ry=driver_ry,
            driver_rz=driver_rz,
            aux_name=aux_name,
            parent=parent,
            driven_s=driven_s,
            driven_r=driven_r,
            driven_t=driven_t
        )


    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits(
            (
                self.driver_node_line_edit,
                self.parent_line_edit,
                self.aux_joint_name_line_edit
            )
        )


class _OneAxisWidget(qt.QtWidgets.QWidget):
    def __init__(self, parent=None, *args, **kwargs):
        super(_OneAxisWidget, self).__init__(parent, *args, **kwargs)
        main_layout = qt.QtWidgets.QFormLayout()

        self.driver_node_line_edit = qt.QtWidgets.QLineEdit()
        main_layout.addRow("Driver Node", self.driver_node_line_edit)

        #----------------------------------------------------------------------
        # Aux Joint
        #----------------------------------------------------------------------
        self.aux_joint_name_line_edit = qt.QtWidgets.QLineEdit()
        main_layout.addRow("Aux Joint Name", self.aux_joint_name_line_edit)

        #----------------------------------------------------------------------
        # Parent
        #----------------------------------------------------------------------
        self.parent_line_edit = qt.QtWidgets.QLineEdit()
        main_layout.addRow("Parent", self.parent_line_edit)
        self.parent_line_edit.setEnabled(True)

        #----------------------------------------------------------------------
        # Driver Rotation Axis
        #----------------------------------------------------------------------
        self.button_group_rot_axis = qt.QtWidgets.QButtonGroup(self)
        self.btn_y_axis = qt.QtWidgets.QRadioButton("Y")
        self.button_group_rot_axis.addButton(self.btn_y_axis, 0)
        self.btn_z_axis = qt.QtWidgets.QRadioButton("Z")
        self.button_group_rot_axis.addButton(self.btn_z_axis, 1)
        layout_radio = qt.QtWidgets.QHBoxLayout()
        layout_radio.addWidget(self.btn_y_axis)
        self.btn_y_axis.setChecked(True)
        layout_radio.addWidget(self.btn_z_axis)
        main_layout.addRow("Driver Rotation Axis", layout_radio)
        #----------------------------------------------------------------------
        # Driven Attribute
        #----------------------------------------------------------------------
        self.btn_t = qt.QtWidgets.QCheckBox("Translate")
        self.btn_r = qt.QtWidgets.QCheckBox("Rotate")
        self.btn_s = qt.QtWidgets.QCheckBox("Scale")

        self.btn_t.setChecked(True)

        layout_radio = qt.QtWidgets.QHBoxLayout()
        layout_radio.addWidget(self.btn_t)
        layout_radio.addWidget(self.btn_r)
        layout_radio.addWidget(self.btn_s)

        main_layout.addRow("Driven Attribute", layout_radio)

        gui_widget.build_module_base_layout(
            self,
            main_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked,
            "Set Driver And Parent"
        )


    def on_set_clicked(self):
        driver, parent = cm.selection()
        self.driver_node_line_edit.setText(driver.name())
        self.parent_line_edit.setText(parent.name())


    def on_build_clicked(self):
        driver_node = cm.O(self.driver_node_line_edit.text())
        driver_ry = self.btn_y_axis.isChecked()
        driver_rz = self.btn_z_axis.isChecked()
        aux_name = self.aux_joint_name_line_edit.text()
        parent = cm.O(self.parent_line_edit.text())
        driven_s = self.btn_s.isChecked()
        driven_r = self.btn_r.isChecked()
        driven_t = self.btn_t.isChecked()

        aux_joint_one_axis_rot_driver.build(
            driver_node,
            driver_ry,
            driver_rz,
            aux_name,
            parent,
            driven_s,
            driven_r,
            driven_t
        )


    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits(
            (
                self.driver_node_line_edit,
                self.parent_line_edit,
                self.aux_joint_name_line_edit
            )
        )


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
