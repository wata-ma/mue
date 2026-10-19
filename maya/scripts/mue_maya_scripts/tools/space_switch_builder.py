from maya import cmds

from mue_maya_scripts.dependencies import cymel as cm

from .. import control
from ..gui import maya_window, qt
from ..rigmodifiers import switch_space


class SpaceControlsWidget(qt.QtWidgets.QWidget):

    def __init__(self, parent=None):
        super(SpaceControlsWidget, self).__init__(parent)

        main_layout = qt.QtWidgets.QVBoxLayout(self)

        self.enabled_check_box = qt.QtWidgets.QCheckBox("Build")
        self.enabled_check_box.setChecked(True)
        main_layout.addWidget(self.enabled_check_box)

        self.list_widget = qt.QtWidgets.QListWidget()
        main_layout.addWidget(self.list_widget)

        button_layout = qt.QtWidgets.QHBoxLayout()

        self.add_button = qt.QtWidgets.QPushButton("Add Selected")
        self.remove_button = qt.QtWidgets.QPushButton("Remove")
        self.up_button = qt.QtWidgets.QPushButton("Up")
        self.down_button = qt.QtWidgets.QPushButton("Down")

        button_layout.addWidget(self.add_button)
        button_layout.addWidget(self.remove_button)
        button_layout.addWidget(self.up_button)
        button_layout.addWidget(self.down_button)

        main_layout.addLayout(button_layout)

        default_layout = qt.QtWidgets.QHBoxLayout()

        default_layout.addWidget(
            qt.QtWidgets.QLabel("Default Space")
        )

        self.default_combo_box = qt.QtWidgets.QComboBox()
        default_layout.addWidget(self.default_combo_box)

        main_layout.addLayout(default_layout)

        self.add_button.clicked.connect(
            self.on_add_clicked
        )
        self.remove_button.clicked.connect(
            self.on_remove_clicked
        )
        self.up_button.clicked.connect(
            self.on_up_clicked
        )
        self.down_button.clicked.connect(
            self.on_down_clicked
        )

        self._update_default_spaces()

    def on_add_clicked(self):
        selection = cmds.ls(selection=True)

        if not selection:
            cmds.warning("Select space controls.")
            return

        current_nodes = self.nodes()

        for node in selection:
            if node in current_nodes:
                continue

            if not control.is_mue_control(node):
                cmds.warning(
                    f"{node}: Node is not a MUE control."
                )
                continue

            self.list_widget.addItem(node)

        self._update_default_spaces()

    def on_remove_clicked(self):
        rows = [
            self.list_widget.row(item)
            for item in self.list_widget.selectedItems()
        ]

        for row in sorted(rows, reverse=True):
            self.list_widget.takeItem(row)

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

        self.list_widget.insertItem(
            new_row,
            item,
        )
        self.list_widget.setCurrentRow(new_row)

        self._update_default_spaces()

    def is_enabled(self) -> bool:
        return self.enabled_check_box.isChecked()

    def nodes(self):
        return [
            self.list_widget.item(index).text()
            for index in range(self.list_widget.count())
        ]

    def controls(self):
        return [
            cm.O(node)
            for node in self.nodes()
        ]

    def default_index(self):
        return self.default_combo_box.currentIndex()

    def _update_default_spaces(self):
        current_index = self.default_combo_box.currentIndex()

        labels = ["defaultSpace"]

        for node in self.nodes():
            labels.append(
                node.split(":")[-1]
            )

        self.default_combo_box.clear()
        self.default_combo_box.addItems(labels)

        if current_index < 0:
            current_index = 0

        self.default_combo_box.setCurrentIndex(
            min(current_index, len(labels) - 1)
        )


