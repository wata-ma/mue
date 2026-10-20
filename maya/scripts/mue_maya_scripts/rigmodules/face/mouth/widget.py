import maya.cmds as cmds

from ....gui import qt
from ....gui import widget as gui_widget
from ....dependencies import cymel as cm

from . import build as build_mouth


class MouthWidget(qt.QtWidgets.QWidget):
    """Widget for configuring and building a Mouth rig module."""

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)

        main_layout = qt.QtWidgets.QVBoxLayout(self)

        scroll_area = qt.QtWidgets.QScrollArea(self)
        scroll_area.setWidgetResizable(True)
        scroll_area.setFrameShape(qt.QtWidgets.QFrame.NoFrame)
        main_layout.addWidget(scroll_area)

        content = qt.QtWidgets.QWidget()
        scroll_area.setWidget(content)
        content_layout = qt.QtWidgets.QVBoxLayout(content)

        help_label = qt.QtWidgets.QLabel(
            "For each lip, select the center joint first, then the left joints "
            "in order from center to corner. Right joints are found automatically."
        )
        help_label.setWordWrap(True)
        content_layout.addWidget(help_label)

        (
            self.target_up_top_line_edit,
            self.targets_up_left_list,
            set_upper_button,
        ) = self._create_lip_group(content_layout, "Upper Lip", "Set Upper Lip")
        set_upper_button.clicked.connect(self.on_set_up_targets_clicked)

        (
            self.target_bottom_top_line_edit,
            self.targets_bottom_left_list,
            set_lower_button,
        ) = self._create_lip_group(content_layout, "Lower Lip", "Set Lower Lip")
        set_lower_button.clicked.connect(self.on_set_bottom_targets_clicked)

        jaw_group = qt.QtWidgets.QGroupBox("Jaw & Parent")
        jaw_layout = qt.QtWidgets.QVBoxLayout(jaw_group)
        jaw_form = qt.QtWidgets.QFormLayout()
        jaw_layout.addLayout(jaw_form)

        self.target_jaw_line_edit = qt.QtWidgets.QLineEdit()
        self.target_jaw_line_edit.setReadOnly(True)
        jaw_form.addRow("Jaw Joint", self.target_jaw_line_edit)

        self.targets_parent_line_edit = qt.QtWidgets.QLineEdit()
        self.targets_parent_line_edit.setReadOnly(True)
        jaw_form.addRow("Parent Influence", self.targets_parent_line_edit)

        set_jaw_button = qt.QtWidgets.QPushButton("Set Jaw & Parent")
        jaw_button_layout = qt.QtWidgets.QHBoxLayout()
        jaw_button_layout.addStretch()
        jaw_button_layout.addWidget(set_jaw_button)
        jaw_layout.addLayout(jaw_button_layout)
        set_jaw_button.clicked.connect(self.on_set_clicked)
        content_layout.addWidget(jaw_group)
        content_layout.addStretch()

        build_button = qt.QtWidgets.QPushButton("Build")
        build_button.clicked.connect(gui_widget.UndoCallback(self.on_build_clicked))
        main_layout.addWidget(build_button)

    def _create_lip_group(self, parent_layout, title, button_text):
        group = qt.QtWidgets.QGroupBox(title)
        layout = qt.QtWidgets.QVBoxLayout(group)

        form = qt.QtWidgets.QFormLayout()
        layout.addLayout(form)

        center_edit = qt.QtWidgets.QLineEdit()
        center_edit.setReadOnly(True)
        form.addRow("Center Joint", center_edit)

        left_list = qt.QtWidgets.QListWidget()
        left_list.setMinimumHeight(90)
        left_list.setMaximumHeight(150)
        left_list.setSelectionMode(qt.QtWidgets.QAbstractItemView.SingleSelection)
        left_list.setDragDropMode(qt.QtWidgets.QAbstractItemView.InternalMove)
        left_list.setToolTip("Order: center side → mouth corner. Drag to reorder.")

        reorder_buttons = qt.QtWidgets.QVBoxLayout()
        move_up_button = qt.QtWidgets.QPushButton("↑")
        move_down_button = qt.QtWidgets.QPushButton("↓")
        move_up_button.setToolTip("Move selected joint up")
        move_down_button.setToolTip("Move selected joint down")
        reorder_buttons.addWidget(move_up_button)
        reorder_buttons.addWidget(move_down_button)
        reorder_buttons.addStretch()

        list_container = qt.QtWidgets.QWidget()
        list_layout = qt.QtWidgets.QHBoxLayout(list_container)
        list_layout.setContentsMargins(0, 0, 0, 0)
        list_layout.addWidget(left_list)
        list_layout.addLayout(reorder_buttons)
        form.addRow("Left Joints", list_container)

        move_up_button.clicked.connect(
            lambda: self._move_selected_item(left_list, -1)
        )
        move_down_button.clicked.connect(
            lambda: self._move_selected_item(left_list, 1)
        )

        set_button = qt.QtWidgets.QPushButton(button_text)
        set_button_layout = qt.QtWidgets.QHBoxLayout()
        set_button_layout.addStretch()
        set_button_layout.addWidget(set_button)
        layout.addLayout(set_button_layout)

        parent_layout.addWidget(group)
        return center_edit, left_list, set_button

    @staticmethod
    def _move_selected_item(list_widget, offset):
        row = list_widget.currentRow()
        target_row = row + offset
        if row < 0 or not (0 <= target_row < list_widget.count()):
            return
        item = list_widget.takeItem(row)
        list_widget.insertItem(target_row, item)
        list_widget.setCurrentRow(target_row)

    @staticmethod
    def _list_items(list_widget):
        return [list_widget.item(i).text() for i in range(list_widget.count())]

    @staticmethod
    def _show_warning(message):
        qt.QtWidgets.QMessageBox.warning(None, "Mouth Module", message)

    def _set_lip_targets(self, center_edit, left_list):
        selection = cmds.ls(orderedSelection=True) or []
        if len(selection) < 2:
            self._show_warning(
                "Select the center joint first, followed by at least one "
                "left lip joint."
            )
            return

        center_edit.setText(selection[0])
        left_list.clear()
        left_list.addItems(selection[1:])

    def on_set_up_targets_clicked(self):
        self._set_lip_targets(
            self.target_up_top_line_edit,
            self.targets_up_left_list,
        )

    def on_set_bottom_targets_clicked(self):
        self._set_lip_targets(
            self.target_bottom_top_line_edit,
            self.targets_bottom_left_list,
        )

    def on_set_clicked(self):
        selection = cmds.ls(selection=True) or []
        if len(selection) != 2:
            self._show_warning("Select the Jaw Joint, then the Parent Influence.")
            return

        self.target_jaw_line_edit.setText(selection[0])
        self.targets_parent_line_edit.setText(selection[1])

    def on_build_clicked(self):
        up_center = self.target_up_top_line_edit.text().strip()
        up_left = self._list_items(self.targets_up_left_list)
        lower_center = self.target_bottom_top_line_edit.text().strip()
        lower_left = self._list_items(self.targets_bottom_left_list)
        jaw = self.target_jaw_line_edit.text().strip()
        parent = self.targets_parent_line_edit.text().strip()

        if not all((up_center, up_left, lower_center, lower_left, jaw, parent)):
            self._show_warning("Set Upper Lip, Lower Lip, and Jaw & Parent first.")
            return

        if len(up_left) != len(lower_left):
            self._show_warning(
                "Upper Lip and Lower Lip must have the same number "
                "of left joints."
            )
            return

        joint_names = [up_center, *up_left, lower_center, *lower_left, jaw]
        all_names = joint_names + [parent]
        missing = [name for name in all_names if not cmds.objExists(name)]
        if missing:
            self._show_warning("Nodes not found:\n" + "\n".join(missing))
            return

        invalid = [name for name in joint_names if cmds.nodeType(name) != "joint"]
        if invalid:
            self._show_warning("Expected joints:\n" + "\n".join(invalid))
            return

        build_mouth.main(
            cm.nt.Joint(up_center),
            [cm.nt.Joint(name) for name in up_left],
            cm.nt.Joint(lower_center),
            [cm.nt.Joint(name) for name in lower_left],
            cm.nt.Joint(jaw),
            cm.O(parent),
        )
