from maya import cmds
from PySide2 import QtWidgets, QtCore

from . import widget_root, widget_addControl, widget_spine, widget_clavicle, widget_arm, widget_hand, widget_legFoot


class MainWindow(QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Module")
        self.resize(500, 100)

        tabs = QtWidgets.QTabWidget()
        self.setCentralWidget(tabs)

        widget_root_ = widget_root.RootWidget()
        widget_add_ctrl = widget_addControl.AddControlWidget()
        widget_spine_ = widget_spine.SpineWidget()
        widget_clavicle_ = widget_clavicle.ClavicleWidget()
        widget_arm_ = widget_arm.ArmWidget()
        widget_hand_ = widget_hand.HandWidget()
        widget_legFoot_ = widget_legFoot.LegFootWidget()

        tabs.addTab(widget_root_, "Root")
        tabs.addTab(widget_add_ctrl, "Add Control")
        tabs.addTab(widget_spine_, "Spine")
        tabs.addTab(widget_clavicle_, "Clavicle")
        tabs.addTab(widget_arm_, "Arm")
        tabs.addTab(widget_hand_, "Hand")
        tabs.addTab(widget_legFoot_, "Leg Foot")

main_window = MainWindow()
main_window.show()