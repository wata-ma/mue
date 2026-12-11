from maya import cmds

from .. import control
from ..gui import maya_window, qt
from ..rigmodifiers import switch_space


class SpaceControlsWidget(qt.QtWidgets.QWidget):
    def __init__(self, parent=None):
        super(SpaceControlsWidget, self).__init__(parent)
        main_layout = qt.QtWidgets.QVBoxLayout(self)

        self.enabled_check_box = qt.QtWidgets.QCheckBox("Apply / Build")
        self.enabled_check_box.setChecked(False)
        main_layout.addWidget(self.enabled_check_box)

        self.list_widget = qt.QtWidgets.QListWidget()
        main_layout.addWidget(self.list_widget)

        button_layout = qt.QtWidgets.QHBoxLayout()
        self.add_button = qt.QtWidgets.QPushButton("Add Selected")
        self.remove_button = qt.QtWidgets.QPushButton("Remove")
        self.up_button = qt.QtWidgets.QPushButton("Up")
        self.down_button = qt.QtWidgets.QPushButton("Down")
        for button in (self.add_button, self.remove_button,
                       self.up_button, self.down_button):
            button_layout.addWidget(button)
        main_layout.addLayout(button_layout)

        default_layout = qt.QtWidgets.QHBoxLayout()
        default_layout.addWidget(qt.QtWidgets.QLabel("Default Space"))
        self.default_combo_box = qt.QtWidgets.QComboBox()
        default_layout.addWidget(self.default_combo_box)
        main_layout.addLayout(default_layout)

        self.add_button.clicked.connect(self.on_add_clicked)
        self.remove_button.clicked.connect(self.on_remove_clicked)
        self.up_button.clicked.connect(self.on_up_clicked)
        self.down_button.clicked.connect(self.on_down_clicked)
        self._update_default_spaces()

    def on_add_clicked(self):
        selection = cmds.ls(selection=True, long=True) or []
        if not selection:
            cmds.warning("Select space controls.")
            return
        current_nodes = set(self.nodes())
        for node in selection:
            if node in current_nodes:
                continue
            if not control.is_mue_control(node):
                cmds.warning(f"{node}: Node is not a MUE control.")
                continue
            self.list_widget.addItem(node)
            current_nodes.add(node)
            self.enabled_check_box.setChecked(True)
        self._update_default_spaces()

    def on_remove_clicked(self):
        rows = [self.list_widget.row(item)
                for item in self.list_widget.selectedItems()]
        for row in sorted(rows, reverse=True):
            self.list_widget.takeItem(row)
        if rows:
            self.enabled_check_box.setChecked(True)
        self._update_default_spaces()

    def on_up_clicked(self):
        self._move_current_item(-1)

    def on_down_clicked(self):
        self._move_current_item(1)

    def _move_current_item(self, offset):
        row = self.list_widget.currentRow()
        if row < 0:
            return
        new_row = row + offset
        if not 0 <= new_row < self.list_widget.count():
            return
        item = self.list_widget.takeItem(row)
        self.list_widget.insertItem(new_row, item)
        self.list_widget.setCurrentRow(new_row)
        self.enabled_check_box.setChecked(True)
        self._update_default_spaces()

    def is_enabled(self):
        return self.enabled_check_box.isChecked()

    def nodes(self):
        return [self.list_widget.item(index).text()
                for index in range(self.list_widget.count())]

    def default_index(self):
        return self.default_combo_box.currentIndex()

    def set_spaces(self, nodes, default_index=0, enabled=False):
        self.list_widget.clear()
        self.list_widget.addItems(nodes)
        self._update_default_spaces()
        self.default_combo_box.setCurrentIndex(default_index)
        self.enabled_check_box.setChecked(enabled)

    def _update_default_spaces(self):
        # Keep the default control, not its old row number.
        default_node = self.default_combo_box.currentData()
        self.default_combo_box.clear()
        self.default_combo_box.addItem("defaultSpace", "")
        for node in self.nodes():
            label = node.rsplit("|", 1)[-1].rsplit(":", 1)[-1]
            self.default_combo_box.addItem(label, node)
        index = self.default_combo_box.findData(default_node or "")
        self.default_combo_box.setCurrentIndex(max(0, index))


