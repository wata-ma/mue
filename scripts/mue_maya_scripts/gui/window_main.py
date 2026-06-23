from maya import cmds
from PySide2 import QtWidgets, QtCore

from . import widget_root, widget_arm


class MainWindow(QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Module")
        self.resize(500, 100)

        tabs = QtWidgets.QTabWidget()
        self.setCentralWidget(tabs)

        widget_root_ = widget_root.RootWidget()
        widget_arm_ = widget_arm.ArmWidget()

        tabs.addTab(widget_root_, "Root")
        tabs.addTab(widget_arm_, "Arm")


main_window = MainWindow()
main_window.show()