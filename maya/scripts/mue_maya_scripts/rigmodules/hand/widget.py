
from maya import cmds

try:
    from PySide6 import QtCore, QtWidgets
except ImportError:
    from PySide2 import QtCore, QtWidgets

from . import build as build_hand
from ...gui import widget as gui_widget
from ...rigutils import naming


class HandWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)

        layout = QtWidgets.QFormLayout()

        # Finger Chains
        self.finger_table = QtWidgets.QTableWidget(0, 2)
        self.finger_table.setHorizontalHeaderLabels(["Start Joint", "End Joint"])
        self.finger_table.horizontalHeader().setSectionResizeMode(
            QtWidgets.QHeaderView.Stretch
        )
        self.finger_table.verticalHeader().setVisible(False)
        self.finger_table.setSelectionBehavior(
            QtWidgets.QAbstractItemView.SelectRows
        )
        self.finger_table.setSelectionMode(
            QtWidgets.QAbstractItemView.ExtendedSelection
        )
        self.finger_table.setEditTriggers(
            QtWidgets.QAbstractItemView.NoEditTriggers
        )
        self.finger_table.setMinimumHeight(150)
        layout.addRow("Finger Chains", self.finger_table)

        remove_button = QtWidgets.QPushButton("Remove Selected")
        remove_button.clicked.connect(self.on_remove_clicked)

        remove_layout = QtWidgets.QHBoxLayout()
        remove_layout.addStretch()
        remove_layout.addWidget(remove_button)
        layout.addRow("", remove_layout)

        # Parent Joint
        self.targets_parent_line_edit = QtWidgets.QLineEdit()

        set_parent_button = QtWidgets.QPushButton("Set Parent")
        set_parent_button.clicked.connect(self.on_set_parent_clicked)

        parent_layout = QtWidgets.QHBoxLayout()
        parent_layout.addWidget(self.targets_parent_line_edit)
        parent_layout.addWidget(set_parent_button)
        layout.addRow("Parent Joint", parent_layout)

        gui_widget.build_module_base_layout(
            self,
            layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked,
            set_button_name="Add Finger"
        )

    @staticmethod
    def _show_warning(message):
        QtWidgets.QMessageBox.warning(None, "Hand Module", message)

    @staticmethod
    def _is_ancestor(start, end):
        current = end

        while True:
            parent = cmds.listRelatives(
                current, parent=True, fullPath=True
            ) or []

            if not parent:
                return False

            current = parent[0]

            if current == start:
                return True

    @staticmethod
    def _create_item(node):
        item = QtWidgets.QTableWidgetItem(node.rsplit("|", 1)[-1])
        item.setData(QtCore.Qt.UserRole, node)
        item.setToolTip(node)
        return item

    def _get_item_node(self, row, column):
        return self.finger_table.item(row, column).data(
            QtCore.Qt.UserRole
        )

    @staticmethod
    def _swap_side_path(path):
        parts = []

        for part in path.split("|"):
            if not part:
                parts.append(part)
                continue

            namespace, separator, name = part.rpartition(":")
            swapped = naming.swap_side(name)
            parts.append(
                namespace + separator + swapped if separator else swapped
            )

        return "|".join(parts)

    def on_set_clicked(self):
        selection = cmds.ls(selection=True, long=True) or []

        if len(selection) != 2 or any(
            cmds.nodeType(node) != "joint" for node in selection
        ):
            self._show_warning("Select two joints from one finger chain.")
            return

        start, end = selection

        if self._is_ancestor(end, start):
            start, end = end, start
        elif not self._is_ancestor(start, end):
            self._show_warning(
                "The selected joints must belong to the same joint chain."
            )
            return

        for row in range(self.finger_table.rowCount()):
            if self._get_item_node(row, 0) == start:
                self._show_warning("This finger is already registered.")
                return

        row = self.finger_table.rowCount()
        self.finger_table.insertRow(row)
        self.finger_table.setItem(row, 0, self._create_item(start))
        self.finger_table.setItem(row, 1, self._create_item(end))

    def on_remove_clicked(self):
        rows = sorted(
            {index.row() for index in self.finger_table.selectedIndexes()},
            reverse=True
        )

        for row in rows:
            self.finger_table.removeRow(row)

    def on_set_parent_clicked(self):
        selection = cmds.ls(selection=True) or []

        if len(selection) != 1 or cmds.nodeType(selection[0]) != "joint":
            self._show_warning("Select one parent joint.")
            return

        self.targets_parent_line_edit.setText(selection[0])

    def on_build_clicked(self):
        if self.finger_table.rowCount() == 0:
            self._show_warning("Add at least one finger chain.")
            return

        parent = self.targets_parent_line_edit.text().strip()

        if not parent:
            self._show_warning("Set the parent joint.")
            return

        finger_ranges_inf = [
            (
                self._get_item_node(row, 0),
                self._get_item_node(row, 1)
            )
            for row in range(self.finger_table.rowCount())
        ]

        joints = [
            joint
            for start, end in finger_ranges_inf
            for joint in (start, end)
        ] + [parent]

        missing = [joint for joint in joints if not cmds.objExists(joint)]
        if missing:
            self._show_warning(
                "Joints not found:\n" + "\n".join(missing)
            )
            return

        invalid = [
            joint for joint in joints
            if cmds.nodeType(joint) != "joint"
        ]
        if invalid:
            self._show_warning(
                "Expected joints:\n" + "\n".join(invalid)
            )
            return

        with gui_widget.busy_dialog(
            "Building Hand...\nPlease wait.",
            parent=self.window(),
        ):
            build_hand.main(finger_ranges_inf, parent)

    def on_swap_side_clicked(self):
        for row in range(self.finger_table.rowCount()):
            for column in range(2):
                node = self._get_item_node(row, column)
                swapped = self._swap_side_path(node)

                self.finger_table.setItem(
                    row, column, self._create_item(swapped)
                )

        parent = self.targets_parent_line_edit.text().strip()
        if parent:
            self.targets_parent_line_edit.setText(
                self._swap_side_path(parent)
            )
