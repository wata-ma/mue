import maya.cmds as cmds

from ...dependencies import cymel as cm

from . import aux_joint
from ...constants import XYZ
from ...rigutils.sdk import sdk_node
from ...rigutils.sdk import settings as sdk_settings

from ...gui import qt
from ...gui import widget as gui_widget


_DRIVER_TYPES = (
    sdk_settings.DriverType.ONE_AXIS_ROT,
    sdk_settings.DriverType.THREE_AXIS_ROT,
    sdk_settings.DriverType.POSITION,
)


class AuxJointBuilderWidget(qt.QtWidgets.QWidget):

    def __init__(self, parent=None, *args, **kwargs):
        super().__init__(parent, *args, **kwargs)

        main_layout = qt.QtWidgets.QVBoxLayout(self)

        # ==============================================
        # Swap Side
        # ==============================================

        swap_side_layout = qt.QtWidgets.QHBoxLayout()

        swap_side_button = qt.QtWidgets.QPushButton(
            "L ↔ R"
        )

        swap_side_button.clicked.connect(
            self.on_swap_side_clicked
        )

        swap_side_layout.addStretch()
        swap_side_layout.addWidget(swap_side_button)

        main_layout.addLayout(swap_side_layout)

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

        # Auxiliary Joint Name

        creation_layout.addWidget(
            qt.QtWidgets.QLabel("Auxiliary Joint Name")
        )

        self.aux_joint_name_line_edit = (
            qt.QtWidgets.QLineEdit()
        )

        creation_layout.addWidget(
            self.aux_joint_name_line_edit
        )

        # Parent

        creation_layout.addWidget(
            qt.QtWidgets.QLabel("Parent")
        )

        self.parent_line_edit = qt.QtWidgets.QLineEdit()

        creation_layout.addWidget(
            self.parent_line_edit
        )

        set_parent_button = qt.QtWidgets.QPushButton(
            "Set Parent"
        )

        set_parent_button.clicked.connect(
            self.on_set_parent_clicked
        )

        creation_layout.addWidget(set_parent_button)

        creation_layout.addStretch()

        # Create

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

        # Driver Node

        build_layout.addWidget(
            qt.QtWidgets.QLabel("Driver Node")
        )

        self.driver_node_line_edit = (
            qt.QtWidgets.QLineEdit()
        )

        build_layout.addWidget(
            self.driver_node_line_edit
        )

        set_driver_button = qt.QtWidgets.QPushButton(
            "Set Driver Node"
        )

        set_driver_button.clicked.connect(
            self.on_set_driver_clicked
        )

        build_layout.addWidget(set_driver_button)

        # Auxiliary Joint

        build_layout.addWidget(
            qt.QtWidgets.QLabel("Auxiliary Joint")
        )

        self.driven_node_line_edit = (
            qt.QtWidgets.QLineEdit()
        )

        build_layout.addWidget(
            self.driven_node_line_edit
        )

        set_driven_button = qt.QtWidgets.QPushButton(
            "Set Auxiliary Joint"
        )

        set_driven_button.clicked.connect(
            self.on_set_driven_clicked
        )

        build_layout.addWidget(set_driven_button)

        # Driver Type

        build_layout.addWidget(
            qt.QtWidgets.QLabel("Driver Type")
        )

        self.driver_type_combo = qt.QtWidgets.QComboBox()

        self.driver_type_combo.addItems([
            "Rotation (One Axis)",
            "Rotation (Three Axes)",
            "Position",
        ])

        build_layout.addWidget(
            self.driver_type_combo
        )

        # Driver Axis

        build_layout.addWidget(
            qt.QtWidgets.QLabel("Driver Axis")
        )

        self.driver_axis = gui_widget.EnumRadioButtons(
            XYZ,
            XYZ.Y
        )

        build_layout.addWidget(
            self.driver_axis
        )

        # Twist Axis

        self.twist_axis_widget = qt.QtWidgets.QWidget()

        twist_layout = qt.QtWidgets.QVBoxLayout(
            self.twist_axis_widget
        )

        twist_layout.setContentsMargins(0, 0, 0, 0)

        twist_layout.addWidget(
            qt.QtWidgets.QLabel("Twist Axis")
        )

        self.twist_axis = gui_widget.EnumRadioButtons(
            XYZ,
            XYZ.X
        )

        twist_layout.addWidget(
            self.twist_axis
        )

        build_layout.addWidget(
            self.twist_axis_widget
        )

        # Driven Attribute

        build_layout.addWidget(
            qt.QtWidgets.QLabel("Driven Attribute")
        )

        self.btn_t = qt.QtWidgets.QCheckBox("Translate")
        self.btn_r = qt.QtWidgets.QCheckBox("Rotate")
        self.btn_s = qt.QtWidgets.QCheckBox("Scale")

        self.btn_t.setChecked(True)

        driven_layout = qt.QtWidgets.QHBoxLayout()

        driven_layout.addWidget(self.btn_t)
        driven_layout.addWidget(self.btn_r)
        driven_layout.addWidget(self.btn_s)

        build_layout.addLayout(driven_layout)

        build_layout.addStretch()

        # Build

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

        self.driver_type_combo.currentIndexChanged.connect(
            self.update_widgets
        )

        self.update_widgets()

    # ==================================================
    # Utils
    # ==================================================

    def _get_driver_type(self):

        return _DRIVER_TYPES[
            self.driver_type_combo.currentIndex()
        ]

    def update_widgets(self, *_):

        self.twist_axis_widget.setVisible(
            self._get_driver_type()
            != sdk_settings.DriverType.POSITION
        )

    @staticmethod
    def _get_node(name, label):

        name = name.strip()

        matches = cmds.ls(
            name,
            long=True
        ) if name else []

        if len(matches or []) != 1:
            raise ValueError(
                f'Invalid or ambiguous {label}: "{name}"'
            )

        path = matches[0]
        short_name = path.rsplit("|", 1)[-1]

        if len(cmds.ls(short_name, long=True) or []) != 1:
            raise ValueError(
                f'Ambiguous node name: "{short_name}"'
            )

        return cm.O(short_name)

    def _get_selected_node(self, label):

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
            label
        )

    def _get_parent_node(self, name):

        parent = self._get_node(
            name,
            "Parent"
        )

        if not cmds.objectType(
            parent.name(),
            isAType="transform"
        ):
            raise ValueError(
                "Parent must be a Transform."
            )

        return parent

    def _resolve_driven(self, driven_node):
        """Aux Jointまたは対応するSDK Controlを解決する。"""

        name = driven_node.name()

        if driven_node.hasAttr("mueControlTag"):

            short_name = name.rsplit("|", 1)[-1]

            if short_name.endswith("_sdk_ctrl"):

                aux_name = short_name.removesuffix(
                    "_sdk_ctrl"
                )

                matches = cmds.ls(
                    aux_name,
                    type="joint",
                    long=True
                ) or []

                if len(matches) == 1:

                    aux = self._get_node(
                        matches[0],
                        "Auxiliary Joint"
                    )

                    if aux.hasAttr("postprocess"):
                        return aux

            raise ValueError(
                f'Not an Auxiliary Joint SDK Control: "{name}"'
            )

        if cmds.nodeType(name) == "joint":
            return driven_node

        raise ValueError(
            f'Unsupported Auxiliary Joint: "{name}"'
        )

    # ==================================================
    # Set
    # ==================================================

    def on_set_parent_clicked(self):

        selected = self._get_selected_node("Parent")

        parent = self._get_parent_node(
            selected.name()
        )

        self.parent_line_edit.setText(
            parent.name()
        )

    def on_set_driver_clicked(self):

        driver = self._get_selected_node(
            "Driver Node"
        )

        sdk_node.validate_driver_node(driver)

        self.driver_node_line_edit.setText(
            driver.name()
        )

    def on_set_driven_clicked(self):

        selected = self._get_selected_node(
            "Auxiliary Joint"
        )

        driven = self._resolve_driven(
            selected
        )

        self.driven_node_line_edit.setText(
            driven.name()
        )

    # ==================================================
    # Creation
    # ==================================================

    def on_create_clicked(self):

        name = (
            self.aux_joint_name_line_edit
            .text()
            .strip()
        )

        if not name:
            raise ValueError(
                "Enter an Auxiliary Joint Name."
            )

        if "|" in name:
            raise ValueError(
                "Enter a Joint Name, not a DAG path."
            )

        if cmds.objExists(name):
            raise ValueError(
                f'Joint already exists: "{name}"'
            )

        parent = self._get_parent_node(
            self.parent_line_edit.text()
        )

        aux = aux_joint.create(
            name=name,
            parent=parent
        )

        # 生成したJointをBuild側へ登録する。
        # SDKの構築は行わない。

        self.driven_node_line_edit.setText(
            aux.name()
        )

        cmds.select(
            aux.name(),
            replace=True
        )

    # ==================================================
    # Build Validation
    # ==================================================

    def _validate_build(
        self,
        driver_name,
        driven_name
    ):
        driver_node = self._get_node(
            driver_name,
            "Driver Node"
        )

        driven_node = self._resolve_driven(
            self._get_node(
                driven_name,
                "Auxiliary Joint"
            )
        )

        sdk_node.validate_driver_node(
            driver_node
        )

        aux_joint.validate_driven_node(
            driven_node
        )

        driver_path = cmds.ls(
            driver_node.name(),
            long=True
        )[0]

        driven_path = cmds.ls(
            driven_node.name(),
            long=True
        )[0]

        if (
            driver_path == driven_path
            or driver_path.startswith(driven_path + "|")
        ):
            raise ValueError(
                "Driver and Driven would create a cycle."
            )

        return driver_node, driven_node

    # ==================================================
    # Build
    # ==================================================

    def on_build_clicked(self):

        driver_type = self._get_driver_type()

        driven_t = self.btn_t.isChecked()
        driven_r = self.btn_r.isChecked()
        driven_s = self.btn_s.isChecked()

        if not any((driven_t, driven_r, driven_s)):
            raise ValueError(
                "Select at least one driven attribute."
            )

        driver_axis = self.driver_axis.value()
        twist_axis = self.twist_axis.value()

        if (
            driver_type != sdk_settings.DriverType.POSITION
            and driver_axis == twist_axis
        ):
            raise ValueError(
                "Driver Axis and Twist Axis must be different."
            )

        driver_node, driven_node = self._validate_build(
            self.driver_node_line_edit.text(),
            self.driven_node_line_edit.text()
        )

        aux_joint.build(
            driver_node=driver_node,
            driven_node=driven_node,
            driver_type=driver_type,
            driver_axis=driver_axis,
            twist_axis=twist_axis,
            t=driven_t,
            r=driven_r,
            s=driven_s
        )

    # ==================================================
    # Swap Side
    # ==================================================

    def on_swap_side_clicked(self):

        gui_widget.swap_side_lineedits((
            self.aux_joint_name_line_edit,
            self.parent_line_edit,
            self.driver_node_line_edit,
            self.driven_node_line_edit,
        ))
