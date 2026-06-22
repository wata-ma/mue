from maya import cmds
from maya import OpenMayaUI
from PySide2 import QtWidgets, QtCore
from shiboken2 import wrapInstance

class Callback:
    def __init__(self, func, *args, **kwargs):
        self.__func = func
        self.__args = args
        self.__kwargs = kwargs
    
    def __call__(self):
        cmds.undoInfo(openChunk=True)
        try:
            return self.__func(*self.__args, **self.__kwargs)
        except:
            raise
        finally:
            cmds.undoInfo(closeChunk=True)

def get_maya_main_window():
    OpenMayaUI.MQtUtil.mainWindow()
    ptr = OpenMayaUI.MQtUtil.mainWindow()
    widget = wrapInstance(int(ptr), QtWidgets.QWidget)
    return widget

class MainWindow(QtWidgets.QMainWindow):
    def __init__(self, tool_name, option_widget, *args, **kwargs):
        # TODO: maya に依存している
        super(MainWindow, self).__init__(parent=get_maya_main_window(), *args, **kwargs)    #parent = get_maya_main_window()忘れがち
        
        self.setWindowTitle(tool_name)
        
        base_widget = BaseWidget(tool_name, self)    #引数順番注意
        self.setCentralWidget(base_widget)
        
        base_widget.set_option_widget(option_widget)
        base_widget.applied.connect(Callback(option_widget.apply))
        base_widget.closed.connect(self.close)    #QMainWindow.close()
        
class BaseWidget(QtWidgets.QWidget):
    applied = QtCore.Signal()
    closed = QtCore.Signal()
    
    def __init__(self, tool_name, *args, **kwargs):
        super(BaseWidget, self).__init__(*args, **kwargs)
        grid_layout = QtWidgets.QGridLayout(self)
        self.setLayout(grid_layout)
        
        self.__option_area = QtWidgets.QScrollArea(self)
        grid_layout.addWidget(self.__option_area, 0, 0, 1, 3)
        
        self.__action_button = QtWidgets.QPushButton(tool_name, self)
        self.__action_button.clicked.connect(self.action)
        grid_layout.addWidget(self.__action_button, 1, 0)
        
        self.__apply_button = QtWidgets.QPushButton("Apply", self)
        self.__apply_button.clicked.connect(self.apply)
        grid_layout.addWidget(self.__apply_button, 1, 1)
        
        self.__close_button = QtWidgets.QPushButton("Close", self)
        self.__close_button.clicked.connect(self.close)
        grid_layout.addWidget(self.__close_button, 1, 2)
        
    def apply(self):
        self.applied.emit()

    def close(self):
        self.closed.emit()
        
    def action(self):
        self.apply()
        self.close()
        
    def set_option_widget(self, option_widget):
        self.__option_area.setWidget(option_widget)