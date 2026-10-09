try:
    from PySide6 import QtWidgets
except ImportError:
    from PySide2 import QtWidgets

from ..rigutils.sdk import editor as sdk_editor
#from ..rigutils.sdk import editor_test as sdk_editor_test
from ..gui import maya_window


class MainWindow(QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Postprocess Editor")
        self.resize(800, 100)

        main_tabs = QtWidgets.QTabWidget()
        self.setCentralWidget(main_tabs)

        sdk_editor_widget = sdk_editor.Widget()
        main_tabs.addTab(sdk_editor_widget, "SDK Editor")

        
def show():
    main_window = MainWindow(parent=maya_window.get())
    main_window.show()