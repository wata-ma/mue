
import maya.cmds as cmds

from ..dependencies import cymel as cm

from ..constants import XYZ
from ..rigutils import naming
from ..rigutils.sdk import settings as sdk_settings
from ..gui import qt, maya_window
from ..gui import widget as gui_widget
from ..postprocess.auxnode import sdk_node, aux_joint


_DRIVER_TYPES = (
    sdk_settings.DriverType.ONE_AXIS_ROT,
    sdk_settings.DriverType.THREE_AXIS_ROT,
    sdk_settings.DriverType.POSITION,
)


def show():
    main_window = _MainWindow(parent=maya_window.get())
    main_window.show()


class _MainWindow(qt.QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super().__init__(parent, *args, **kwargs)

        self.setWindowTitle("MUE SDK Builder")
        self.resize(450, 400)

        self.setCentralWidget(_SdkBuilderWidget())


class _SdkBuilderWidget(qt.QtWidgets.QWidget):

    def __init__(self, parent=None, *args, **kwargs):
        super().__init__(parent, *args, **kwargs)

        form_layout = qt.QtWidgets.QFormLayout()

        # Driver Type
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

        # Driver Node
        self.driver_node_line_edit = qt.QtWidgets.QLineEdit()

        form_layout.addRow(
            "Driver Node",
            self.driver_node_line_edit
        )

        # Driven Node
        self.driven_node_line_edit = qt.QtWidgets.QLineEdit()

        form_layout.addRow(
            "Driven Node",
            self.driven_node_line_edit
        )

        # Driver Axis
        self.driver_axis = gui_widget.EnumRadioButtons(
            XYZ, XYZ.Y
        )

        form_layout.addRow(
            "Driver Axis",
            self.driver_axis
        )

        # Twist Axis
        self.twist_axis = gui_widget.EnumRadioButtons(
            XYZ, XYZ.X
        )

        form_layout.addRow(
            "Twist Axis",
            self.twist_axis
        )

        # Driven Attribute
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

        # Build Both Sides
        self.build_both_sides = qt.QtWidgets.QCheckBox()
        self.build_both_sides.setChecked(True)

        form_layout.addRow(
            "Build Both Sides",
            self.build_both_sides
        )

        self.driver_type_combo.currentIndexChanged.connect(
            self.update_widgets
        )

        self.update_widgets()

        # Main Layout
        gui_widget.build_module_base_layout(
            self,
            form_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked,
            "Set Driver And Driven"
        )

    def update_widgets(self, *_):
        driver_type = self._get_driver_type()

        self.twist_axis.setEnabled(
            driver_type != sdk_settings.DriverType.POSITION
        )

    def _get_driver_type(self):
        return _DRIVER_TYPES[
            self.driver_type_combo.currentIndex()
        ]

    def on_set_clicked(self):
        selection = cm.selection()

        if len(selection) != 2:
            raise ValueError(
                "Select Driver Node and Driven Node."
            )

        driver_node, driven_node = selection

        self.driver_node_line_edit.setText(
            driver_node.name()
        )

        self.driven_node_line_edit.setText(
            driven_node.name()
        )

    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits((
            self.driver_node_line_edit,
            self.driven_node_line_edit,
        ))

    def _get_targets(self):
        driver_name = self.driver_node_line_edit.text().strip()
        driven_name = self.driven_node_line_edit.text().strip()

        targets = [(driver_name, driven_name)]

        if self.build_both_sides.isChecked():
            opp_driver_name = naming.swap_side(driver_name)
            opp_driven_name = naming.swap_side(driven_name)

            if opp_driver_name == driver_name:
                raise ValueError(
                    "Cannot determine the opposite Driver Node."
                )

            if opp_driven_name == driven_name:
                raise ValueError(
                    "Cannot determine the opposite Driven Node."
                )

            targets.append((
                opp_driver_name,
                opp_driven_name
            ))

            # 左側からビルドする。
            if naming.is_right(driven_name):
                targets.reverse()

        return targets

    def _validate_build(self, driver_name, driven_name):
        for name, label in (
            (driver_name, "Driver Node"),
            (driven_name, "Driven Node"),
        ):
            matches = cmds.ls(name, long=True) if name else []

            if len(matches) != 1:
                raise ValueError(
                    f'Invalid or ambiguous {label}: "{name}"'
                )

        driver_node = cm.O(driver_name)
        driven_node = cm.O(driven_name)

        sdk_node.validate_driver_node(driver_node)
        aux_joint.validate_driven_node(driven_node)

        driver_path = cmds.ls(driver_name, long=True)[0]
        driven_path = cmds.ls(driven_name, long=True)[0]

        if (
            driver_path == driven_path
            or driver_path.startswith(driven_path + "|")
        ):
            raise ValueError(
                "Driver and Driven would create a cycle."
            )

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

        targets = self._get_targets()

        # 先に左右両方を検証する。
        for driver_name, driven_name in targets:
            self._validate_build(
                driver_name,
                driven_name
            )

        # SDKを構築する。
        for driver_name, driven_name in targets:
            aux_joint.build_sdk(
                driver_node=cm.O(driver_name),
                driven_node=cm.O(driven_name),
                driver_type=driver_type,
                driver_axis=driver_axis,
                twist_axis=twist_axis,
                t=driven_t,
                r=driven_r,
                s=driven_s
            )
