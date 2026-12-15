import maya.cmds as cmds

from ..dependencies import cymel as cm

from ..constants import XYZ
from ..rigutils import naming
from ..gui import qt, maya_window
from ..gui import widget as gui_widget
from ..postprocess import bend_joint, twist_joints, helper_node
from ..postprocess.auxnode.builder import AuxJointBuilderWidget


def show():
    main_window = _MainWindow(parent=maya_window.get())
    main_window.show()


class _MainWindow(qt.QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super().__init__(parent, *args, **kwargs)

        self.setWindowTitle("MUE Postprocess Builder")
        self.resize(720, 520)

        main_tabs = qt.QtWidgets.QTabWidget()
        self.setCentralWidget(main_tabs)

        aux_joint_builder_widget = AuxJointBuilderWidget()
        main_tabs.addTab(
            aux_joint_builder_widget,
            "Auxiliary Joint"
        )

        helper_node_builder_widget = _HelperNodeBuilderWidget()
        main_tabs.addTab(
            helper_node_builder_widget,
            "Helper Node"
        )

        bend_joint_builder_widget = _BendJointBuilderWidget()
        main_tabs.addTab(
            bend_joint_builder_widget,
            "Bend Joint"
        )

        twist_joint_builder_widget = _TwistJointBuilderWidget()
        main_tabs.addTab(
            twist_joint_builder_widget,
            "Twist Joint"
        )


class _HelperNodeBuilderWidget(qt.QtWidgets.QWidget):

    def __init__(self, parent=None, *args, **kwargs):
        super().__init__(parent, *args, **kwargs)

        main_layout = qt.QtWidgets.QVBoxLayout(self)

        # ==============================================
        # Driver
        # ==============================================

        driver_group = qt.QtWidgets.QGroupBox("Driver")
        driver_layout = qt.QtWidgets.QFormLayout(driver_group)

        self.driver_node_line_edit = qt.QtWidgets.QLineEdit()

        driver_layout.addRow(
            "Driver Node",
            self.driver_node_line_edit
        )

        driver_button_layout = qt.QtWidgets.QHBoxLayout()

        set_driver_button = qt.QtWidgets.QPushButton(
            "Set Driver Node"
        )

        set_driver_button.clicked.connect(
            self.on_set_driver_clicked
        )

        swap_side_button = qt.QtWidgets.QPushButton(
            "L ↔ R"
        )

        swap_side_button.clicked.connect(
            self.on_swap_side_clicked
        )

        driver_button_layout.addStretch()
        driver_button_layout.addWidget(set_driver_button)
        driver_button_layout.addWidget(swap_side_button)

        driver_layout.addRow(driver_button_layout)

        # Driver Type

        self.driver_type_combo = qt.QtWidgets.QComboBox()

        self.driver_type_combo.addItems([
            "One Axis Rotation",
            "Three Axis Rotation"
        ])

        driver_layout.addRow(
            "Driver Type",
            self.driver_type_combo
        )

        # Rotation Axis

        self.rotation_axis_widget = qt.QtWidgets.QWidget()

        axis_layout = qt.QtWidgets.QHBoxLayout(
            self.rotation_axis_widget
        )

        axis_layout.setContentsMargins(0, 0, 0, 0)

        self.axis_group = qt.QtWidgets.QButtonGroup(self)

        self.btn_y_axis = qt.QtWidgets.QRadioButton("Y")
        self.btn_z_axis = qt.QtWidgets.QRadioButton("Z")

        self.axis_group.addButton(self.btn_y_axis)
        self.axis_group.addButton(self.btn_z_axis)

        self.btn_y_axis.setChecked(True)

        axis_layout.addWidget(self.btn_y_axis)
        axis_layout.addWidget(self.btn_z_axis)
        axis_layout.addStretch()

        self.rotation_axis_label = qt.QtWidgets.QLabel(
            "Rotation Axis"
        )

        driver_layout.addRow(
            self.rotation_axis_label,
            self.rotation_axis_widget
        )

        main_layout.addWidget(driver_group)

        # ==============================================
        # Creation / Build
        # ==============================================

        body_layout = qt.QtWidgets.QHBoxLayout()

        main_layout.addLayout(body_layout, 1)

        # ==============================================
        # Creation
        # ==============================================

        creation_group = qt.QtWidgets.QGroupBox("Creation")

        creation_layout = qt.QtWidgets.QVBoxLayout(
            creation_group
        )

        creation_layout.addWidget(
            qt.QtWidgets.QLabel("Helper Joint Name")
        )

        self.helper_joint_name_line_edit = (
            qt.QtWidgets.QLineEdit()
        )

        creation_layout.addWidget(
            self.helper_joint_name_line_edit
        )

        # Parent

        self.parent_widget = qt.QtWidgets.QWidget()

        parent_layout = qt.QtWidgets.QVBoxLayout(
            self.parent_widget
        )

        parent_layout.setContentsMargins(0, 0, 0, 0)

        parent_layout.addWidget(
            qt.QtWidgets.QLabel("Parent")
        )

        self.parent_line_edit = qt.QtWidgets.QLineEdit()

        parent_layout.addWidget(
            self.parent_line_edit
        )

        set_parent_button = qt.QtWidgets.QPushButton(
            "Set Parent"
        )

        set_parent_button.clicked.connect(
            self.on_set_parent_clicked
        )

        parent_layout.addWidget(set_parent_button)

        creation_layout.addWidget(self.parent_widget)

        # One Axis Rotationの場合のParent表示

        self.default_parent_label = qt.QtWidgets.QLabel(
            "Parent: Driver's Parent"
        )

        creation_layout.addWidget(
            self.default_parent_label
        )

        creation_layout.addStretch()

        create_button = qt.QtWidgets.QPushButton("Create")

        create_button.clicked.connect(
            gui_widget.UndoCallback(
                self.on_create_clicked
            )
        )

        creation_layout.addWidget(create_button)

        body_layout.addWidget(creation_group, 1)

        # ==============================================
        # Build
        # ==============================================

        build_group = qt.QtWidgets.QGroupBox("Build")

        build_layout = qt.QtWidgets.QVBoxLayout(
            build_group
        )

        build_layout.addWidget(
            qt.QtWidgets.QLabel("Helper Joint")
        )

        self.helper_joint_line_edit = (
            qt.QtWidgets.QLineEdit()
        )

        build_layout.addWidget(
            self.helper_joint_line_edit
        )

        set_helper_joint_button = qt.QtWidgets.QPushButton(
            "Set Helper Joint"
        )

        set_helper_joint_button.clicked.connect(
            self.on_set_helper_joint_clicked
        )

        build_layout.addWidget(
            set_helper_joint_button
        )

        # Three Axis Rotation用の設定

        self.twist_widget = qt.QtWidgets.QWidget()

        twist_layout = qt.QtWidgets.QVBoxLayout(
            self.twist_widget
        )

        twist_layout.setContentsMargins(0, 0, 0, 0)

        twist_layout.addWidget(
            qt.QtWidgets.QLabel("Twist Axis")
        )

        self.twist_axis_btns = gui_widget.EnumRadioButtons(
            XYZ,
            XYZ.X
        )

        twist_layout.addWidget(
            self.twist_axis_btns
        )

        self.twist_box = qt.QtWidgets.QCheckBox("Twist")
        self.twist_box.setChecked(True)

        twist_layout.addWidget(self.twist_box)

        build_layout.addWidget(self.twist_widget)

        build_layout.addStretch()

        build_button = qt.QtWidgets.QPushButton("Build")

        build_button.clicked.connect(
            gui_widget.UndoCallback(
                self.on_build_clicked
            )
        )

        build_layout.addWidget(build_button)

        body_layout.addWidget(build_group, 1)

        # ==============================================
        # Signals
        # ==============================================

        self._suggested_helper_name = ""

        self.driver_type_combo.currentIndexChanged.connect(
            self.update_widgets
        )

        self.btn_y_axis.toggled.connect(
            self._update_helper_name
        )

        self.btn_z_axis.toggled.connect(
            self._update_helper_name
        )

        self.driver_node_line_edit.textEdited.connect(
            self._update_helper_name
        )

        self.update_widgets()

    # ==================================================
    # Utils
    # ==================================================

    def _is_one_axis(self):

        return self.driver_type_combo.currentIndex() == 0

    def _get_rotation_axis(self):

        return (
            XYZ.Y
            if self.btn_y_axis.isChecked()
            else XYZ.Z
        )

    def _get_default_helper_name(self):

        driver_name = (
            self.driver_node_line_edit.text().strip()
        )

        if not driver_name:
            return ""

        driver_name = driver_name.rsplit("|", 1)[-1]

        if self._is_one_axis():

            axis = self._get_rotation_axis()

            return (
                driver_name
                + f"_half_r{axis.name.lower()}"
            )

        return driver_name + "_half_bend"

    def _update_helper_name(self, *_):

        current_name = (
            self.helper_joint_name_line_edit.text()
        )

        suggested_name = self._get_default_helper_name()

        # ユーザーが独自の名前を設定している場合は
        # Driver TypeやRotation Axisを変更しても維持する。
        if (
            not current_name
            or current_name == self._suggested_helper_name
        ):
            self.helper_joint_name_line_edit.setText(
                suggested_name
            )

        self._suggested_helper_name = suggested_name

    @staticmethod
    def _get_node(name, label, joint_only=True):

        name = name.strip()

        matches = cmds.ls(
            name,
            long=True
        ) if name else []

        if len(matches) != 1:
            raise ValueError(
                f'Invalid or ambiguous {label}: "{name}"'
            )

        path = matches[0]
        short_name = path.rsplit("|", 1)[-1]

        if len(cmds.ls(short_name, long=True) or []) != 1:
            raise ValueError(
                f'Ambiguous node name: "{short_name}"'
            )

        if joint_only:

            if cmds.nodeType(path) != "joint":
                raise ValueError(
                    f'Not a Joint: "{name}"'
                )

        elif not cmds.objectType(
            path,
            isAType="transform"
        ):
            raise ValueError(
                f'Not a Transform: "{name}"'
            )

        return cm.O(short_name)

    def _get_selected_node(
        self,
        label,
        joint_only=True
    ):
        selection = cmds.ls(
            selection=True,
            long=True
        ) or []

        if len(selection) != 1:
            raise ValueError(
                f"Select one {label}."
            )

        return self._get_node(
            selection[0],
            label,
            joint_only=joint_only
        )

    # ==================================================
    # Update Widgets
    # ==================================================

    def update_widgets(self, *_):

        one_axis = self._is_one_axis()

        self.rotation_axis_label.setVisible(
            one_axis
        )

        self.rotation_axis_widget.setVisible(
            one_axis
        )

        self.parent_widget.setVisible(
            not one_axis
        )

        self.default_parent_label.setVisible(
            one_axis
        )

        self.twist_widget.setVisible(
            not one_axis
        )

        self._update_helper_name()

    # ==================================================
    # Set
    # ==================================================

    def on_set_driver_clicked(self):

        driver = self._get_selected_node(
            "Driver Node"
        )

        self.driver_node_line_edit.setText(
            driver.name()
        )

        # DriverのParentをデフォルトとして取得する。
        parents = cmds.listRelatives(
            driver.name(),
            parent=True,
            fullPath=True
        ) or []

        parent_name = (
            parents[0].rsplit("|", 1)[-1]
            if parents
            else ""
        )

        self.parent_line_edit.setText(
            parent_name
        )

        # 生成用の名前を設定する。
        self._suggested_helper_name = (
            self._get_default_helper_name()
        )

        self.helper_joint_name_line_edit.setText(
            self._suggested_helper_name
        )

    def on_set_parent_clicked(self):

        parent = self._get_selected_node(
            "Parent",
            joint_only=False
        )

        self.parent_line_edit.setText(
            parent.name()
        )

    def on_set_helper_joint_clicked(self):

        helper = self._get_selected_node(
            "Helper Joint"
        )

        self.helper_joint_line_edit.setText(
            helper.name()
        )

    # ==================================================
    # Creation
    # ==================================================

    def on_create_clicked(self):

        driver = self._get_node(
            self.driver_node_line_edit.text(),
            "Driver Node"
        )

        helper_name = (
            self.helper_joint_name_line_edit
            .text()
            .strip()
        )

        if not helper_name:
            raise ValueError(
                "Enter a Helper Joint Name."
            )

        parent = None

        if not self._is_one_axis():

            parent_name = (
                self.parent_line_edit.text().strip()
            )

            if parent_name:
                parent = self._get_node(
                    parent_name,
                    "Parent",
                    joint_only=False
                )

        helper = helper_node.create(
            driver,
            name=helper_name,
            parent=parent
        )

        # 生成したJointをBuild側へ登録する。
        self.helper_joint_line_edit.setText(
            helper.name()
        )

        cmds.select(
            helper.name(),
            replace=True
        )

    # ==================================================
    # Build
    # ==================================================

    def on_build_clicked(self):

        driver = self._get_node(
            self.driver_node_line_edit.text(),
            "Driver Node"
        )

        helper = self._get_node(
            self.helper_joint_line_edit.text(),
            "Helper Joint"
        )

        if self._is_one_axis():

            helper_node.build_half_rot_joint(
                driver,
                helper,
                rotation_axis=self._get_rotation_axis()
            )

        else:

            helper_node.build_half_bend_joint(
                driver,
                helper,
                twist=self.twist_box.isChecked(),
                twist_axis=self.twist_axis_btns.value()
            )

    # ==================================================
    # Swap Side
    # ==================================================

    def on_swap_side_clicked(self):

        gui_widget.swap_side_lineedits((
            self.driver_node_line_edit,
            self.helper_joint_name_line_edit,
            self.parent_line_edit,
            self.helper_joint_line_edit,
        ))

        self._suggested_helper_name = (
            self._get_default_helper_name()
        )


# -----------------------------------------------------------------------------
# Bend joint builder
# -----------------------------------------------------------------------------
class _BendJointBuilderWidget(qt.QtWidgets.QWidget):

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)

        main_layout = qt.QtWidgets.QVBoxLayout(self)

        # ==============================================
        # Source
        # ==============================================

        source_group = qt.QtWidgets.QGroupBox("Source")
        source_layout = qt.QtWidgets.QFormLayout(source_group)

        self.src_target_line_edit = qt.QtWidgets.QLineEdit()

        source_layout.addRow(
            "Source Joint",
            self.src_target_line_edit
        )

        source_button_layout = qt.QtWidgets.QHBoxLayout()

        set_source_button = qt.QtWidgets.QPushButton(
            "Set Source Joint"
        )

        set_source_button.clicked.connect(
            self.on_set_source_clicked
        )

        swap_side_button = qt.QtWidgets.QPushButton(
            "L ↔ R"
        )

        swap_side_button.clicked.connect(
            self.on_swap_side_clicked
        )

        source_button_layout.addStretch()
        source_button_layout.addWidget(set_source_button)
        source_button_layout.addWidget(swap_side_button)

        source_layout.addRow(source_button_layout)

        main_layout.addWidget(source_group)

        # ==============================================
        # Creation / Build
        # ==============================================

        body_layout = qt.QtWidgets.QHBoxLayout()

        main_layout.addLayout(body_layout, 1)

        # ==============================================
        # Creation
        # ==============================================

        creation_group = qt.QtWidgets.QGroupBox("Creation")

        creation_layout = qt.QtWidgets.QVBoxLayout(
            creation_group
        )

        creation_layout.addWidget(
            qt.QtWidgets.QLabel("Bend Joint Name")
        )

        self.bend_joint_name_line_edit = (
            qt.QtWidgets.QLineEdit()
        )

        creation_layout.addWidget(
            self.bend_joint_name_line_edit
        )

        creation_layout.addStretch()

        create_button = qt.QtWidgets.QPushButton("Create")

        create_button.clicked.connect(
            gui_widget.UndoCallback(
                self.on_create_clicked
            )
        )

        creation_layout.addWidget(create_button)

        body_layout.addWidget(creation_group, 1)

        # ==============================================
        # Build
        # ==============================================

        build_group = qt.QtWidgets.QGroupBox("Build")

        build_layout = qt.QtWidgets.QVBoxLayout(
            build_group
        )

        build_layout.addWidget(
            qt.QtWidgets.QLabel("Bend Joint")
        )

        self.bend_joint_line_edit = (
            qt.QtWidgets.QLineEdit()
        )

        build_layout.addWidget(
            self.bend_joint_line_edit
        )

        set_bend_joint_button = qt.QtWidgets.QPushButton(
            "Set Bend Joint"
        )

        set_bend_joint_button.clicked.connect(
            self.on_set_bend_joint_clicked
        )

        build_layout.addWidget(
            set_bend_joint_button
        )

        # Twist Axis

        build_layout.addWidget(
            qt.QtWidgets.QLabel("Twist Axis")
        )

        self.twist_axis_btns = gui_widget.EnumRadioButtons(
            XYZ,
            XYZ.X
        )

        build_layout.addWidget(
            self.twist_axis_btns
        )

        build_layout.addStretch()

        build_button = qt.QtWidgets.QPushButton("Build")

        build_button.clicked.connect(
            gui_widget.UndoCallback(
                self.on_build_clicked
            )
        )

        build_layout.addWidget(build_button)

        body_layout.addWidget(build_group, 1)

    # ==================================================
    # Utils
    # ==================================================

    @staticmethod
    def _get_node(name, label):

        name = name.strip()

        matches = cmds.ls(
            name,
            long=True
        ) if name else []

        if len(matches) != 1:
            raise ValueError(
                f'Invalid or ambiguous {label}: "{name}"'
            )

        path = matches[0]
        short_name = path.rsplit("|", 1)[-1]

        if len(cmds.ls(short_name, long=True) or []) != 1:
            raise ValueError(
                f'Ambiguous node name: "{short_name}"'
            )

        if cmds.nodeType(path) != "joint":
            raise ValueError(
                f'Not a Joint: "{name}"'
            )

        return cm.O(short_name)

    # ==================================================
    # Set
    # ==================================================

    def on_set_source_clicked(self):

        selection = cmds.ls(
            selection=True,
            long=True
        ) or []

        if len(selection) != 1:
            raise ValueError(
                "Select a Source Joint."
            )

        src = self._get_node(
            selection[0],
            "Source Joint"
        )

        self.src_target_line_edit.setText(
            src.name()
        )

        self.bend_joint_name_line_edit.setText(
            src.name() + "_bend"
        )

    def on_set_bend_joint_clicked(self):

        selection = cmds.ls(
            selection=True,
            long=True
        ) or []

        if len(selection) != 1:
            raise ValueError(
                "Select a Bend Joint."
            )

        bend = self._get_node(
            selection[0],
            "Bend Joint"
        )

        self.bend_joint_line_edit.setText(
            bend.name()
        )

    # ==================================================
    # Creation
    # ==================================================

    def on_create_clicked(self):

        src = self._get_node(
            self.src_target_line_edit.text(),
            "Source Joint"
        )

        bend_name = (
            self.bend_joint_name_line_edit.text().strip()
        )

        if not bend_name:
            raise ValueError(
                "Enter a Bend Joint Name."
            )

        bend = bend_joint.create(
            src,
            bend_name
        )

        # 生成したJointをBuild側へ登録する。
        # Build自体は実行しない。
        self.bend_joint_line_edit.setText(
            bend.name()
        )

        cmds.select(
            bend.name(),
            replace=True
        )

    # ==================================================
    # Build
    # ==================================================

    def on_build_clicked(self):

        src = self._get_node(
            self.src_target_line_edit.text(),
            "Source Joint"
        )

        bend = self._get_node(
            self.bend_joint_line_edit.text(),
            "Bend Joint"
        )

        bend_joint.build(
            src,
            bend,
            connect_to_t=True,
            connect_to_s=True,
            twist_axis=self.twist_axis_btns.value()
        )

    # ==================================================
    # Swap Side
    # ==================================================

    def on_swap_side_clicked(self):

        gui_widget.swap_side_lineedits((
            self.src_target_line_edit,
            self.bend_joint_name_line_edit,
            self.bend_joint_line_edit,
        ))


