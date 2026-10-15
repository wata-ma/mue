from pathlib import Path

import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from ..gui import qt, maya_window
from ..gui import widget as gui_widget
from ..rigmodules import export as export_rigmodules
from ..postprocess import export as export_postprocess


class ControlRigExporterWidget(qt.QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(ControlRigExporterWidget, self).__init__(*args, **kwargs)

        self.root_rig_box = qt.QtWidgets.QLineEdit()
        self.set_root_rig_btn = qt.QtWidgets.QPushButton("Set")
        self.set_root_rig_btn.setFixedWidth(50)
        self.set_root_rig_btn.clicked.connect(self.on_set_root_rig_btn_clicked)

        self.suffix_box = qt.QtWidgets.QLineEdit()
        self.suffix_box.setFixedWidth(50)

        self.export_btn = qt.QtWidgets.QPushButton("Export")
        self.export_btn.clicked.connect(gui_widget.UndoCallback(self.on_export_btn_clicked))

        # Root
        root_widget = qt.QtWidgets.QWidget()
        root_layout = qt.QtWidgets.QHBoxLayout(root_widget)
        root_layout.setContentsMargins(0, 0, 0, 0)
        root_layout.setSpacing(4)
        root_layout.addWidget(self.root_rig_box)
        root_layout.addWidget(self.set_root_rig_btn)

        main_layout = qt.QtWidgets.QVBoxLayout(self)
        form_layout = qt.QtWidgets.QFormLayout()
        main_layout.addLayout(form_layout)
        form_layout.addRow("Root Rig", root_widget)
        form_layout.addRow("Suffix", self.suffix_box)
        main_layout.addStretch()

        main_layout.addWidget(self.export_btn)

    def on_export_btn_clicked(self):
        root_rig = self.root_rig_box.text()
        file_path_ = qt.QtWidgets.QFileDialog.getSaveFileName(
            self,
            "Export Control Rig",
            "",
            "JSON (*.json)",
            )[0]
            
        file_path = Path(file_path_)
        export_rigmodules.main(
            cm.O(root_rig),
            rig_joint_suffix=self.suffix_box.text(),
            settings_path=file_path)


    def on_set_root_rig_btn_clicked(self):
        sl = cmds.ls(sl=True)
        if sl:
            self.root_rig_box.setText(sl[0])



class PostprocessExporterWidget(qt.QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(PostprocessExporterWidget, self).__init__(*args, **kwargs)

        self.root_inf_box = qt.QtWidgets.QLineEdit()
        self.set_root_inf_btn = qt.QtWidgets.QPushButton("Set")
        self.set_root_inf_btn.setFixedWidth(50)
        self.set_root_inf_btn.clicked.connect(self.on_set_root_inf_btn_clicked)

        self.suffix_box = qt.QtWidgets.QLineEdit()
        self.suffix_box.setFixedWidth(50)

        self.export_btn = qt.QtWidgets.QPushButton("Export")
        self.export_btn.clicked.connect(gui_widget.UndoCallback(self.on_export_btn_clicked))

        # Root
        root_widget = qt.QtWidgets.QWidget()
        root_layout = qt.QtWidgets.QHBoxLayout(root_widget)
        root_layout.setContentsMargins(0, 0, 0, 0)
        root_layout.setSpacing(4)
        root_layout.addWidget(self.root_inf_box)
        root_layout.addWidget(self.set_root_inf_btn)

        main_layout = qt.QtWidgets.QVBoxLayout(self)
        form_layout = qt.QtWidgets.QFormLayout()
        main_layout.addLayout(form_layout)
        form_layout.addRow("Root Influence", root_widget)
        form_layout.addRow("Suffix", self.suffix_box)
        main_layout.addStretch()

        main_layout.addWidget(self.export_btn)


    def on_export_btn_clicked(self):
        root_rig = self.root_inf_box.text()
        file_path_ = qt.QtWidgets.QFileDialog.getSaveFileName(
            self,
            "Export Postprocess",
            "",
            "JSON (*.json)",
            )[0]
            
        file_path = Path(file_path_)
        export_postprocess.main(cm.O(root_rig), settings_path = file_path)


    def on_set_root_inf_btn_clicked(self):
        sl = cmds.ls(sl=True)
        if sl:
            self.root_inf_box.setText(sl[0])


class MainWindow(qt.QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Exporter")
        self.resize(400, 300)

        main_tabs = qt.QtWidgets.QTabWidget()
        self.setCentralWidget(main_tabs)

        export_cr = ControlRigExporterWidget()
        main_tabs.addTab(export_cr, "CR Exporter")

        export_pp = PostprocessExporterWidget()
        main_tabs.addTab(export_pp, "PP Exporter")


def show():
    main_window = MainWindow(parent=maya_window.get())
    main_window.show()