try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import maya.cmds as cmds
import cymel.main as cm
from mue_maya_scripts.rigmodules import ui


def get_sdk_nodes(driven_node, driven_attr_t=False, driven_attr_r=False, driven_attr_s=False):
    if driven_attr_t:
        driven_attr_x = driven_node.tx
        plugin_blend_weighted = "mue_blendWeightedVector"
    elif driven_attr_r:
        driven_attr_x = driven_node.rx
        plugin_blend_weighted = "mue_blendWeightedRotate"
    elif driven_attr_s:
        driven_attr_x = driven_node.sx
        plugin_blend_weighted = "mue_blendWeightedScale"

    src_nodes = cmds.listConnections(driven_attr_x, s=True, d=False) or []
    if not src_nodes:
        return
    if cmds.nodeType(src_nodes[0]) == plugin_blend_weighted:
        return cmds.listConnections(src_nodes[0] + ".inputs", s=True, d=False) or []
    return src_nodes


def _clear_layout(layout):
    while layout.count():
        item = layout.takeAt(0)

        widget = item.widget()
        if widget is not None:
            widget.deleteLater()

##################################################
# DRIVEN
##################################################

class DrivenNodeWidget(QtWidgets.QWidget):
    """Keys配列"""


    def __init__(self, load_button, parent=None):
        super(DrivenNodeWidget, self).__init__(parent)

        # driven node layout


        layout = QtWidgets.QVBoxLayout(self)
        title = QtWidgets.QLabel("Driven Node")
        
        self.driven_node_line_edit = QtWidgets.QLineEdit()

        layout.addWidget(title)
        layout.addWidget(self.driven_node_line_edit)

        load_button.clicked.connect(self.load)

    def load(self):
        self.driven_node_line_edit.setText(cmds.ls(selection=True)[0])



    def driven_node(self):
        return self.driven_node_line_edit.text()

class DrivenAttributeWidget(QtWidgets.QWidget):


    def __init__(self, parent=None):
        super(DrivenAttributeWidget, self).__init__(parent)

        layout = QtWidgets.QVBoxLayout(self)
        title = QtWidgets.QLabel("Driven Attribute")

        button_layout = QtWidgets.QHBoxLayout()
        button_widget = QtWidgets.QWidget()
        button_widget.setLayout(button_layout)

        layout.addWidget(title)
        layout.addWidget(button_widget)

        self.button_group = QtWidgets.QButtonGroup()

        for i, name in enumerate(("Translate", "Rotate", "Scale")):
            btn = QtWidgets.QRadioButton(name)
            self.button_group.addButton(btn, i)
            button_layout.addWidget(btn)

        self.button_group.button(0).setChecked(True)


    def translate_is_checked(self):
        return self.button_group.checkedId() == 0

    
    def rotate_is_checked(self):
        return self.button_group.checkedId() == 1

    def scale_is_checked(self):
        return self.button_group.checkedId() == 2


##################################################
# DRIVER
##################################################


class SDKNodeListWidget(QtWidgets.QWidget):
    """左上"""

    def __init__(
            self,
            driven_node_widget: DrivenNodeWidget,
            driven_attr_widget: DrivenAttributeWidget,
            load_driven_button,
            parent=None):
        super(SDKNodeListWidget, self).__init__(parent)

        self.driven_node_widget = driven_node_widget
        self.driven_attr_widget = driven_attr_widget
        layout = QtWidgets.QVBoxLayout(self)

        title = QtWidgets.QLabel("SDK Nodes")
        
        self.list_widget = QtWidgets.QListWidget()

        layout.addWidget(title)
        layout.addWidget(self.list_widget)
        load_driven_button.clicked.connect(self.load)

    def load(self):
        t = self.driven_attr_widget.translate_is_checked()
        r = self.driven_attr_widget.rotate_is_checked()
        s = self.driven_attr_widget.scale_is_checked()
        sdk_nodes = get_sdk_nodes(cm.O(self.driven_node_widget.driven_node()), t, r, s)
        self.list_widget.clear()
        self.list_widget.addItems(sdk_nodes)
        print("Load SDK Nodes")

    def selected(self):
        return self.list_widget.selectedItems()[0].text()


