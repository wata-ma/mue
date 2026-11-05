import maya.cmds as cmds

from ..dependencies import cymel as cm

from .. import control
from ..rigutils.sdk import mirror
from ..gui import maya_window, qt
from ..gui import widget as gui_widget
from ..rigutils.sdk import main as sdk
from ..rigutils.sdk import settings as sdk_settings
from ..postprocess.auxnode import sdk_node


        
def show():
    main_window = _MainWindow(parent=maya_window.get())
    main_window.show()


class _MainWindow(qt.QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(_MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE SDK Editor")
        self.resize(800, 900)

        main_tabs = qt.QtWidgets.QTabWidget()
        self.setCentralWidget(main_tabs)

        sdk_editor_widget = _MainWidget()
        main_tabs.addTab(sdk_editor_widget, "SDK Editor")


class _MainWidget(qt.QtWidgets.QWidget):

    def __init__(self, parent=None, *args, **kwargs):
        super(_MainWidget, self).__init__(parent, *args, **kwargs)
        main_layout = qt.QtWidgets.QGridLayout(self)

        btn_layout = qt.QtWidgets.QHBoxLayout()
        btn_widget = qt.QtWidgets.QWidget()
        btn_widget.setLayout(btn_layout)

        self.load_sdk_ctrl_btn = qt.QtWidgets.QPushButton("Load SDK Ctrl")
        btn_layout.addWidget(self.load_sdk_ctrl_btn)
                        
        self.key_btn = qt.QtWidgets.QPushButton("Key")
        btn_layout.addWidget(self.key_btn)
        self.key_btn.clicked.connect(self.on_key_clicked)

        self.behavior_checkbox = qt.QtWidgets.QCheckBox("Behavior")
        self.behavior_checkbox.setChecked(True)
        btn_layout.addWidget(self.behavior_checkbox)

        self.mirror_btn = qt.QtWidgets.QPushButton("Mirror SDK")
        btn_layout.addWidget(self.mirror_btn)
        ###################################################################
        # driven
        ###################################################################

        driver_label = qt.QtWidgets.QLabel("SDK Control")
        driver_label.setFixedHeight(20)
        driver_label.setStyleSheet("""
        QLabel {
            background: rgb(95, 95, 95);
            color: rgb(230, 230, 230);
            font-weight: bold;
            padding-left: 6px;
        }
        """)
        # load ボタンを渡してクラス内で更新処理を書く
        load_btn = self.load_sdk_ctrl_btn
        sdk_ctrl_widget = _SdkControlWidget()
        load_btn.clicked.connect(sdk_ctrl_widget.load)
        sdk_ctrl_widget.setFixedWidth(300)
        # driven attribute layout
        sdk_ctrl_attr_widget = _SdkControlAttrWidget()

        self.mirror_btn.clicked.connect(
            gui_widget.UndoCallback(
                lambda: mirror.mirror_driven_sdk(
                sdk_ctrl_widget.driven_node(),
                behavior=self.behavior_checkbox.isChecked()
                )
            )
        )
        #----------------------------------------------------------------------
        # driver
        #----------------------------------------------------------------------
        driven_label = qt.QtWidgets.QLabel("Driver")
        driven_label.setFixedHeight(20)
        driven_label.setStyleSheet("""
        QLabel {
            background: rgb(95, 95, 95);
            color: rgb(230, 230, 230);
            font-weight: bold;
            padding-left: 6px;
        }
        """)
        self.driver_widget = _DriversListWidget(
            sdk_ctrl_widget, sdk_ctrl_attr_widget, self.load_sdk_ctrl_btn
        )
        self.driver_widget.setFixedWidth(300)
        sdk_ctrl_attr_widget.button_group.buttonClicked.connect(
            self.driver_widget.load
        )

        self.add_sdk_widget = _AddSdkNodeWidget(
            sdk_ctrl_widget, sdk_ctrl_attr_widget, self.driver_widget
        )

        self.keys_widget = _SdkKeysWidget(self.driver_widget)
        self.driver_widget.list_widget.itemSelectionChanged.connect(
            self.keys_widget.load
        )

        #----------------------------------------------------------------------
        # combine
        #----------------------------------------------------------------------
        main_layout.addWidget(driver_label, 0, 0, 1, 2)
        main_layout.addWidget(sdk_ctrl_widget, 1, 0)
        main_layout.addWidget(sdk_ctrl_attr_widget, 1, 1)
        main_layout.addWidget(driven_label, 2, 0, 1, 2)
        main_layout.addWidget(self.driver_widget, 3, 0)
        main_layout.addWidget(self.keys_widget, 3, 1)
        main_layout.addWidget(self.add_sdk_widget, 4, 0, 1, 2)
        main_layout.addWidget(btn_widget, 5, 0, 1, 2)


    def on_key_clicked(self):
        sdk_node = cm.O(self.driver_widget.get_sdk_node_from_selected_driver_node())
        sdk_ctrl = self.driver_widget.sdk_ctrl_widget.get_sdk_ctrl()

        attr_widget = self.driver_widget.sdk_ctrl_attr_widget

        is_t = attr_widget.translate_is_checked()
        is_r = attr_widget.rotate_is_checked()
        is_s = attr_widget.scale_is_checked()
        key_t_value = cmds.getAttr(self.driver_widget.list_widget.selectedItems()[0].text())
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

        insert_sdk_key(sdk_node, key_t_value, key_vec)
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


class _AddSdkNodeWidget(qt.QtWidgets.QWidget):
    """既存のSDKコントローラへSDKノードを追加する。"""

    def __init__(self, sdk_ctrl_widget, sdk_ctrl_attr_widget,
                 driver_widget, parent=None):
        super(_AddSdkNodeWidget, self).__init__(parent)
        self.sdk_ctrl_widget = sdk_ctrl_widget
        self.sdk_ctrl_attr_widget = sdk_ctrl_attr_widget
        self.driver_widget = driver_widget

        form_layout = qt.QtWidgets.QFormLayout(self)

        driver_layout = qt.QtWidgets.QHBoxLayout()
        self.driver_node_line_edit = qt.QtWidgets.QLineEdit()
        driver_layout.addWidget(self.driver_node_line_edit)
        set_driver_btn = qt.QtWidgets.QPushButton("Set Driver")
        set_driver_btn.clicked.connect(self.on_set_driver_clicked)
        driver_layout.addWidget(set_driver_btn)
        form_layout.addRow("New Driver Node", driver_layout)

        self.driver_type_combo = qt.QtWidgets.QComboBox()
        self.driver_type_combo.addItems((
            "One Axis", "Three Axis", "Position"
        ))
        form_layout.addRow("Driver Type", self.driver_type_combo)

        self.axis_combo = qt.QtWidgets.QComboBox()
        form_layout.addRow("Driver Axis", self.axis_combo)
        self.driver_type_combo.currentIndexChanged.connect(
            self._update_axes
        )
        self._update_axes()

        add_button = qt.QtWidgets.QPushButton("Add SDK Node")
        add_button.clicked.connect(
            gui_widget.UndoCallback(self.on_add_clicked)
        )
        form_layout.addRow(add_button)

    def _update_axes(self, *_):
        previous = self.axis_combo.currentText()
        self.axis_combo.clear()
        if self.driver_type_combo.currentIndex() == 2:
            self.axis_combo.addItems(("X", "Y", "Z"))
        else:
            self.axis_combo.addItems(("Y", "Z"))
        index = self.axis_combo.findText(previous)
        if index >= 0:
            self.axis_combo.setCurrentIndex(index)

    def on_set_driver_clicked(self):
        selection = cmds.ls(selection=True) or []
        if len(selection) != 1:
            raise ValueError("Select one driver node.")
        sdk_node.validate_driver_node(selection[0])
        self.driver_node_line_edit.setText(selection[0])

    def on_add_clicked(self):
        ctrl_name = self.sdk_ctrl_widget.driven_node_line_edit.text().strip()
        driven_name = ctrl_name + "_dst"
        if not ctrl_name or not cmds.objExists(driven_name):
            raise ValueError("Load an existing SDK control first.")

        driver_name = self.driver_node_line_edit.text().strip()
        sdk_node.validate_driver_node(driver_name)
        driver_type = (
            sdk_settings.DriverType.ONE_AXIS_ROT,
            sdk_settings.DriverType.THREE_AXIS_ROT,
            sdk_settings.DriverType.POSITION,
        )[self.driver_type_combo.currentIndex()]
        driven_attr = (
            "t" if self.sdk_ctrl_attr_widget.translate_is_checked()
            else "r" if self.sdk_ctrl_attr_widget.rotate_is_checked()
            else "s"
        )
        new_sdk = sdk_node.add_sdk_node(
            cm.O(driver_name),
            cm.O(driven_name),
            driver_type,
            self.axis_combo.currentText().lower(),
            driven_attr,
        )

        self.driver_widget.load()
        sources = cmds.listConnections(
            new_sdk.name() + ".inputT",
            source=True,
            destination=False,
            plugs=True,
            skipConversionNodes=True,
        ) or []
        if sources:
            for index in range(self.driver_widget.list_widget.count()):
                item = self.driver_widget.list_widget.item(index)
                if item.text() == sources[0]:
                    self.driver_widget.list_widget.setCurrentItem(item)
                    break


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
        t = self.sdk_ctrl_attr_widget.translate_is_checked()
        r = self.sdk_ctrl_attr_widget.rotate_is_checked()
        s = self.sdk_ctrl_attr_widget.scale_is_checked()
        self.list_widget.clear()
        ctrl_name = self.sdk_ctrl_widget.driven_node_line_edit.text().strip()
        driven_name = ctrl_name + "_dst"
        if not ctrl_name or not cmds.objExists(driven_name):
            return
        sdk_nodes = sdk.get_sdk_nodes(
            cm.O(driven_name), t, r, s
        ) or []
        driver_nodes = []
        for node in sdk_nodes:
            plugs = cmds.listConnections(
                node + ".inputT",
                s=True,
                d=False,
                plugs=True,
                skipConversionNodes=True,
            ) or []
            if plugs:
                driver_nodes.append(plugs[0])
        self.list_widget.addItems(driver_nodes)


    def get_sdk_node_from_selected_driver_node(self):
        driver_attr = self.list_widget.selectedItems()[0].text()
        t = self.sdk_ctrl_attr_widget.translate_is_checked()
        r = self.sdk_ctrl_attr_widget.rotate_is_checked()
        s = self.sdk_ctrl_attr_widget.scale_is_checked()
        sdk_nodes = sdk.get_sdk_nodes(cm.O(self.sdk_ctrl_widget.driven_node()), t, r, s)
        for sdk_node in sdk_nodes:
            attr = cmds.listConnections(
                sdk_node + ".inputT",
                s=True,
                d=False,
                plugs=True,
                skipConversionNodes=True)[0]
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
                f"{value:g}" for value in key_vec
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