class MainWindow(qt.QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Space Switch Builder")
        self.resize(500, 450)
        main_widget = qt.QtWidgets.QWidget()
        self.setCentralWidget(main_widget)
        main_layout = qt.QtWidgets.QVBoxLayout(main_widget)

        control_group = qt.QtWidgets.QGroupBox("Control")
        control_layout = qt.QtWidgets.QHBoxLayout(control_group)
        self.control_line_edit = qt.QtWidgets.QLineEdit()
        self.control_line_edit.setReadOnly(True)
        self.set_control_button = qt.QtWidgets.QPushButton("Set Selected")
        control_layout.addWidget(self.control_line_edit)
        control_layout.addWidget(self.set_control_button)
        main_layout.addWidget(control_group)

        tabs = qt.QtWidgets.QTabWidget()
        self.rotation_scale_widget = SpaceControlsWidget()
        self.translation_widget = SpaceControlsWidget()
        tabs.addTab(self.rotation_scale_widget, "Rotation / Scale")
        tabs.addTab(self.translation_widget, "Translation")
        main_layout.addWidget(tabs)

        self.build_button = qt.QtWidgets.QPushButton("Build Space Switch")
        self.build_button.setEnabled(False)
        main_layout.addWidget(self.build_button)
        self.set_control_button.clicked.connect(self.on_set_control_clicked)
        self.build_button.clicked.connect(self.on_build_clicked)

    def _space_widgets(self):
        return ((switch_space.ATTR_NAME_ROT, self.rotation_scale_widget),
                (switch_space.ATTR_NAME_POS, self.translation_widget))

    def on_set_control_clicked(self):
        selection = cmds.ls(selection=True, long=True) or []
        if not selection:
            cmds.warning("Select a control.")
            return
        node = selection[0]
        if not cmds.attributeQuery("mueControlTag", node=node, exists=True):
            cmds.warning(f"{node}: Select a MUE Control with a dst joint.")
            return
        try:
            self._load_control(node)
        except (RuntimeError, ValueError, TypeError) as exc:
            cmds.warning(str(exc))

    def _load_control(self, node):
        # Read both tabs first: don't partially change UI on a malformed network.
        data = []
        for attr_name, widget in self._space_widgets():
            exists = cmds.attributeQuery(attr_name, node=node, exists=True)
            spaces = switch_space.get_spaces(node, attr_name) if exists else []
            default = switch_space.get_default_index(node, attr_name) if exists else 0
            if not 0 <= default <= len(spaces):
                raise ValueError(f"{node}.{attr_name}: Invalid default index.")
            data.append((widget, spaces, default, exists))
        self.control_line_edit.setText(node)
        for widget, spaces, default, exists in data:
            widget.set_spaces(spaces, default, enabled=exists)
        self.build_button.setText("Apply Changes" if any(x[3] for x in data)
                                  else "Build Space Switch")
        self.build_button.setEnabled(True)

    def on_build_clicked(self):
        node = self.control_line_edit.text()
        if not node or not cmds.objExists(node):
            cmds.warning("Set a valid control.")
            return
        edits = [(attr_name, widget.nodes(), widget.default_index())
                 for attr_name, widget in self._space_widgets() if widget.is_enabled()]
        if not edits:
            cmds.warning("Enable at least one space switch.")
            return

        # Preflight both tabs before making any scene changes.
        try:
            for attr_name, spaces, default_index in edits:
                switch_space.validate_space_switch(node, spaces, attr_name, default_index)
        except (RuntimeError, ValueError, TypeError) as exc:
            cmds.warning(str(exc))
            return

        cmds.undoInfo(openChunk=True, chunkName="Edit Space Switch")
        try:
            for attr_name, spaces, default_index in edits:
                switch_space.update_space_switch(node, spaces, attr_name, default_index)
        except (RuntimeError, ValueError, TypeError) as exc:
            cmds.warning(f"Space Switch edit failed: {exc}. Undo if changes were made.")
            return
        finally:
            cmds.undoInfo(closeChunk=True)

        try:
            self._load_control(node)
        except (RuntimeError, ValueError, TypeError) as exc:
            cmds.warning(str(exc))


def show():
    main_window = MainWindow(parent=maya_window.get())
    main_window.show()
