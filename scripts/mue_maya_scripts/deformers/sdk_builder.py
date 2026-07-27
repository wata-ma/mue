try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets


from ..rigmodules import ui

from . import aux_joints_one_axis_builder as aux_joints_one_axis_builder
from . import aux_joints_three_axis_builder as aux_joints_three_axis_builder
from . import sdk_control_builder as sdk_control_builder

class MainWindow(QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Set Driven Key Builder")
        self.resize(500, 100)

        widget_one_axis = aux_joints_one_axis_builder.Widget()
        widget_three_axis = aux_joints_three_axis_builder.Widget()
        
        stack_rot_driver = QtWidgets.QStackedWidget()
        stack_rot_driver.addWidget(widget_one_axis)
        stack_rot_driver.addWidget(widget_three_axis)

        page_control = QtWidgets.QComboBox()
        page_control.addItem("One Axis")
        page_control.addItem("Three Axis")


        page_control.currentIndexChanged.connect(stack_rot_driver.setCurrentIndex)


        page = QtWidgets.QWidget()

        layout = QtWidgets.QVBoxLayout(page)
        layout.addWidget(page_control)
        layout.addWidget(stack_rot_driver)

        tabs = QtWidgets.QTabWidget()
        self.setCentralWidget(tabs)
        tabs.addTab(page, "Aux Joint")

        widget_sdk_control = sdk_control_builder.Widget()
        tabs.addTab(widget_sdk_control, "SDK Control")
        


def show():
    main_window = MainWindow(parent=ui.get_maya_main_window())
    main_window.show()