class MainWindow(qt.QtWidgets.QMainWindow):

    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(
            parent,
            *args,
            **kwargs
        )

        self.setWindowTitle("MUE Space Switch Builder")
        self.resize(500, 450)

        main_widget = qt.QtWidgets.QWidget()
        self.setCentralWidget(main_widget)

        main_layout = qt.QtWidgets.QVBoxLayout(main_widget)

        # -------------------------------------------------------------
        # Control
        # -------------------------------------------------------------

        control_group = qt.QtWidgets.QGroupBox("Control")
        control_layout = qt.QtWidgets.QHBoxLayout(control_group)

        self.control_line_edit = qt.QtWidgets.QLineEdit()
        self.control_line_edit.setReadOnly(True)

        self.set_control_button = qt.QtWidgets.QPushButton(
            "Set Selected"
        )

        control_layout.addWidget(self.control_line_edit)
        control_layout.addWidget(self.set_control_button)

        main_layout.addWidget(control_group)

        # -------------------------------------------------------------
        # Space Switch
        # -------------------------------------------------------------

        tabs = qt.QtWidgets.QTabWidget()

        self.rotation_scale_widget = SpaceControlsWidget()
        self.translation_widget = SpaceControlsWidget()

        tabs.addTab(
            self.rotation_scale_widget,
            "Rotation / Scale"
        )
        tabs.addTab(
            self.translation_widget,
            "Translation"
        )

        main_layout.addWidget(tabs)

        # -------------------------------------------------------------
        # Build
        # -------------------------------------------------------------

        self.build_button = qt.QtWidgets.QPushButton(
            "Build Space Switch"
        )

        main_layout.addWidget(self.build_button)

        # -------------------------------------------------------------
        # Signals
        # -------------------------------------------------------------

        self.set_control_button.clicked.connect(
            self.on_set_control_clicked
        )

        self.build_button.clicked.connect(
            self.on_build_clicked
        )

    def on_set_control_clicked(self):
        selection = cmds.ls(selection=True)

        if not selection:
            cmds.warning("Select a control.")
            return

        node = selection[0]

        if not control.is_mue_control(node):
            cmds.warning(
                f"{node}: Node is not a MUE control."
            )
            return

        self.control_line_edit.setText(node)

    def on_build_clicked(self):
        control_name = self.control_line_edit.text()

        if not control_name:
            cmds.warning("Set a control.")
            return

        target_control = cm.O(control_name)

        build_rotation_scale = (
            self.rotation_scale_widget.is_enabled()
        )
        build_translation = (
            self.translation_widget.is_enabled()
        )

        if not build_rotation_scale and not build_translation:
            cmds.warning(
                "Enable at least one space switch."
            )
            return

        rotation_spaces = None
        translation_spaces = None

        if build_rotation_scale:
            rotation_spaces = self._validate_space_switch(
                target_control,
                self.rotation_scale_widget,
                switch_space.ATTR_NAME_ROT,
                "Rotation / Scale",
            )

            if rotation_spaces is None:
                return

        if build_translation:
            translation_spaces = self._validate_space_switch(
                target_control,
                self.translation_widget,
                switch_space.ATTR_NAME_POS,
                "Translation",
            )

            if translation_spaces is None:
                return

        cmds.undoInfo(
            openChunk=True,
            chunkName="Build Space Switch"
        )

        try:
            if build_rotation_scale:
                switch_space.build_space_switch_rotation_scale(
                    target_control,
                    rotation_spaces,
                    default_index=(
                        self.rotation_scale_widget.default_index()
                    ),
                )

            if build_translation:
                switch_space.build_space_switch_translation(
                    target_control,
                    translation_spaces,
                    default_index=(
                        self.translation_widget.default_index()
                    ),
                )

        finally:
            cmds.undoInfo(closeChunk=True)

    def _validate_space_switch(
        self,
        target_control,
        space_widget,
        attr_name,
        label,
    ):
        spaces = space_widget.controls()

        if not spaces:
            cmds.warning(
                f"Add {label} space controls."
            )
            return None

        if target_control.hasAttr(attr_name):
            cmds.warning(
                f"{target_control}: "
                f"{attr_name} already exists."
            )
            return None

        if target_control.name() in space_widget.nodes():
            cmds.warning(
                f"{label}: Control cannot be its own space."
            )
            return None

        return spaces


def show():
    main_window = MainWindow(
        parent=maya_window.get()
    )
    main_window.show()