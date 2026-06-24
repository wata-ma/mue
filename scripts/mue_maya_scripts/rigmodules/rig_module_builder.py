from maya import OpenMayaUI

from PySide2 import QtWidgets, QtCore
from shiboken2 import wrapInstance

from . root import widget as widget_root
from . addcontrol import widget as widget_addctrl
from . spine import widget as widget_spine
from . clavicle import widget as widget_clavicle
from . arm import widget as widget_arm
from . hand import widget as widget_hand
from . legfoot import widget as widget_legfoot


def get_maya_main_window():
    OpenMayaUI.MQtUtil.mainWindow()
    ptr = OpenMayaUI.MQtUtil.mainWindow()
    widget = wrapInstance(int(ptr), QtWidgets.QWidget)
    return widget


class MainWindow(QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Module")
        self.resize(500, 100)

        tabs = QtWidgets.QTabWidget()
        self.setCentralWidget(tabs)

        widget_root_ = widget_root.RootWidget()
        widget_add_ctrl = widget_addctrl.AddControlWidget()
        widget_spine_ = widget_spine.SpineWidget()
        widget_clavicle_ = widget_clavicle.ClavicleWidget()
        widget_arm_ = widget_arm.ArmWidget()
        widget_hand_ = widget_hand.HandWidget()
        widget_legFoot_ = widget_legfoot.LegFootWidget()

        tabs.addTab(widget_root_, "Root")
        tabs.addTab(widget_add_ctrl, "Add Control")
        tabs.addTab(widget_spine_, "Spine")
        tabs.addTab(widget_clavicle_, "Clavicle")
        tabs.addTab(widget_arm_, "Arm")
        tabs.addTab(widget_hand_, "Hand")
        tabs.addTab(widget_legFoot_, "Leg Foot")


main_window = MainWindow(parent=get_maya_main_window())
main_window.show()