# -----------------------------------------------------------------------------
# Twist joint builder
# -----------------------------------------------------------------------------
class _TwistJointBuilderWidget(qt.QtWidgets.QWidget):

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)

        main_layout = qt.QtWidgets.QVBoxLayout(self)

        # ==============================================
        # Source
        # ==============================================

        source_group = qt.QtWidgets.QGroupBox("Source")
        source_layout = qt.QtWidgets.QFormLayout(source_group)

        self.src_target_line_edit = qt.QtWidgets.QLineEdit()

        source_layout.addRow(
            "Source Joint",
            self.src_target_line_edit
        )

        self.end_src_target_line_edit = qt.QtWidgets.QLineEdit()

        source_layout.addRow(
            "Source End Joint",
            self.end_src_target_line_edit
        )

        self.reverse_order_box = qt.QtWidgets.QCheckBox()

        source_layout.addRow(
            "Reverse Order",
            self.reverse_order_box
        )

        source_button_layout = qt.QtWidgets.QHBoxLayout()

        set_source_button = qt.QtWidgets.QPushButton(
            "Set Source And Source End Joints"
        )

        set_source_button.clicked.connect(
            self.on_set_source_clicked
        )

        swap_side_button = qt.QtWidgets.QPushButton(
            "L ↔ R"
        )

        swap_side_button.clicked.connect(
            self.on_swap_side_clicked
        )

        source_button_layout.addStretch()
        source_button_layout.addWidget(set_source_button)
        source_button_layout.addWidget(swap_side_button)

        source_layout.addRow(source_button_layout)

        main_layout.addWidget(source_group)

        # ==============================================
        # Creation / Build
        # ==============================================

        body_layout = qt.QtWidgets.QHBoxLayout()

        main_layout.addLayout(body_layout, 1)

        # ==============================================
        # Creation
        # ==============================================

        creation_group = qt.QtWidgets.QGroupBox("Creation")

        creation_layout = qt.QtWidgets.QVBoxLayout(
            creation_group
        )

        creation_layout.addWidget(
            qt.QtWidgets.QLabel("Parent Joint")
        )

        self.twist_joints_parent_line_edit = (
            qt.QtWidgets.QLineEdit()
        )

        creation_layout.addWidget(
            self.twist_joints_parent_line_edit
        )

        set_parent_button = qt.QtWidgets.QPushButton(
            "Set Parent"
        )

        set_parent_button.clicked.connect(
            self.on_set_parent_clicked
        )

        creation_layout.addWidget(set_parent_button)

        creation_layout.addWidget(
            qt.QtWidgets.QLabel("Num Twist Joints")
        )

        self.num_twist_jnt_spinbox = qt.QtWidgets.QSpinBox()

        self.num_twist_jnt_spinbox.setRange(1, 100)
        self.num_twist_jnt_spinbox.setValue(1)

        creation_layout.addWidget(
            self.num_twist_jnt_spinbox
        )


        creation_layout.addStretch()

        create_button = qt.QtWidgets.QPushButton("Create")

        create_button.clicked.connect(
            gui_widget.UndoCallback(
                self.on_create_clicked
            )
        )

        creation_layout.addWidget(create_button)

        body_layout.addWidget(creation_group, 1)

        # ==============================================
        # Build
        # ==============================================

        build_group = qt.QtWidgets.QGroupBox("Build")

        build_layout = qt.QtWidgets.QVBoxLayout(
            build_group
        )

        build_layout.addWidget(
            qt.QtWidgets.QLabel("Twist Joints")
        )

        self.twist_joints_text_edit = (
            qt.QtWidgets.QPlainTextEdit()
        )

        self.twist_joints_text_edit.setPlaceholderText(
            "One joint per line"
        )

        self.twist_joints_text_edit.setMinimumHeight(100)

        build_layout.addWidget(
            self.twist_joints_text_edit, 1
        )

        set_twist_joints_button = (
            qt.QtWidgets.QPushButton(
                "Set Twist Joints"
            )
        )

        set_twist_joints_button.clicked.connect(
            self.on_set_twist_joints_clicked
        )

        build_layout.addWidget(
            set_twist_joints_button
        )

        # Driver Twist Axis

        build_layout.addWidget(
            qt.QtWidgets.QLabel("Driver Twist Axis")
        )

        self.driver_twist_axis = (
            gui_widget.EnumRadioButtons(
                XYZ,
                XYZ.X
            )
        )

        build_layout.addWidget(
            self.driver_twist_axis
        )

        # Driven Twist Axis

        build_layout.addWidget(
            qt.QtWidgets.QLabel("Driven Twist Axis")
        )

        self.twist_jnt_twist_axis = (
            gui_widget.EnumRadioButtons(
                XYZ,
                XYZ.X
            )
        )

        build_layout.addWidget(
            self.twist_jnt_twist_axis
        )

        build_button = qt.QtWidgets.QPushButton("Build")

        build_button.clicked.connect(
            gui_widget.UndoCallback(
                self.on_build_clicked
            )
        )

        build_layout.addWidget(build_button)

        body_layout.addWidget(build_group, 1)

    # ==================================================
    # Utils
    # ==================================================
    @staticmethod
    def _get_node(name, label, joint_only=True):

        name = name.strip()

        matches = cmds.ls(
            name,
            long=True
        ) if name else []

        if len(matches) != 1:
            raise ValueError(
                f'Invalid or ambiguous {label}: "{name}"'
            )

        path = matches[0]
        short_name = path.rsplit("|", 1)[-1]

        # 命名、左右反転、Exportのため
        # 一意なショートネームを使用する。
        if len(cmds.ls(short_name, long=True) or []) != 1:
            raise ValueError(
                f'Ambiguous node name: "{short_name}"'
            )

        if joint_only:

            if cmds.nodeType(path) != "joint":
                raise ValueError(
                    f'Not a Joint: "{name}"'
                )

        elif not cmds.objectType(
            path,
            isAType="transform"
        ):
            raise ValueError(
                f'Not a Transform: "{name}"'
            )

        return cm.O(short_name)

    def _get_source_joints(self):

        src = self._get_node(
            self.src_target_line_edit.text(),
            "Source Joint"
        )

        end = self._get_node(
            self.end_src_target_line_edit.text(),
            "Source End Joint"
        )

        if src.name() == end.name():
            raise ValueError(
                "Source Joint and Source End Joint must be different."
            )

        return src, end

    def _get_twist_joint_names(self):

        return [
            name.strip()
            for name in (
                self.twist_joints_text_edit
                .toPlainText()
                .splitlines()
            )
            if name.strip()
        ]

    def _set_twist_joints(self, joints):

        self.twist_joints_text_edit.setPlainText(
            "\n".join(
                jnt.name()
                for jnt in joints
            )
        )

    # ==================================================
    # Set
    # ==================================================

    def on_set_source_clicked(self):

        selection = cmds.ls(
            selection=True,
            long=True
        ) or []

        if len(selection) != 2:
            raise ValueError(
                "Select Source Joint and Source End Joint."
            )

        src = self._get_node(
            selection[0],
            "Source Joint"
        )

        end = self._get_node(
            selection[1],
            "Source End Joint"
        )

        old_end_name = (
            self.end_src_target_line_edit.text()
        )

        parent_name = (
            self.twist_joints_parent_line_edit.text()
        )

        self.src_target_line_edit.setText(
            src.name()
        )

        self.end_src_target_line_edit.setText(
            end.name()
        )

        # 従来と同様に、Source End Jointを
        # デフォルトのParentとする。
        #
        # ユーザーが別のParentを設定済みの場合は
        # その設定を維持する。
        if not parent_name or parent_name == old_end_name:

            self.twist_joints_parent_line_edit.setText(
                end.name()
            )

    def on_set_parent_clicked(self):

        selection = cmds.ls(
            selection=True,
            long=True
        ) or []

        if len(selection) != 1:
            raise ValueError(
                "Select a Parent Joint or Transform."
            )

        parent = self._get_node(
            selection[0],
            "Parent",
            joint_only=False
        )

        self.twist_joints_parent_line_edit.setText(
            parent.name()
        )

    def on_set_twist_joints_clicked(self):

        selection = cmds.ls(
            selection=True,
            long=True
        ) or []

        if not selection:
            raise ValueError(
                "Select Twist Joints."
            )

        joints = [
            self._get_node(
                name,
                "Twist Joint"
            )
            for name in selection
        ]

        self._set_twist_joints(joints)

    # ==================================================
    # Creation
    # ==================================================

    def on_create_clicked(self):

        src, end = self._get_source_joints()

        parent = self._get_node(
            self.twist_joints_parent_line_edit.text(),
            "Parent",
            joint_only=False
        )

        num_twist_joints = (
            self.num_twist_jnt_spinbox.value()
        )

        reverse_order = (
            self.reverse_order_box.isChecked()
        )

        create_func = (
            twist_joints.create_for_reverse_order
            if reverse_order
            else twist_joints.create
        )

        created_joints = create_func(
            src,
            end,
            num_twist_joints,
            parent
        )

        # 生成したJointをBuild側へ登録する。
        # Build自体は実行しない。
        self._set_twist_joints(created_joints)

        cmds.select(
            [jnt.name() for jnt in created_joints],
            replace=True
        )

    # ==================================================
    # Build
    # ==================================================

    def on_build_clicked(self):

        src, end = self._get_source_joints()

        joint_names = self._get_twist_joint_names()

        targets = [
            self._get_node(
                name,
                "Twist Joint"
            )
            for name in joint_names
        ]

        twist_joints.build(
            src,
            targets,
            start=src,
            end=end,
            driver_twist_axis=(
                self.driver_twist_axis.value()
            ),
            twist_jnt_twist_axis=(
                self.twist_jnt_twist_axis.value()
            ),
            reverse_order=(
                self.reverse_order_box.isChecked()
            )
        )

    # ==================================================
    # Swap Side
    # ==================================================

    def on_swap_side_clicked(self):

        gui_widget.swap_side_lineedits((
            self.src_target_line_edit,
            self.end_src_target_line_edit,
            self.twist_joints_parent_line_edit,
        ))

        joint_names = self._get_twist_joint_names()

        swapped_names = [
            naming.swap_side(name)
            for name in joint_names
        ]

        self.twist_joints_text_edit.setPlainText(
            "\n".join(swapped_names)
        )
