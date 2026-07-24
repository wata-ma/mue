

from PySide6 import QtCore, QtWidgets

import maya.cmds as cmds

from mue_maya_scripts.rigmodules import ui


class KeyItemWidget(QtWidgets.QFrame):
    """Key1つ分"""

    deleteRequested = QtCore.Signal(object)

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
        self.spin_y = QtWidgets.QDoubleSpinBox()
        self.spin_z = QtWidgets.QDoubleSpinBox()

        for spin in (self.spin_x, self.spin_y, self.spin_z):
            spin.setDecimals(3)
            vector_layout.addWidget(spin)

        layout.addRow("Key Vector", vector_layout)


    def setIndex(self, index):
        self.label_index.setText(f"Keys[{index}]")

    def keyT(self):
        return self.spin_t.value()

    def keyVector(self):
        return (
            self.spin_x.value(),
            self.spin_y.value(),
            self.spin_z.value(),
        )
    
class KeysWidget(QtWidgets.QWidget):
    """Keys配列"""

    def __init__(self, load_button):
        super(KeysWidget, self).__init__(load_button)

        self.items = []

        layout = QtWidgets.QVBoxLayout(self)
        title = QtWidgets.QLabel("Keys")
        layout.addWidget(title)

        ###############################################################
        # button layout
        ###############################################################
        button_layout = QtWidgets.QHBoxLayout(self)
        self.btn_add = QtWidgets.QPushButton("Add Key")
        button_layout.addWidget(self.btn_add)

        self.btn_sort = QtWidgets.QPushButton("Sort Keys")
        button_layout.addWidget(self.btn_sort)
        self.btn_sort.clicked.connect(self.sort_keys)

        self.btn_delete = QtWidgets.QPushButton("Delete Last Key")
        button_layout.addWidget(self.btn_delete)
        self.btn_delete.clicked.connect(self.removeItem)

        self.btn_set = QtWidgets.QPushButton("Set To SDK Node")
        button_layout.addWidget(self.btn_set)
        self.btn_set.clicked.connect(self.set_to_sdk_node)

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
        self.btn_add.clicked.connect(self.addItem)
        load_button.clicked.connect(self.load)

    def load(self):
        print("Load Keys")

    def sort_keys(self):
        self.items.sort(key=lambda k: k.keyT())

        for key in self.items:
            self.items_layout.addWidget(key)

            self.updateIndices()

            
    def set_to_sdk_node(self):
        print("######################################################")
        for key in self.items:
            print(key, key.keyT())
            print(key, key.keyVector())

        print("######################################################")


    def addItem(self):

        key = KeyItemWidget(len(self.items))
        self.items.append(key)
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

class SDKNodeListWidget(QtWidgets.QWidget):
    """Keys配列"""

    def __init__(self, load_button):
        super(SDKNodeListWidget, self).__init__(load_button)

        layout = QtWidgets.QVBoxLayout(self)

        title = QtWidgets.QLabel("SDK Nodes")
        
        self.list_widget = QtWidgets.QListWidget()
        self.list_widget.addItems(["SDK Node 1", "SDK Node 2", "SDK Node 3", "SDK Node 4"])
        

        layout.addWidget(title)
        layout.addWidget(self.list_widget)
        load_button.clicked.connect(self.load)

    def load(self):
        print("Load SDK Nodes")

class DrivenWidget(QtWidgets.QWidget):
    """Keys配列"""

    def __init__(self):
        super().__init__()

        layout = QtWidgets.QHBoxLayout(self)


        


class MainWindow(QtWidgets.QMainWindow):

    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)

        self.setWindowTitle("MUE Set Driven Key Editor")
        self.resize(800, 400)

        grid_layout = QtWidgets.QGridLayout(self)

        driver_group = QtWidgets.QGroupBox("Driver")
        grid_layout.addWidget(driver_group, 0, 0)
        driven_group = QtWidgets.QGroupBox("Driven")
        grid_layout.addWidget(driven_group, 1, 0)

        btn_layout = QtWidgets.QHBoxLayout()
        btn_widget = QtWidgets.QWidget()
        btn_widget.setLayout(btn_layout)
        grid_layout.addWidget(btn_widget, 2, 0)

        self.load_driven_btn = QtWidgets.QPushButton("Load Driven")
        btn_layout.addWidget(self.load_driven_btn)

        self.load_btn = QtWidgets.QPushButton("Load Driver")
        btn_layout.addWidget(self.load_btn)

                        
        self.key_btn = QtWidgets.QPushButton("Key")
        btn_layout.addWidget(self.key_btn)

        ###################################################################
        # driver
        ###################################################################
        
        driver_layout = QtWidgets.QHBoxLayout()
        driver_group.setLayout(driver_layout)

        # load ボタンを渡してクラス内で更新処理を書く
        driver_widget = SDKNodeListWidget(self.load_driven_btn)
        driver_widget.setFixedWidth(300)
        driver_layout.addWidget(driver_widget)

        keys = KeysWidget(self.load_btn)
        driver_layout.addWidget(keys)

        ###################################################################
        # driven
        ###################################################################

        driven_layout = QtWidgets.QHBoxLayout()
        driven_group.setLayout(driven_layout)

        # driven node layout
        form = QtWidgets.QFormLayout()
        driven_widget = QtWidgets.QWidget()
        driven_widget.setFixedWidth(300)
        driven_widget.setLayout(form)
        driven_layout.addWidget(driven_widget)
        self.driven_node_line_edit = QtWidgets.QLineEdit()
        form.addRow("Driven Node", self.driven_node_line_edit)

        # driven attribute layout
        form = QtWidgets.QFormLayout()
                
        radio_layout = QtWidgets.QHBoxLayout()
        radio_widget = QtWidgets.QWidget()
        radio_widget.setLayout(radio_layout)
        form.addRow("Driven Attribute", radio_widget)
        radio_form_widget = QtWidgets.QWidget()
        radio_form_widget.setLayout(form)

        driven_layout.addWidget(radio_form_widget)

        translate = QtWidgets.QRadioButton("Translate")
        translate.setChecked(True)
        radio_layout.addWidget(translate)

        rotate = QtWidgets.QRadioButton("Rotate")
        radio_layout.addWidget(rotate)

        scale = QtWidgets.QRadioButton("Scale")
        radio_layout.addWidget(scale)
                


        ####################################################################
        # combine
        ####################################################################
        central_widget = QtWidgets.QWidget(self)
        central_widget.setLayout(grid_layout)
        self.setCentralWidget(central_widget)




parent=ui.get_maya_main_window()
window = MainWindow(parent=parent)
window.show()


