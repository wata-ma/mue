try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets


from ..rigmodules import ui

from . import aux_joints_one_axis_builder as aux_joints_one_axis_builder
from . import aux_joints_three_axis_builder as aux_joints_three_axis_builder


class MainWindow(QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Set Driven Key Builder")
        self.resize(500, 100)

        tabs = QtWidgets.QTabWidget()
        self.setCentralWidget(tabs)

        MODULES = [
            ("One Axis", aux_joints_one_axis_builder.Widget),
            ("Three Axis", aux_joints_three_axis_builder.Widget),
            ]

        for label, widget_cls in MODULES:
            tabs.addTab(widget_cls(), label)


def show():
    main_window = MainWindow(parent=ui.get_maya_main_window())
    main_window.show()