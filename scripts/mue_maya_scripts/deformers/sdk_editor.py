

from PySide6 import QtCore, QtWidgets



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

    def __init__(self):
        super().__init__()

        self.items = []

        layout = QtWidgets.QVBoxLayout(self)
        title = QtWidgets.QLabel("Keys")
        layout.addWidget(title)

        button_layout = QtWidgets.QHBoxLayout(self)
        self.btn_add = QtWidgets.QPushButton("Add Key")
        button_layout.addWidget(self.btn_add)

        self.btn_sort = QtWidgets.QPushButton("Sort Keys")
        button_layout.addWidget(self.btn_sort)
        self.btn_sort.clicked.connect(self.sort_keys)

        self.btn_delete = QtWidgets.QPushButton("Delete Last Key")
        button_layout.addWidget(self.btn_delete)
        self.btn_delete.clicked.connect(
            #lambda: self.items[-1].deleteRequested.emit(self)
            self.removeItem
        )

        self.btn_set = QtWidgets.QPushButton("Set To SDK Node")
        button_layout.addWidget(self.btn_set)
        self.btn_set.clicked.connect(self.set_to_sdk_node)

        layout.addLayout(button_layout)

        self.items_layout = QtWidgets.QVBoxLayout()
        layout.addLayout(self.items_layout)
        layout.addStretch()
        self.btn_add.clicked.connect(self.addItem)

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

    def __init__(self):
        super().__init__()

        layout = QtWidgets.QVBoxLayout(self)

        title = QtWidgets.QLabel("SDK Nodes")
        
        self.list_widget = QtWidgets.QListWidget()
        self.list_widget.addItems(["項目 1", "項目 2", "項目 3", "項目 4"])


    
        button = QtWidgets.QPushButton("選択内容を表示")

        
        # レイアウトに追加
        layout.addWidget(title)
        layout.addWidget(self.list_widget)
        layout.addWidget(button)


class MainWindow(QtWidgets.QMainWindow):

    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)

        self.setWindowTitle("MUE Set Driven Key Editor")
        self.resize(800, 400)

        grid_layout = QtWidgets.QGridLayout(self)

        driver_group = QtWidgets.QGroupBox("Driver")
        grid_layout.addWidget(driver_group, 0, 0)

        driver_layout = QtWidgets.QHBoxLayout()
        driver_group.setLayout(driver_layout)
        list_widget = SDKNodeListWidget()
        driver_layout.addWidget(list_widget)

        scroll = QtWidgets.QScrollArea()
        scroll.setWidgetResizable(True)
        scroll.setFrameShape(QtWidgets.QFrame.NoFrame)
        keys = KeysWidget()
        scroll.setWidget(keys)
        driver_layout.addWidget(scroll)

        central_widget = QtWidgets.QWidget(self)
        central_widget.setLayout(grid_layout)
        self.setCentralWidget(central_widget)




parent=ui.get_maya_main_window()
window = MainWindow(parent=parent)
window.show()


