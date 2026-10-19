from . import qt

from maya import OpenMayaUI


def get():
    OpenMayaUI.MQtUtil.mainWindow()
    ptr = OpenMayaUI.MQtUtil.mainWindow()
    widget = qt.wrapInstance(int(ptr), qt.QtWidgets.QWidget)
    return widget