from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets


from . import widget_build_rig_skeleton
from . import widget_settings


class Widget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(Widget, self).__init__(*args, **kwargs)
        layout = QtWidgets.QGridLayout(self)
        layout.addWidget(QtWidgets.QLabel("Rig Skeleton Builder"), 0, 0)
        layout.addWidget(widget_build_rig_skeleton.Widget(), 1, 0)