from maya import OpenMayaUI

from PySide2 import QtWidgets
from shiboken2 import wrapInstance

from . root import widget as widget_root
from . addcontrol import widget as widget_addctrl
from . spine import widget as widget_spine
from . spine1 import widget as widget_spine1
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

        MODULES = [
            ("Root", widget_root.RootWidget),
            ("Add Control", widget_addctrl.AddControlWidget),
            ("Spine", widget_spine.SpineWidget),
            ("Spine1", widget_spine1.Spine1Widget),
            ("Clavicle", widget_clavicle.ClavicleWidget),
            ("Arm", widget_arm.ArmWidget),
            ("Hand", widget_hand.HandWidget),
            ("Leg Foot", widget_legfoot.LegFootWidget),
        ]

        for label, widget_cls in MODULES:
            tabs.addTab(widget_cls(), label)


def show():
    main_window = MainWindow(parent=get_maya_main_window())
    main_window.show()