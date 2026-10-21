import maya.cmds as cmds

from .. import control_shape
from ..gui import maya_window, qt
from ..gui import widget as gui_widget
from ..rigutils import naming


class MainWindow(qt.QtWidgets.QMainWindow):
    def __init__(self, parent=None):
        super().__init__(parent)

        self.setWindowTitle("MUE Control Shape Mirror")
        self.resize(480, 250)

        main_widget = qt.QtWidgets.QWidget()
        self.setCentralWidget(main_widget)
        main_layout = qt.QtWidgets.QVBoxLayout(main_widget)

        # -------------------------------------------------------------
        # Shape
        # -------------------------------------------------------------
        shape_group = qt.QtWidgets.QGroupBox("Source Shape")
        shape_layout = qt.QtWidgets.QHBoxLayout(shape_group)

        self.shape_combo = qt.QtWidgets.QComboBox()
        self.shape_combo.setEditable(True)
        self.shape_combo.setInsertPolicy(
            qt.QtWidgets.QComboBox.NoInsert
        )

        self.set_button = qt.QtWidgets.QPushButton("Set Selected")
        shape_layout.addWidget(self.shape_combo, 1)
        shape_layout.addWidget(self.set_button)
        main_layout.addWidget(shape_group)

        # -------------------------------------------------------------
        # Opposite Side Mirror
        # -------------------------------------------------------------
        opposite_group = qt.QtWidgets.QGroupBox("Opposite Side (L / R)")
        opposite_layout = qt.QtWidgets.QVBoxLayout(opposite_group)

        self.target_label = qt.QtWidgets.QLabel("Target: -")
        opposite_layout.addWidget(self.target_label)

        info = qt.QtWidgets.QLabel(
            "Mirror across World X=0 and overwrite the existing target shape."
        )
        info.setWordWrap(True)
        opposite_layout.addWidget(info)

        self.opposite_mirror_button = qt.QtWidgets.QPushButton(
            "Mirror to Opposite Side"
        )
        opposite_layout.addWidget(self.opposite_mirror_button)
        main_layout.addWidget(opposite_group)
        main_layout.addStretch()

        # -------------------------------------------------------------
        # Signals
        # -------------------------------------------------------------
        self.set_button.clicked.connect(self.on_set_clicked)
        self.shape_combo.currentTextChanged.connect(
            self._update_target_label
        )
        self.opposite_mirror_button.clicked.connect(
            gui_widget.UndoCallback(self.on_opposite_mirror_clicked)
        )

    def on_set_clicked(self):
        selection = cmds.ls(selection=True, objectsOnly=True, long=True) or []
        if len(selection) != 1:
            raise ValueError("Select one control or NURBS curve shape.")

        node = selection[0]
        node_type = cmds.nodeType(node)

        if node_type == "nurbsCurve":
            shapes = [node]
        elif node_type in ("transform", "joint"):
            shapes = cmds.listRelatives(
                node,
                shapes=True,
                noIntermediate=True,
                type="nurbsCurve",
                fullPath=True,
            ) or []
        else:
            shapes = []

        if not shapes:
            raise ValueError(f"{node}: No NURBS curve shape found.")

        self.shape_combo.clear()
        self.shape_combo.addItems(
            [shape.rsplit("|", 1)[-1] for shape in shapes]
        )

    def _shape(self):
        shape = self.shape_combo.currentText().strip().rsplit("|", 1)[-1]
        if not shape:
            raise ValueError("Set a source shape.")

        matches = cmds.ls(shape, long=True) or []
        if len(matches) != 1:
            raise ValueError(
                f"{shape}: Shape name is missing or ambiguous."
            )
        if cmds.nodeType(matches[0]) != "nurbsCurve":
            raise ValueError(f"{shape}: Node is not a NURBS curve shape.")
        return shape

    def _update_target_label(self, shape):
        shape = shape.strip().rsplit("|", 1)[-1]
        if not shape:
            self.target_label.setText("Target: -")
            return

        try:
            target = naming.swap_side(shape)
        except ValueError:
            target = None

        if not target or target == shape:
            self.target_label.setText("Target: (No valid L/R side token)")
        else:
            self.target_label.setText(f"Target: {target}")

    def on_opposite_mirror_clicked(self):
        shape = self._shape()
        target = naming.swap_side(shape)
        if target == shape:
            raise ValueError(f"{shape}: No L/R side token found.")

        matches = cmds.ls(target, long=True) or []
        if len(matches) != 1 or cmds.nodeType(matches[0]) != "nurbsCurve":
            raise ValueError(
                f"{target}: Opposite NURBS curve shape is missing or ambiguous."
            )

        control_shape.mirror_opposite_side(shape)


def show():
    window = MainWindow(parent=maya_window.get())
    window.show()
