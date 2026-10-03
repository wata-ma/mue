try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets
from pathlib import Path




import cymel.main as cm

from .rigmodules import ui
from .rigmodules import export_control_rig as export_control_rig
from .postprocess import export as export_postprocess


import importlib
importlib.reload(export_control_rig)
importlib.reload(export_postprocess)
# Main Window





# -----------------------------------------------------------------------------
# Control Rig Exporter Widget
# -----------------------------------------------------------------------------
from maya import cmds
try:
    from PySide6 import QtWidgets
except ImportError:
    from PySide2 import QtWidgets

import cymel.main as cm


class ControlRigExporterWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(ControlRigExporterWidget, self).__init__(*args, **kwargs)

        self.root_rig_box = QtWidgets.QLineEdit()
        self.set_root_rig_btn = QtWidgets.QPushButton("Set")
        self.set_root_rig_btn.setFixedWidth(50)
        self.set_root_rig_btn.clicked.connect(self.on_set_root_rig_btn_clicked)

        self.suffix_box = QtWidgets.QLineEdit()
        self.suffix_box.setFixedWidth(50)

        self.export_btn = QtWidgets.QPushButton("Export")
        self.export_btn.clicked.connect(ui.Callback(self.on_export_btn_clicked))

        # Root
        root_widget = QtWidgets.QWidget()
        root_layout = QtWidgets.QHBoxLayout(root_widget)
        root_layout.setContentsMargins(0, 0, 0, 0)
        root_layout.setSpacing(4)
        root_layout.addWidget(self.root_rig_box)
        root_layout.addWidget(self.set_root_rig_btn)

        main_layout = QtWidgets.QVBoxLayout(self)
        form_layout = QtWidgets.QFormLayout()
        main_layout.addLayout(form_layout)
        form_layout.addRow("Root Rig", root_widget)
        form_layout.addRow("Suffix", self.suffix_box)
        main_layout.addStretch()

        main_layout.addWidget(self.export_btn)

    def on_export_btn_clicked(self):
        rig_root = self.root_rig_box.text()
        file_path_ = QtWidgets.QFileDialog.getSaveFileName(
            self,
            "Export Control Rig",
            "",
            "JSON (*.json)",
            )[0]
            
        file_path = Path(file_path_)
        export_control_rig.main(
            cm.O(rig_root),
            rig_joint_suffix=self.suffix_box.text(),
            settings_path=file_path)


    def on_set_root_rig_btn_clicked(self):
        sl = cmds.ls(sl=True)
        if sl:
            self.root_rig_box.setText(sl[0])



class PostprocessExporterWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(PostprocessExporterWidget, self).__init__(*args, **kwargs)

        self.root_inf_box = QtWidgets.QLineEdit()
        self.set_root_inf_btn = QtWidgets.QPushButton("Set")
        self.set_root_inf_btn.setFixedWidth(50)
        self.set_root_inf_btn.clicked.connect(self.on_set_root_inf_btn_clicked)

        self.suffix_box = QtWidgets.QLineEdit()
        self.suffix_box.setFixedWidth(50)

        self.export_btn = QtWidgets.QPushButton("Export")
        self.export_btn.clicked.connect(ui.Callback(self.on_export_btn_clicked))

        # Root
        root_widget = QtWidgets.QWidget()
        root_layout = QtWidgets.QHBoxLayout(root_widget)
        root_layout.setContentsMargins(0, 0, 0, 0)
        root_layout.setSpacing(4)
        root_layout.addWidget(self.root_inf_box)
        root_layout.addWidget(self.set_root_inf_btn)

        main_layout = QtWidgets.QVBoxLayout(self)
        form_layout = QtWidgets.QFormLayout()
        main_layout.addLayout(form_layout)
        form_layout.addRow("Root Influence", root_widget)
        form_layout.addRow("Suffix", self.suffix_box)
        main_layout.addStretch()

        main_layout.addWidget(self.export_btn)


    def on_export_btn_clicked(self):
        rig_root = self.root_inf_box.text()
        file_path_ = QtWidgets.QFileDialog.getSaveFileName(
            self,
            "Export Postprocess",
            "",
            "JSON (*.json)",
            )[0]
            
        file_path = Path(file_path_)
        export_postprocess.main(cm.O(rig_root), settings_path = file_path)


    def on_set_root_inf_btn_clicked(self):
        sl = cmds.ls(sl=True)
        if sl:
            self.root_inf_box.setText(sl[0])


class MainWindow(QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Exporter")
        self.resize(400, 300)

        main_tabs = QtWidgets.QTabWidget()
        self.setCentralWidget(main_tabs)

        export_cr = ControlRigExporterWidget()
        main_tabs.addTab(export_cr, "CR Exporter")

        export_pp = PostprocessExporterWidget()
        main_tabs.addTab(export_pp, "PP Exporter")


def show():
    main_window = MainWindow(parent=ui.get_maya_main_window())
    main_window.show()