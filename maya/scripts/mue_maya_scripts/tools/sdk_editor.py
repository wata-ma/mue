import maya.cmds as cmds

from ..dependencies import cymel as cm

from .. import control
from ..constants import XYZ
from ..gui import maya_window, qt
from ..gui import widget as gui_widget
from ..rigutils import naming
from ..rigutils.sdk import mirror as mirror_sdk
from ..rigutils.sdk import main as sdk
from ..rigutils.sdk import settings as sdk_settings
from ..postprocess.auxnode import sdk_node

        
def show():
    main_window = _MainWindow(parent=maya_window.get())
    main_window.show()

class _MainWindow(qt.QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super().__init__(parent, *args, **kwargs)

        self.setWindowTitle("MUE SDK Editor")
        self.resize(800, 800)

        self.setCentralWidget(_MainWidget())


class _MainWidget(qt.QtWidgets.QWidget):
    def __init__(self, parent=None, *args, **kwargs):
        super().__init__(parent, *args, **kwargs)

        main_layout = qt.QtWidgets.QVBoxLayout(self)

        # SDK Control
        self.sdk_ctrl_widget = _SdkControlWidget()

        self.load_sdk_ctrl_btn = qt.QtWidgets.QPushButton(
            "Load SDK Ctrl"
        )

        self.load_sdk_ctrl_btn.clicked.connect(
            self.sdk_ctrl_widget.load
        )

        control_layout = qt.QtWidgets.QHBoxLayout()
        control_layout.addWidget(self.sdk_ctrl_widget)
        control_layout.addWidget(self.load_sdk_ctrl_btn)

        main_layout.addLayout(control_layout)

        # Tabs
        self.tabs = qt.QtWidgets.QTabWidget()

        self.edit_keys_widget = _EditKeysWidget(
            self.sdk_ctrl_widget,
            self.load_sdk_ctrl_btn
        )

        self.mirror_widget = _MirrorWidget(
            self.sdk_ctrl_widget
        )
        self.mirror_all_widget = _MirrorAllWidget()
        self.add_sdk_widget = _AddSdkWidget(
            self.sdk_ctrl_widget
        )

        self.tabs.addTab(
            self.edit_keys_widget,
            "Edit Keys"
        )

        self.tabs.addTab(
            self.mirror_widget,
            "Mirror"
        )
        self.tabs.addTab(
            self.mirror_all_widget,
            "Mirror All"
        )
        self.tabs.addTab(
            self.add_sdk_widget,
            "Add SDK"
        )

        main_layout.addWidget(self.tabs)

    def on_tab_changed(self, index):
        if index == 0:
            self.edit_keys_widget.refresh()


class _MirrorWidget(qt.QtWidgets.QWidget):

    def __init__(self, sdk_ctrl_widget, parent=None):
        super().__init__(parent)

        self.sdk_ctrl_widget = sdk_ctrl_widget

        main_layout = qt.QtWidgets.QVBoxLayout(self)

        # --------------------------------------------------
        # Mirror Settings
        # --------------------------------------------------

        self.behavior_checkbox = qt.QtWidgets.QCheckBox(
            "Behavior"
        )
        self.behavior_checkbox.setChecked(True)

        self.primary_axis = gui_widget.EnumRadioButtons(
            XYZ, XYZ.X
        )

        primary_axis_label = qt.QtWidgets.QLabel(
            "Primary Axis"
        )

        primary_axis_layout = qt.QtWidgets.QHBoxLayout()
        primary_axis_layout.addWidget(primary_axis_label)
        primary_axis_layout.addWidget(self.primary_axis)
        primary_axis_layout.addStretch()

        primary_axis_widget = qt.QtWidgets.QWidget()
        primary_axis_widget.setLayout(primary_axis_layout)

        primary_axis_widget.setEnabled(False)

        self.behavior_checkbox.toggled.connect(
            lambda checked: primary_axis_widget.setEnabled(
                not checked
            )
        )

        # --------------------------------------------------
        # Mirror Offset
        # --------------------------------------------------

        offset_group = qt.QtWidgets.QGroupBox(
            "Control Offset"
        )
        offset_layout = qt.QtWidgets.QVBoxLayout(
            offset_group
        )

        self.mirror_offset_btn = qt.QtWidgets.QPushButton(
            "Mirror Offset"
        )

        self.mirror_offset_btn.clicked.connect(
            gui_widget.UndoCallback(
                self.on_mirror_offset_clicked
            )
        )

        offset_layout.addWidget(self.mirror_offset_btn)

        # --------------------------------------------------
        # Mirror Keys
        # --------------------------------------------------

        keys_group = qt.QtWidgets.QGroupBox(
            "SDK Keys"
        )
        keys_layout = qt.QtWidgets.QVBoxLayout(
            keys_group
        )

        self.mirror_keys_btn = qt.QtWidgets.QPushButton(
            "Mirror Keys"
        )

        self.mirror_keys_btn.clicked.connect(
            gui_widget.UndoCallback(
                self.on_mirror_keys_clicked
            )
        )

        keys_layout.addWidget(self.mirror_keys_btn)

        # --------------------------------------------------
        # Main Layout
        # --------------------------------------------------

        main_layout.addWidget(self.behavior_checkbox)
        main_layout.addWidget(primary_axis_widget)
        main_layout.addWidget(offset_group)
        main_layout.addWidget(keys_group)
        main_layout.addStretch()

    def on_mirror_offset_clicked(self):
        mirror_sdk.mirror_sdk_control_offset(
            self.sdk_ctrl_widget.get_sdk_ctrl(),
            behavior=self.behavior_checkbox.isChecked(),
            primary_axis=self.primary_axis.value(),
        )

    def on_mirror_keys_clicked(self):
        mirror_sdk.mirror_driven_sdk(
            self.sdk_ctrl_widget.driven_node(),
            behavior=self.behavior_checkbox.isChecked(),
            primary_axis=self.primary_axis.value(),
        )


class _MirrorAllWidget(qt.QtWidgets.QWidget):

    def __init__(self, parent=None):
        super().__init__(parent)

        main_layout = qt.QtWidgets.QVBoxLayout(self)

        # --------------------------------------------------
        # Root Node
        # --------------------------------------------------

        self.root_node_line_edit = qt.QtWidgets.QLineEdit()

        self.load_root_btn = qt.QtWidgets.QPushButton(
            "Load"
        )

        self.load_root_btn.clicked.connect(
            self.on_load_root_clicked
        )

        root_layout = qt.QtWidgets.QHBoxLayout()
        root_layout.addWidget(
            qt.QtWidgets.QLabel("Root Node")
        )
        root_layout.addWidget(self.root_node_line_edit)
        root_layout.addWidget(self.load_root_btn)

        # --------------------------------------------------
        # Mirror Direction
        # --------------------------------------------------

        self.left_to_right_radio = qt.QtWidgets.QRadioButton(
            "Left to Right"
        )

        self.right_to_left_radio = qt.QtWidgets.QRadioButton(
            "Right to Left"
        )

        self.direction_group = qt.QtWidgets.QButtonGroup(self)

        self.direction_group.addButton(
            self.left_to_right_radio
        )
        self.direction_group.addButton(
            self.right_to_left_radio
        )

        self.left_to_right_radio.setChecked(True)

        direction_layout = qt.QtWidgets.QHBoxLayout()

        direction_layout.addWidget(
            qt.QtWidgets.QLabel("Direction")
        )
        direction_layout.addWidget(
            self.left_to_right_radio
        )
        direction_layout.addWidget(
            self.right_to_left_radio
        )
        direction_layout.addStretch()

        # --------------------------------------------------
        # Mirror Settings
        # --------------------------------------------------

        self.behavior_checkbox = qt.QtWidgets.QCheckBox(
            "Behavior"
        )
        self.behavior_checkbox.setChecked(True)

        self.primary_axis = gui_widget.EnumRadioButtons(
            XYZ, XYZ.X
        )

        primary_axis_layout = qt.QtWidgets.QHBoxLayout()

        primary_axis_layout.addWidget(
            qt.QtWidgets.QLabel("Primary Axis")
        )
        primary_axis_layout.addWidget(self.primary_axis)
        primary_axis_layout.addStretch()

        primary_axis_widget = qt.QtWidgets.QWidget()
        primary_axis_widget.setLayout(primary_axis_layout)
        primary_axis_widget.setEnabled(False)

        self.behavior_checkbox.toggled.connect(
            lambda checked: primary_axis_widget.setEnabled(
                not checked
            )
        )

        # --------------------------------------------------
        # Mirror Offsets
        # --------------------------------------------------

        offset_group = qt.QtWidgets.QGroupBox(
            "Control Offsets"
        )

        offset_layout = qt.QtWidgets.QVBoxLayout(
            offset_group
        )

        self.mirror_offsets_btn = qt.QtWidgets.QPushButton(
            "Mirror All Offsets"
        )

        self.mirror_offsets_btn.clicked.connect(
            self.on_mirror_offsets_clicked
        )

        offset_layout.addWidget(self.mirror_offsets_btn)

        # --------------------------------------------------
        # Mirror Keys
        # --------------------------------------------------

        keys_group = qt.QtWidgets.QGroupBox(
            "SDK Keys"
        )

        keys_layout = qt.QtWidgets.QVBoxLayout(
            keys_group
        )

        self.mirror_keys_btn = qt.QtWidgets.QPushButton(
            "Mirror All Keys"
        )

        self.mirror_keys_btn.clicked.connect(
            self.on_mirror_keys_clicked
        )

        keys_layout.addWidget(self.mirror_keys_btn)

        # --------------------------------------------------
        # Main Layout
        # --------------------------------------------------

        main_layout.addLayout(root_layout)
        main_layout.addLayout(direction_layout)
        main_layout.addWidget(self.behavior_checkbox)
        main_layout.addWidget(primary_axis_widget)
        main_layout.addWidget(offset_group)
        main_layout.addWidget(keys_group)
        main_layout.addStretch()

    def on_load_root_clicked(self):

        selected = cmds.ls(
            selection=True,
            long=True,
            transforms=True,
        ) or []

        if len(selected) != 1:
            cmds.warning("Select one root node.")
            return

        self.root_node_line_edit.setText(selected[0])

    def _get_root_node(self):

        root = self.root_node_line_edit.text().strip()

        if not root:
            raise ValueError("Load a root node.")

        nodes = cmds.ls(
            root,
            long=True,
            transforms=True,
        ) or []

        if len(nodes) != 1:
            raise ValueError(f"Invalid root node: {root}")

        return nodes[0]

    def _get_mirror_settings(self):

        return {
            "root": self._get_root_node(),
            "behavior": self.behavior_checkbox.isChecked(),
            "primary_axis": self.primary_axis.value(),
            "left_to_right": self.left_to_right_radio.isChecked(),
        }

    def on_mirror_offsets_clicked(self):

        mirror_sdk.mirror_sdk_offsets(
            **self._get_mirror_settings()
        )

    def on_mirror_keys_clicked(self):

        mirror_sdk.mirror_sdk_keys(
            **self._get_mirror_settings()
        )


class _EditKeysWidget(qt.QtWidgets.QWidget):
    def __init__(
        self,
        sdk_ctrl_widget,
        load_sdk_ctrl_btn,
        parent=None
    ):
        super().__init__(parent)

        self.sdk_ctrl_widget = sdk_ctrl_widget

        main_layout = qt.QtWidgets.QGridLayout(self)

        # Driven Attribute
        self.sdk_ctrl_attr_widget = _SdkControlAttrWidget()

        # Driver Nodes
        self.driver_widget = _DriversListWidget(
            self.sdk_ctrl_widget,
            self.sdk_ctrl_attr_widget,
            load_sdk_ctrl_btn
        )

        # SDK Keys
        self.keys_widget = _SdkKeysWidget(
            self.driver_widget
        )

        self.driver_widget.list_widget.itemSelectionChanged.connect(
            self.keys_widget.load
        )

        self.sdk_ctrl_attr_widget.button_group.buttonClicked.connect(
            self.refresh
        )

        # Buttons
        self.key_btn = qt.QtWidgets.QPushButton("Key")

        self.key_btn.clicked.connect(
            gui_widget.UndoCallback(self.on_key_clicked)
        )

        button_layout = qt.QtWidgets.QHBoxLayout()
        button_layout.addWidget(self.key_btn)

        # Main Layout
        main_layout.addWidget(
            self.sdk_ctrl_attr_widget,
            0, 0, 1, 2
        )

        main_layout.addWidget(
            self.driver_widget,
            1, 0
        )

        main_layout.addWidget(
            self.keys_widget,
            1, 1
        )

        main_layout.addLayout(
            button_layout,
            2, 0, 1, 2
        )

    def refresh(self, *_):
        self.driver_widget.load()
        self.keys_widget.load()

    def on_mirror_clicked(self):
        mirror_sdk.mirror_driven_sdk(
            self.sdk_ctrl_widget.driven_node(),
            behavior=self.behavior_checkbox.isChecked()
        )

    def on_key_clicked(self):
        if not self.driver_widget.list_widget.selectedItems():
            raise ValueError("Select a driver.")

        sdk_node = cm.O(
            self.driver_widget.get_sdk_node_from_selected_driver_node()
        )

        sdk_ctrl = self.sdk_ctrl_widget.get_sdk_ctrl()

        attr_widget = self.sdk_ctrl_attr_widget

        is_t = attr_widget.translate_is_checked()
        is_r = attr_widget.rotate_is_checked()
        is_s = attr_widget.scale_is_checked()

        key_t_value = cmds.getAttr(
            self.driver_widget.list_widget.selectedItems()[0].text()
        )

        sdk_ctrl_mat = sdk_ctrl.plug("matrix").get()
        sdk_ctrl_dst_mat = sdk_ctrl.dst.plug("matrix").get()

        offset_space_mat = sdk_ctrl_mat * sdk_ctrl_dst_mat

        if is_t:
            driven_attr = sdk_ctrl.t
            init_value = (0, 0, 0)
            key_vec = offset_space_mat.asT()

        elif is_r:
            driven_attr = sdk_ctrl.r
            init_value = (0, 0, 0)
            key_vec = offset_space_mat.asD()

        elif is_s:
            driven_attr = sdk_ctrl.s
            init_value = (1, 1, 1)
            key_vec = offset_space_mat.asS()

        insert_sdk_key(
            sdk_node,
            key_t_value,
            key_vec
        )

        driven_attr.set(init_value)

        self.keys_widget.load()


#------------------------------------------------------------------------------
# SDK Control (左上)
#------------------------------------------------------------------------------
class _SdkControlWidget(qt.QtWidgets.QWidget):
    """Keys配列"""


    def __init__(self, parent=None):
        super(_SdkControlWidget, self).__init__(parent)

        # driven node layout


        layout = qt.QtWidgets.QVBoxLayout(self)
        title = qt.QtWidgets.QLabel("SDK Control")
        
        self.driven_node_line_edit = qt.QtWidgets.QLineEdit()

        layout.addWidget(title)
        layout.addWidget(self.driven_node_line_edit)

    def load(self):
        self.driven_node_line_edit.setText(cmds.ls(selection=True)[0])

    def driven_node(self):
        return cm.O(self.driven_node_line_edit.text() + "_dst")


    def get_sdk_ctrl(self):
        return control.Control(self.driven_node_line_edit.text())


#------------------------------------------------------------------------------
# SDK Control Attribute (右上)
#------------------------------------------------------------------------------
class _SdkControlAttrWidget(qt.QtWidgets.QWidget):
    def __init__(self, parent=None):
        super(_SdkControlAttrWidget, self).__init__(parent)

        layout = qt.QtWidgets.QVBoxLayout(self)
        title = qt.QtWidgets.QLabel("SDK Control Attribute")

        button_layout = qt.QtWidgets.QHBoxLayout()
        button_widget = qt.QtWidgets.QWidget()
        button_widget.setLayout(button_layout)

        layout.addWidget(title)
        layout.addWidget(button_widget)

        self.button_group = qt.QtWidgets.QButtonGroup()

        for i, name in enumerate(("Translate", "Rotate", "Scale")):
            btn = qt.QtWidgets.QRadioButton(name)
            self.button_group.addButton(btn, i)
            button_layout.addWidget(btn)

        self.button_group.button(0).setChecked(True)


    def translate_is_checked(self):
        return self.button_group.checkedId() == 0

    
    def rotate_is_checked(self):
        return self.button_group.checkedId() == 1

    def scale_is_checked(self):
        return self.button_group.checkedId() == 2


#------------------------------------------------------------------------------
# SDK nodes (左下)
#------------------------------------------------------------------------------
class _DriversListWidget(qt.QtWidgets.QWidget):
    def __init__(
        self,
        sdk_ctrl_widget: _SdkControlWidget,
        sdk_ctrl_attr_widget: _SdkControlAttrWidget,
        load_sdk_ctrl_button,
        parent=None
    ):
        super(_DriversListWidget, self).__init__(parent)

        self.sdk_ctrl_widget = sdk_ctrl_widget
        self.sdk_ctrl_attr_widget = sdk_ctrl_attr_widget
        layout = qt.QtWidgets.QVBoxLayout(self)

        title = qt.QtWidgets.QLabel("Driver Nodes")

        self.list_widget = qt.QtWidgets.QListWidget()
        layout.addWidget(title)
        layout.addWidget(self.list_widget)
        load_sdk_ctrl_button.clicked.connect(self.load)

    def load(self):
        self.list_widget.clear()

        sdk_ctrl_name = (
            self.sdk_ctrl_widget.driven_node_line_edit.text().strip()
        )

        if not sdk_ctrl_name:
            return

        driven_name = sdk_ctrl_name + "_dst"

        if not cmds.objExists(driven_name):
            return

        t = self.sdk_ctrl_attr_widget.translate_is_checked()
        r = self.sdk_ctrl_attr_widget.rotate_is_checked()
        s = self.sdk_ctrl_attr_widget.scale_is_checked()

        sdk_nodes = sdk.get_sdk_nodes(
            cm.O(driven_name),
            t, r, s
        ) or []

        driver_nodes = []

        for sdk_node in sdk_nodes:
            connections = cmds.listConnections(
                sdk_node + ".inputT",
                source=True,
                destination=False,
                plugs=True,
                skipConversionNodes=True
            ) or []

            if connections:
                driver_nodes.append(connections[0])

        self.list_widget.addItems(driver_nodes)


    def get_sdk_node_from_selected_driver_node(self):
        driver_attr = self.list_widget.selectedItems()[0].text()
        t = self.sdk_ctrl_attr_widget.translate_is_checked()
        r = self.sdk_ctrl_attr_widget.rotate_is_checked()
        s = self.sdk_ctrl_attr_widget.scale_is_checked()
        sdk_nodes = sdk.get_sdk_nodes(cm.O(self.sdk_ctrl_widget.driven_node()), t, r, s) or []
        for sdk_node in sdk_nodes:
            attr = cmds.listConnections(
                sdk_node + ".inputT",
                s=True,
                d=False,
                plugs=True,
                skipConversionNodes=True
            )[0]
            if driver_attr == attr:
                return sdk_node


class _SdkKeysWidget(qt.QtWidgets.QWidget):
    """SDKノードのキー一覧を表示する。"""

    def __init__(self, driver_widget, parent=None):
        super().__init__(parent)

        self.driver_widget = driver_widget

        layout = qt.QtWidgets.QVBoxLayout(self)

        title = qt.QtWidgets.QLabel("SDK Keys")
        layout.addWidget(title)

        self.table = qt.QtWidgets.QTableWidget()
        self.table.setSelectionBehavior(
            qt.QtWidgets.QAbstractItemView.SelectRows
        )
        self.table.setSelectionMode(
            qt.QtWidgets.QAbstractItemView.SingleSelection
        )
        self.table.setColumnCount(2)
        self.table.setHorizontalHeaderLabels([
            "Key T", "Key Vector"
        ])

        self.table.setEditTriggers(
            qt.QtWidgets.QAbstractItemView.NoEditTriggers
        )

        self.table.verticalHeader().setVisible(False)
        self.table.horizontalHeader().setStretchLastSection(True)

        layout.addWidget(self.table)
        self.remove_btn = qt.QtWidgets.QPushButton("Remove Key")
        layout.addWidget(self.remove_btn)

        self.remove_btn.clicked.connect(
            gui_widget.UndoCallback(self.remove_selected_key)
        )
    def load(self):
        """選択中のSDKノードからキーを取得して表示する。"""
        self.table.setRowCount(0)

        if not self.driver_widget.list_widget.selectedItems():
            return

        sdk_node = self.driver_widget.get_sdk_node_from_selected_driver_node()

        if sdk_node is None:
            return

        sdk_node = cm.O(sdk_node)
        keys = sdk_node.plug("keys").elements()

        self.table.setRowCount(len(keys))

        for i, key in enumerate(keys):
            key_t = cmds.getAttr(key.child(0))
            key_vec = cmds.getAttr(key.child(1))[0]

            key_t_text = "0" if abs(key_t) < 1e-8 else f"{key_t:g}"
            key_vec_text = ", ".join(
                "0" if abs(value) < 1e-8 else f"{value:g}"
                for value in key_vec
            )

            self.table.setItem(
                i, 0,
                qt.QtWidgets.QTableWidgetItem(key_t_text)
            )
            self.table.setItem(
                i, 1,
                qt.QtWidgets.QTableWidgetItem(key_vec_text)
            )
    def remove_selected_key(self):
        """選択されたSDKキーを削除する。"""
        selected_items = self.table.selectedItems()

        if not selected_items:
            return

        row = selected_items[0].row()

        sdk_node = self.driver_widget.get_sdk_node_from_selected_driver_node()

        if sdk_node is None:
            return

        sdk_node = cm.O(sdk_node)

        # 削除対象以外のキーを取得
        keys = []

        for i, key in enumerate(sdk_node.plug("keys").elements()):
            if i == row:
                continue

            key_t = cmds.getAttr(key.child(0))
            key_vec = cmds.getAttr(key.child(1))[0]

            keys.append((key_t, key_vec))

        # 既存キーを削除
        indices = cmds.getAttr(
            f"{sdk_node.name()}.keys",
            multiIndices=True
        ) or []

        for i in reversed(indices):
            cmds.removeMultiInstance(
                f"{sdk_node.name()}.keys[{i}]",
                b=True
            )

        # 残ったキーを再登録
        for i, (key_t, key_vec) in enumerate(keys):
            sdk.set_key_value(sdk_node, i, key_t, key_vec)

        self.load()


def insert_sdk_key(sdk_node, driver_value, key_vector):
    """driver_valueに応じた位置へSDKキーを挿入する。"""
    if abs(driver_value) < 1e-8:
        driver_value = 0.0
    sdk_node = cm.O(sdk_node)
    # 既存キーを取得
    keys = []
    for key in sdk_node.plug("keys").elements():
        key_t = cmds.getAttr(key.child(0))
        key_vec = cmds.getAttr(key.child(1))[0]
        keys.append((key_t, key_vec))

    # 同じdriver_valueが存在する場合は更新
    # 最も近いkeyTを探す
    tolerance = 0.1

    nearest_index = None
    nearest_distance = float("inf")

    for i, (key_t, _) in enumerate(keys):
        distance = abs(key_t - driver_value)

        if distance < nearest_distance:
            nearest_index = i
            nearest_distance = distance

    if nearest_index is not None and nearest_distance <= tolerance:
        # 既存のkeyTを維持してkeyVectorだけ更新
        key_t, _ = keys[nearest_index]
        keys[nearest_index] = (key_t, key_vector)
    else:
        # 許容範囲内にキーがなければ追加
        keys.append((driver_value, key_vector))

    # keyTの昇順にソート
    keys.sort(key=lambda key: key[0])

    # 既存キーを削除
    indices = cmds.getAttr(
        f"{sdk_node.name()}.keys",
        multiIndices=True
    ) or []

    for i in reversed(indices):
        cmds.removeMultiInstance(
            f"{sdk_node.name()}.keys[{i}]",
            b=True
        )

    # キーを再登録
    for i, (key_t, key_vec) in enumerate(keys):
        sdk.set_key_value(sdk_node, i, key_t, key_vec)


class _AddSdkWidget(qt.QtWidgets.QWidget):
    def __init__(self, sdk_ctrl_widget, parent=None):
        super().__init__(parent)

        self.sdk_ctrl_widget = sdk_ctrl_widget

        form_layout = qt.QtWidgets.QFormLayout(self)

        # Driver Node
        self.driver_node_line_edit = qt.QtWidgets.QLineEdit()

        set_driver_btn = qt.QtWidgets.QPushButton("Set Driver")
        set_driver_btn.clicked.connect(self.on_set_driver_clicked)

        driver_layout = qt.QtWidgets.QHBoxLayout()
        driver_layout.addWidget(self.driver_node_line_edit)
        driver_layout.addWidget(set_driver_btn)

        form_layout.addRow("Driver Node", driver_layout)

        # Driver Type
        self.driver_type_combo = qt.QtWidgets.QComboBox()
        self.driver_type_combo.addItems([
            "One Axis Rot",
            "Three Axis Rot",
            "Position"
        ])
        form_layout.addRow(
            "Driver Type",
            self.driver_type_combo
        )

        # Driver Axis
        self.driver_axis = gui_widget.EnumRadioButtons(XYZ, XYZ.Y)
        form_layout.addRow(
            "Driver Axis",
            self.driver_axis
        )

        # Twist Axis
        self.twist_axis = gui_widget.EnumRadioButtons(XYZ, XYZ.X)
        form_layout.addRow("Twist Axis", self.twist_axis)

        # Driven Attribute
        self.btn_t = qt.QtWidgets.QCheckBox("Translate")
        self.btn_r = qt.QtWidgets.QCheckBox("Rotate")
        self.btn_s = qt.QtWidgets.QCheckBox("Scale")

        driven_layout = qt.QtWidgets.QHBoxLayout()
        driven_layout.addWidget(self.btn_t)
        driven_layout.addWidget(self.btn_r)
        driven_layout.addWidget(self.btn_s)

        form_layout.addRow(
            "Driven Attribute",
            driven_layout
        )
        self.add_both_sides = qt.QtWidgets.QCheckBox()
        self.add_both_sides.setChecked(True)
        form_layout.addRow("Add SDK To Both Sides", self.add_both_sides)

        # Add SDK
        self.add_button = qt.QtWidgets.QPushButton("Add SDK")

        self.add_button.clicked.connect(
            gui_widget.UndoCallback(self.on_add_clicked)
        )

        form_layout.addRow(self.add_button)

    def on_set_driver_clicked(self):
        selection = cmds.ls(selection=True) or []

        if len(selection) != 1:
            raise ValueError("Select one driver node.")

        self.driver_node_line_edit.setText(selection[0])

    def on_add_clicked(self):
        # Existing SDK Control
        sdk_ctrl_name = (
            self.sdk_ctrl_widget.driven_node_line_edit.text().strip()
        )

        if not sdk_ctrl_name or not cmds.objExists(
            sdk_ctrl_name + "_dst"
        ):
            raise ValueError("Load an existing SDK control.")

        sdk_ctrl = self.sdk_ctrl_widget.get_sdk_ctrl()

        # Driver Node
        driver_name = self.driver_node_line_edit.text().strip()

        if not cmds.objExists(driver_name):
            raise ValueError("Select a valid driver node.")

        driver_node = cm.O(driver_name)

        # Driver Type
        driver_types = (
            sdk_settings.DriverType.ONE_AXIS_ROT,
            sdk_settings.DriverType.THREE_AXIS_ROT,
            sdk_settings.DriverType.POSITION
        )

        driver_type = driver_types[
            self.driver_type_combo.currentIndex()
        ]

        # Driven Attribute
        driven_t = self.btn_t.isChecked()
        driven_r = self.btn_r.isChecked()
        driven_s = self.btn_s.isChecked()

        if not any((driven_t, driven_r, driven_s)):
            raise ValueError("Select at least one driven attribute.")

        sdk_node.add(
            driver_node=driver_node,
            driven_node=sdk_ctrl.dst,
            driver_type=driver_type,
            driver_rot_axis=self.driver_axis.value(),
            driver_twist_axis=self.twist_axis.value(),
            t=driven_t,
            r=driven_r,
            s=driven_s
        )
        if self.add_both_sides.isChecked():
            opp_driver_name = naming.swap_side(driver_name)
            opp_dst_name = naming.swap_side(sdk_ctrl.dst.name())
            sdk_node.add(
                driver_node=cm.O(opp_driver_name),
                driven_node=cm.O(opp_dst_name),
                driver_type=driver_type,
                driver_rot_axis=self.driver_axis.value(),
                driver_twist_axis=self.twist_axis.value(),
                t=driven_t,
                r=driven_r,
                s=driven_s
            )
