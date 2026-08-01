from traceback import format_list

from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import cymel.main as cm


from . import widget_build_rig_skeleton
from . import widget_naming_settings
from . import naming
class Widget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(Widget, self).__init__(*args, **kwargs)

        layout = QtWidgets.QGridLayout(self)
        layout.addWidget(QtWidgets.QLabel("Naming Settings"), 0, 2)
        layout.addWidget(QtWidgets.QLabel("Rig Skeleton Builder"), 0, 0)

        self.naming_widget = widget_naming_settings.Widget()
        layout.addWidget(self.naming_widget, 1, 2)    
        layout.addWidget(widget_build_rig_skeleton.Widget(), 1, 0)
        line = QtWidgets.QFrame()
        line.setFrameShape(QtWidgets.QFrame.VLine)
        line.setFrameShadow(QtWidgets.QFrame.Sunken)

        layout.addWidget(line, 0, 1, 2, 1)
    @property
    def Naming(self):
       return self.naming_widget.Naming