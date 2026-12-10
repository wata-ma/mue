
import maya.cmds as cmds

from ..dependencies import cymel as cm

from ..constants import XYZ
from ..rigutils import naming
from ..gui import qt, maya_window
from ..gui import widget as gui_widget
from ..postprocess.auxnode import (
    sdk_node,
    aux_joint_one_axis_rot_driver,
    aux_joint_three_axis_rot_driver,
    aux_joint_pos_driver,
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

        # Aux Joint
        self.aux_joint_name_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow(
            "Aux Joint Name",
            self.aux_joint_name_line_edit
        )

        # Parent
        self.parent_line_edit = qt.QtWidgets.QLineEdit()
        form_layout.addRow(
            "Parent",
            self.parent_line_edit
        )

        # Driver Axis
        self.driver_axis = gui_widget.EnumRadioButtons(
            XYZ, XYZ.X
        )
        form_layout.addRow("Driver Axis", self.driver_axis)

        # Twist Axis
        self.twist_axis = gui_widget.EnumRadioButtons(
            XYZ, XYZ.X
        )
        form_layout.addRow("Twist Axis", self.twist_axis)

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

        # Main Layout
        gui_widget.build_module_base_layout(
            self,
            form_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked,
            "Set Driver And Parent"
        )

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

    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits((
            self.driver_node_line_edit,
            self.parent_line_edit,
            self.aux_joint_name_line_edit
        ))

    def _validate_build(
        self,
        driver_name,
        aux_name,
        parent_name
    ):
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
            self.btn_t.isChecked(),
            self.btn_r.isChecked(),
            self.btn_s.isChecked(),
        )):
            raise ValueError(
                "Select at least one driven attribute."
            )

        sdk_node.validate_driver_node(cm.O(driver_name))

    def _build(self, driver_name, aux_name, parent_name):
        driver_type = self.driver_type_combo.currentIndex()

        if driver_type == 0:
            build = aux_joint_one_axis_rot_driver.build
        elif driver_type == 1:
            build = aux_joint_three_axis_rot_driver.build
        elif driver_type == 2:
            build = aux_joint_pos_driver.build
        else:
            raise ValueError(
                f"Unsupported driver type: {driver_type}"
            )

        return build(
            driver_node=cm.O(driver_name),
            driver_axis=self.driver_axis.value(),
            twist_axis=self.twist_axis.value(),
            aux_name=aux_name,
            parent=cm.O(parent_name),
            driven_s=self.btn_s.isChecked(),
            driven_r=self.btn_r.isChecked(),
            driven_t=self.btn_t.isChecked(),
        )

    def on_build_clicked(self):
        driver_name = self.driver_node_line_edit.text().strip()
        aux_name = self.aux_joint_name_line_edit.text().strip()
        parent_name = self.parent_line_edit.text().strip()

        targets = [(driver_name, aux_name, parent_name)]

        if self.build_both_sides.isChecked():
            opp_driver_name = naming.swap_side(driver_name)
            opp_aux_name = naming.swap_side(aux_name)
            opp_parent_name = naming.swap_side(parent_name)

            if opp_driver_name == driver_name:
                raise ValueError(
                    "Cannot determine the opposite driver node."
                )

            if opp_aux_name == aux_name:
                raise ValueError(
                    "Cannot determine the opposite aux joint name."
                )

            targets.append((
                opp_driver_name,
                opp_aux_name,
                opp_parent_name,
            ))

            # 左側のAux Jointを先にビルドする。
            if naming.is_right(aux_name):
                targets.reverse()

        # ビルド前に全ターゲットを検証する。
        for driver, aux, parent in targets:
            self._validate_build(driver, aux, parent)

        for driver, aux, parent in targets:
            self._build(driver, aux, parent)
