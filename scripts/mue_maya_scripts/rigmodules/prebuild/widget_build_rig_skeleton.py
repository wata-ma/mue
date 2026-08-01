from maya import cmds
try:
    from PySide6 import QtWidgets
except ImportError:
    from PySide2 import QtWidgets

import cymel.main as cm

from . import naming_settings
from . import build
from .. import ui


class Widget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(Widget, self).__init__(*args, **kwargs)

        self.root_inf_box = QtWidgets.QLineEdit()

        self.infs_ignored_box = QtWidgets.QLineEdit()
        self.suffix_box = QtWidgets.QLineEdit()
        self.suffix_box.setFixedWidth(50)
        self.connect_to_infs_box = QtWidgets.QCheckBox()

        self.build_btn = QtWidgets.QPushButton("Build Rig Skeleton")
        self.build_btn.clicked.connect(ui.Callback(self.on_build_btn_clicked))

        self.set_root_btn = QtWidgets.QPushButton("Set")
        self.set_root_btn.setFixedWidth(50)
        self.set_root_btn.clicked.connect(self.on_set_root_btn_clicked)

        self.set_ignored_btn = QtWidgets.QPushButton("Set")
        self.set_ignored_btn.setFixedWidth(50)
        self.set_ignored_btn.clicked.connect(self.on_set_ignored_btn_clicked)

        # Root
        root_widget = QtWidgets.QWidget()
        root_layout = QtWidgets.QHBoxLayout(root_widget)
        root_layout.setContentsMargins(0, 0, 0, 0)
        root_layout.setSpacing(4)
        root_layout.addWidget(self.root_inf_box)
        root_layout.addWidget(self.set_root_btn)

        # Ignored
        ignored_widget = QtWidgets.QWidget()
        ignored_layout = QtWidgets.QHBoxLayout(ignored_widget)
        ignored_layout.setContentsMargins(0, 0, 0, 0)
        ignored_layout.setSpacing(4)
        ignored_layout.addWidget(self.infs_ignored_box)
        ignored_layout.addWidget(self.set_ignored_btn)

        main_layout = QtWidgets.QVBoxLayout(self)
        form_layout = QtWidgets.QFormLayout()
        main_layout.addLayout(form_layout)
        form_layout.addRow("Root Skeleton", root_widget)
        form_layout.addRow("Ignored Influences", ignored_widget)
        form_layout.addRow("Suffix", self.suffix_box)
        form_layout.addRow("Connect To Influences",self.connect_to_infs_box)
        main_layout.addStretch()

        # 最下部
        main_layout.addWidget(self.build_btn)
    def on_build_btn_clicked(self):
        inf_root = self.root_inf_box.text()
        infs_ignored = [
            s.strip()
            for s in self.infs_ignored_box.text().split(",")
            if s.strip()
        ]
        connect_to_infs = self.connect_to_infs_box.isChecked()
        suffix = self.suffix_box.text()

        build.build_rig_skeleton(
            inf_root,
            suffix,
            infs_ignored,
            connect_to_infs
        )

    def on_set_root_btn_clicked(self):
        sl = cmds.ls(sl=True)
        if sl:
            self.root_inf_box.setText(sl[0])

    def on_set_ignored_btn_clicked(self):
        sl = cmds.ls(sl=True)
        self.infs_ignored_box.setText(",".join(sl))