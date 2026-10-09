from ..gui import maya_window, qt
from ..rigutils.sdk import editor as sdk_editor

class MainWindow(qt.QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Postprocess Editor")
        self.resize(800, 100)

        main_tabs = qt.QtWidgets.QTabWidget()
        self.setCentralWidget(main_tabs)

        sdk_editor_widget = sdk_editor.Widget()
        main_tabs.addTab(sdk_editor_widget, "SDK Editor")

        
def show():
    main_window = MainWindow(parent=maya_window.get())
    main_window.show()