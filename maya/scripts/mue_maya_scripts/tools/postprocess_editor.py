import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from ..rigutils.sdk import mirror
from ..gui import maya_window, qt
from ..gui import widget as gui_widget
from ..rigutils.sdk import main as sdk


        
def show():
    main_window = _MainWindow(parent=maya_window.get())
    main_window.show()


class _MainWindow(qt.QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(_MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Postprocess Editor")
        self.resize(800, 800)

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

        self.load_driven_btn = qt.QtWidgets.QPushButton("Load Driven")
        btn_layout.addWidget(self.load_driven_btn)

        self.load_btn = qt.QtWidgets.QPushButton("Load Keys")
        btn_layout.addWidget(self.load_btn)

                        
        self.key_btn = qt.QtWidgets.QPushButton("Key")
        btn_layout.addWidget(self.key_btn)

        self.behavior_checkbox = qt.QtWidgets.QCheckBox("Behavior")
        self.behavior_checkbox.setChecked(True)
        btn_layout.addWidget(self.behavior_checkbox)

        self.mirror_btn = qt.QtWidgets.QPushButton("Mirror SDK")
        btn_layout.addWidget(self.mirror_btn)
        ###################################################################
        # driven
        ###################################################################

        driver_label = qt.QtWidgets.QLabel("Driven")
        driver_label.setFixedHeight(20)
        driver_label.setStyleSheet("""
        QLabel {
            background: rgb(95, 95, 95);
            color: rgb(230, 230, 230);
            font-weight: bold;
            padding-left: 6px;
        }
        """)
        # driven node layout
        # load ボタンを渡してクラス内で更新処理を書く
        driven_node_widget = _DrivenNodeWidget(self.load_driven_btn)
        driven_node_widget.setFixedWidth(300)
        # driven attribute layout
        driven_attr_widget = _DrivenAttributeWidget()

        self.mirror_btn.clicked.connect(
            gui_widget.UndoCallback(
                lambda: mirror.mirror_driven_sdk(
                driven_node_widget.driven_node(),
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
        driver_widget = _DriversListWidget(driven_node_widget, driven_attr_widget, self.load_driven_btn)
        driver_widget.setFixedWidth(300)

        keys = _KeysWidget(driver_widget, self.load_btn, self.key_btn)

        #----------------------------------------------------------------------
        # combine
        #----------------------------------------------------------------------
        main_layout.addWidget(driver_label, 0, 0, 1, 2)
        main_layout.addWidget(driven_node_widget, 1, 0)
        main_layout.addWidget(driven_attr_widget, 1, 1)
        main_layout.addWidget(driven_label, 2, 0, 1, 2)
        main_layout.addWidget(driver_widget, 3, 0)
        main_layout.addWidget(keys, 3, 1)
        main_layout.addWidget(btn_widget, 4, 0, 1, 2)


#------------------------------------------------------------------------------
# Driven node (左上)
#------------------------------------------------------------------------------
class _DrivenNodeWidget(qt.QtWidgets.QWidget):
    """Keys配列"""


    def __init__(self, load_button, parent=None):
        super(_DrivenNodeWidget, self).__init__(parent)

        # driven node layout


        layout = qt.QtWidgets.QVBoxLayout(self)
        title = qt.QtWidgets.QLabel("Driven Node")
        
        self.driven_node_line_edit = qt.QtWidgets.QLineEdit()

        layout.addWidget(title)
        layout.addWidget(self.driven_node_line_edit)

        load_button.clicked.connect(self.load)

    def load(self):
        self.driven_node_line_edit.setText(cmds.ls(selection=True)[0])

    def driven_node(self):
        return self.driven_node_line_edit.text()


#------------------------------------------------------------------------------
# Driven attribute (右上)
#------------------------------------------------------------------------------
class _DrivenAttributeWidget(qt.QtWidgets.QWidget):
    def __init__(self, parent=None):
        super(_DrivenAttributeWidget, self).__init__(parent)

        layout = qt.QtWidgets.QVBoxLayout(self)
        title = qt.QtWidgets.QLabel("Driven Attribute")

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
        driven_node_widget: _DrivenNodeWidget,
        driven_attr_widget: _DrivenAttributeWidget,
        load_driven_button,
        parent=None
    ):
        super(_DriversListWidget, self).__init__(parent)

        self.driven_node_widget = driven_node_widget
        self.driven_attr_widget = driven_attr_widget
        layout = qt.QtWidgets.QVBoxLayout(self)

        title = qt.QtWidgets.QLabel("Driver Nodes")
        
        self.list_widget = qt.QtWidgets.QListWidget()
        self.list_widget.itemClicked.connect(self.select_node)
        layout.addWidget(title)
        layout.addWidget(self.list_widget)
        load_driven_button.clicked.connect(self.load)

    def load(self):
        t = self.driven_attr_widget.translate_is_checked()
        r = self.driven_attr_widget.rotate_is_checked()
        s = self.driven_attr_widget.scale_is_checked()
        sdk_nodes = sdk.get_sdk_nodes(cm.O(self.driven_node_widget.driven_node()), t, r, s)
        driver_nodes = [
            cmds.listConnections(
                sdk_node + ".inputT",
                s=True,
                d=False,
                plugs=True,
                skipConversionNodes=True)[0]
            for sdk_node in sdk_nodes]
            
        self.list_widget.clear()
        self.list_widget.addItems(driver_nodes)


    def get_sdk_node_from_selected_driver_node(self):
        driver_attr = self.list_widget.selectedItems()[0].text()
        t = self.driven_attr_widget.translate_is_checked()
        r = self.driven_attr_widget.rotate_is_checked()
        s = self.driven_attr_widget.scale_is_checked()
        sdk_nodes = sdk.get_sdk_nodes(cm.O(self.driven_node_widget.driven_node()), t, r, s)
        for sdk_node in sdk_nodes:
            attr = cmds.listConnections(
                sdk_node + ".inputT",
                s=True,
                d=False,
                plugs=True,
                skipConversionNodes=True)[0]
            if driver_attr == attr:
                return sdk_node
    
    def select_node(self):
        driver_attr = self.list_widget.selectedItems()[0].text()
        node_name = driver_attr.split(".")[0]
        cmds.select(node_name)


#------------------------------------------------------------------------------
# 右下に表示される keys のうち、一つ分の key
#------------------------------------------------------------------------------
class KeyWidget(qt.QtWidgets.QFrame):
    """Key1つ分"""
    def __init__(self, index=0, parent=None):
        super().__init__(parent)

        self.setFrameShape(qt.QtWidgets.QFrame.Box)

        layout = qt.QtWidgets.QFormLayout(self)

        self.label_index = qt.QtWidgets.QLabel(f"Keys[{index}]")
        font = self.label_index.font()
        font.setBold(True)
        self.label_index.setFont(font)
        layout.addRow(self.label_index)

        self.spin_t = qt.QtWidgets.QDoubleSpinBox()
        self.spin_t.setSingleStep(0.1)
        self.spin_t.setRange(-180, 180)


        layout.addRow("Key T", self.spin_t)

        # Key Vector
        vector_layout = qt.QtWidgets.QHBoxLayout()

        self.spin_x = qt.QtWidgets.QDoubleSpinBox()
        self.spin_x.setRange(-999, 999)
        self.spin_x.setSingleStep(0.1)

        self.spin_y = qt.QtWidgets.QDoubleSpinBox()
        self.spin_y.setRange(-999, 999)
        self.spin_y.setSingleStep(0.1)

        self.spin_z = qt.QtWidgets.QDoubleSpinBox()
        self.spin_z.setRange(-999, 999)
        self.spin_z.setSingleStep(0.1)

        for spin in (self.spin_x, self.spin_y, self.spin_z):
            spin.setDecimals(3)
            vector_layout.addWidget(spin)

        layout.addRow("Key Vector", vector_layout)


    def setIndex(self, index):
        self.label_index.setText(f"Keys[{index}]")

    def setKeyT(self, value):
        self.spin_t.setValue(value)

    def setKeyVector(self, vx, vy, vz):
        self.spin_x.setValue(vx)
        self.spin_y.setValue(vy)
        self.spin_z.setValue(vz)

    def keyT(self):
        return self.spin_t.value()

    def keyVector(self):
        return (
            self.spin_x.value(),
            self.spin_y.value(),
            self.spin_z.value(),
        )


#------------------------------------------------------------------------------
# 右下
#------------------------------------------------------------------------------
class _KeysWidget(qt.QtWidgets.QWidget):
    """Keys配列。右上"""

    def __init__(self, drivers_list_widget: _DriversListWidget, load_keys_button, key_button, parent=None):
        super(_KeysWidget, self).__init__(parent)

        self.keys_list = []
        self.sdk_node_list_widget = drivers_list_widget

        layout = qt.QtWidgets.QVBoxLayout(self)
        title = qt.QtWidgets.QLabel("Keys")
        layout.addWidget(title)

        ###############################################################
        # button layout
        ###############################################################
        button_layout = qt.QtWidgets.QHBoxLayout(self)
        self.btn_add = qt.QtWidgets.QPushButton("Add Key")
        button_layout.addWidget(self.btn_add)
        self.btn_add.clicked.connect(self.on_add_key_clicked)

        self.btn_sort = qt.QtWidgets.QPushButton("Sort Keys")
        button_layout.addWidget(self.btn_sort)
        self.btn_sort.clicked.connect(self.on_sort_keys_clicked)

        self.btn_delete = qt.QtWidgets.QPushButton("Delete Last Key")
        button_layout.addWidget(self.btn_delete)
        self.btn_delete.clicked.connect(self.removeItem)

        layout.addLayout(button_layout)

        ###############################################################
        # keys layout
        ###############################################################
        scroll = qt.QtWidgets.QScrollArea()
        scroll.setWidgetResizable(True)
        scroll.setFrameShape(qt.QtWidgets.QFrame.Box)
    
        self.items_layout = qt.QtWidgets.QVBoxLayout()
        widget = qt.QtWidgets.QWidget()
        widget.setLayout(self.items_layout)
        scroll.setWidget(widget)

        layout.addWidget(scroll)
        
        load_keys_button.clicked.connect(self.on_load_keys_clicked)
        key_button.clicked.connect(self.on_key_clicked)

    def on_add_key_clicked(self):

        key = KeyWidget(len(self.keys_list))
        self.keys_list.append(key)
        self.items_layout.addWidget(key)
        self.updateIndices()


    def on_load_keys_clicked(self):
        self.keys_list.clear()
        _clear_layout(self.items_layout)
        sdk_node = cm.O(self.sdk_node_list_widget.get_sdk_node_from_selected_driver_node())

        sdk_plug = sdk_node.plug("keys")
        for i, key_ in enumerate(sdk_plug.elements()):
            key_t = cmds.getAttr(key_.child(0))
            key_value = cmds.getAttr(key_.child(1))[0]
            key = KeyWidget(i)
            key.setKeyT(key_t)
            key.setKeyVector(key_value[0], key_value[1], key_value[2])
            self.keys_list.append(key)
            self.items_layout.addWidget(key)
            self.updateIndices()


    def on_key_clicked(self):
        sdk_node = cm.O(self.sdk_node_list_widget.get_sdk_node_from_selected_driver_node())
        indices = cmds.getAttr(f"{sdk_node.name()}.keys", multiIndices=True) or []
        for i in reversed(indices):
            cmds.removeMultiInstance(f"{sdk_node.name()}.keys[{i}]", b=True)
        for i, key in enumerate(self.keys_list):
            key_t_value = key.keyT()
            key_vec = key.keyVector()   
            sdk.set_key_value(sdk_node, i, key_t_value, key_vec)
            
            
    def on_sort_keys_clicked(self):
        self.keys_list.sort(key=lambda k: k.keyT())
        for key in self.keys_list:
            self.items_layout.addWidget(key)
            self.updateIndices()


    def removeItem(self):
        widget = self.keys_list.pop()
        self.items_layout.removeWidget(widget)
        widget.deleteLater()
        self.updateIndices()


    def updateIndices(self):
        for i, item in enumerate(self.keys_list):
            item.setIndex(i)


def _clear_layout(layout):
    while layout.count():
        item = layout.takeAt(0)

        widget = item.widget()
        if widget is not None:
            widget.deleteLater()