class KeyWidget(QtWidgets.QFrame):
    """Key1つ分"""
    def __init__(self, index=0, parent=None):
        super().__init__(parent)

        self.setFrameShape(QtWidgets.QFrame.Box)

        layout = QtWidgets.QFormLayout(self)

        self.label_index = QtWidgets.QLabel(f"Keys[{index}]")
        font = self.label_index.font()
        font.setBold(True)
        self.label_index.setFont(font)
        layout.addRow(self.label_index)

        self.spin_t = QtWidgets.QDoubleSpinBox()
        self.spin_t.setRange(-180, 180)


        layout.addRow("Key T", self.spin_t)

        # Key Vector
        vector_layout = QtWidgets.QHBoxLayout()

        self.spin_x = QtWidgets.QDoubleSpinBox()
        self.spin_x.setRange(-999, 999)
        self.spin_y = QtWidgets.QDoubleSpinBox()
        self.spin_y.setRange(-999, 999)
        self.spin_z = QtWidgets.QDoubleSpinBox()
        self.spin_z.setRange(-999, 999)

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

class KeysWidget(QtWidgets.QWidget):
    """Keys配列。右上"""

    def __init__(self, sdk_node_list_widget: SDKNodeListWidget, load_keys_button, key_button, parent=None):
        super(KeysWidget, self).__init__(parent)

        self.items = []
        self.sdk_node_list_widget = sdk_node_list_widget

        layout = QtWidgets.QVBoxLayout(self)
        title = QtWidgets.QLabel("Keys")
        layout.addWidget(title)

        ###############################################################
        # button layout
        ###############################################################
        button_layout = QtWidgets.QHBoxLayout(self)
        self.btn_add = QtWidgets.QPushButton("Add Key")
        button_layout.addWidget(self.btn_add)
        self.btn_add.clicked.connect(self.on_add_key_clicked)

        self.btn_sort = QtWidgets.QPushButton("Sort Keys")
        button_layout.addWidget(self.btn_sort)
        self.btn_sort.clicked.connect(self.on_sort_keys_clicked)

        self.btn_delete = QtWidgets.QPushButton("Delete Last Key")
        button_layout.addWidget(self.btn_delete)
        self.btn_delete.clicked.connect(self.removeItem)

        layout.addLayout(button_layout)

        ###############################################################
        # keys layout
        ###############################################################
        scroll = QtWidgets.QScrollArea()
        scroll.setWidgetResizable(True)
        scroll.setFrameShape(QtWidgets.QFrame.Box)
    
        self.items_layout = QtWidgets.QVBoxLayout()
        widget = QtWidgets.QWidget()
        widget.setLayout(self.items_layout)
        scroll.setWidget(widget)

        layout.addWidget(scroll)
        
        load_keys_button.clicked.connect(self.on_load_keys_clicked)
        key_button.clicked.connect(self.on_key_clicked)

    def on_add_key_clicked(self):

        key = KeyWidget(len(self.items))
        self.items.append(key)
        self.items_layout.addWidget(key)
        self.updateIndices()


    def on_load_keys_clicked(self):
        self.items.clear()
        _clear_layout(self.items_layout)
        sdk_node = cm.O(self.sdk_node_list_widget.selected())
        sdk_plug = sdk_node.keys
        for i, key_ in enumerate(sdk_plug.elements()):
            key_t = cmds.getAttr(key_.child(0))
            key_value = cmds.getAttr(key_.child(1))[0]
            key = KeyWidget(i)
            key.setKeyT(key_t)
            key.setKeyVector(key_value[0], key_value[1], key_value[2])
            self.items.append(key)
            self.items_layout.addWidget(key)
            self.updateIndices()


    def on_key_clicked(self):
        sdk_node = cm.O(self.sdk_node_list_widget.selected())
        sdk_plug = sdk_node.keys
        indices = cmds.getAttr(f"{sdk_node.name()}.keys", multiIndices=True) or []
        for i in reversed(indices):
            cmds.removeMultiInstance(f"{sdk_node.name()}.keys[{i}]", b=True)
        for i, key in enumerate(self.items):
            key_t_value = key.keyT()
            key_vec = key.keyVector()
            sdk_plug[i].get()    # setAttr できるようにするため。
            key = sdk_plug.elements()[i]
            key_t = key.child(0)
            key_t.set(key_t_value)
            cmds.setAttr(key.child(1).name(), *key_vec)

            
    def on_sort_keys_clicked(self):
        self.items.sort(key=lambda k: k.keyT())
        for key in self.items:
            self.items_layout.addWidget(key)
            self.updateIndices()


    def removeItem(self):
        widget = self.items.pop()
        self.items_layout.removeWidget(widget)
        widget.deleteLater()
        self.updateIndices()


    def updateIndices(self):
        for i, item in enumerate(self.items):
            item.setIndex(i)


class MainWindow(QtWidgets.QMainWindow):

    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)

        self.setWindowTitle("MUE Set Driven Key Editor")
        self.resize(800, 400)

        grid_layout = QtWidgets.QGridLayout(self)



        btn_layout = QtWidgets.QHBoxLayout()
        btn_widget = QtWidgets.QWidget()
        btn_widget.setLayout(btn_layout)

        self.load_driven_btn = QtWidgets.QPushButton("Load Driven")
        btn_layout.addWidget(self.load_driven_btn)

        self.load_btn = QtWidgets.QPushButton("Load Keys")
        btn_layout.addWidget(self.load_btn)

                        
        self.key_btn = QtWidgets.QPushButton("Key")
        btn_layout.addWidget(self.key_btn)
        ###################################################################
        # driven
        ###################################################################

        driver_label = QtWidgets.QLabel("Driven")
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
        driven_node_widget = DrivenNodeWidget(self.load_driven_btn)

        
        driven_node_widget.setFixedWidth(300)

        # driven attribute layout
        driven_attr_widget = DrivenAttributeWidget()
        ###################################################################
        # driver
        ###################################################################
        

        driven_label = QtWidgets.QLabel("Driver")
        driven_label.setFixedHeight(20)
        driven_label.setStyleSheet("""
        QLabel {
            background: rgb(95, 95, 95);
            color: rgb(230, 230, 230);
            font-weight: bold;
            padding-left: 6px;
        }
        """)
        driver_widget = SDKNodeListWidget(driven_node_widget, driven_attr_widget, self.load_driven_btn)
        driver_widget.setFixedWidth(300)

        keys = KeysWidget(driver_widget, self.load_btn, self.key_btn)

        ####################################################################
        # combine
        ####################################################################
        central_widget = QtWidgets.QWidget(self)
        central_widget.setLayout(grid_layout)
        self.setCentralWidget(central_widget)

        grid_layout.addWidget(driver_label, 0, 0, 1, 2)
        grid_layout.addWidget(driven_node_widget, 1, 0)
        grid_layout.addWidget(driven_attr_widget, 1, 1)
        grid_layout.addWidget(driven_label, 2, 0, 1, 2)
        grid_layout.addWidget(driver_widget, 3, 0)
        grid_layout.addWidget(keys, 3, 1)
        grid_layout.addWidget(btn_widget, 4, 0, 1, 2)


def show():
    parent=ui.get_maya_main_window()
    window = MainWindow(parent=parent)
    window.show()



class Widget(QtWidgets.QWidget):

    def __init__(self, parent=None, *args, **kwargs):
        super(Widget, self).__init__(parent, *args, **kwargs)
        main_layout = QtWidgets.QGridLayout(self)



        btn_layout = QtWidgets.QHBoxLayout()
        btn_widget = QtWidgets.QWidget()
        btn_widget.setLayout(btn_layout)

        self.load_driven_btn = QtWidgets.QPushButton("Load Driven")
        btn_layout.addWidget(self.load_driven_btn)

        self.load_btn = QtWidgets.QPushButton("Load Keys")
        btn_layout.addWidget(self.load_btn)

                        
        self.key_btn = QtWidgets.QPushButton("Key")
        btn_layout.addWidget(self.key_btn)
        ###################################################################
        # driven
        ###################################################################

        driver_label = QtWidgets.QLabel("Driven")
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
        driven_node_widget = DrivenNodeWidget(self.load_driven_btn)
        driven_node_widget.setFixedWidth(300)
        # driven attribute layout
        driven_attr_widget = DrivenAttributeWidget()
        ###################################################################
        # driver
        ###################################################################
        driven_label = QtWidgets.QLabel("Driver")
        driven_label.setFixedHeight(20)
        driven_label.setStyleSheet("""
        QLabel {
            background: rgb(95, 95, 95);
            color: rgb(230, 230, 230);
            font-weight: bold;
            padding-left: 6px;
        }
        """)
        driver_widget = SDKNodeListWidget(driven_node_widget, driven_attr_widget, self.load_driven_btn)
        driver_widget.setFixedWidth(300)

        keys = KeysWidget(driver_widget, self.load_btn, self.key_btn)

        ####################################################################
        # combine
        ####################################################################
        main_layout.addWidget(driver_label, 0, 0, 1, 2)
        main_layout.addWidget(driven_node_widget, 1, 0)
        main_layout.addWidget(driven_attr_widget, 1, 1)
        main_layout.addWidget(driven_label, 2, 0, 1, 2)
        main_layout.addWidget(driver_widget, 3, 0)
        main_layout.addWidget(keys, 3, 1)
        main_layout.addWidget(btn_widget, 4, 0, 1, 2)