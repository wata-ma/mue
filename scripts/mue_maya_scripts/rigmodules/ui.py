from PySide2 import QtWidgets

from ..utils import naming


def swap_side_lineedits(lineedits):
    for lineedit in lineedits:
        text = lineedit.text()
        lineedit.setText(
            naming.swap_side(text)
        )


def create_module_buttons(
    on_set_clicked,
    on_build_clicked,
    on_swap_side_clicked
):
    set_button = QtWidgets.QPushButton("Set")
    build_button = QtWidgets.QPushButton("Build")
    swap_side_button = QtWidgets.QPushButton("L ↔ R")

    policy = QtWidgets.QSizePolicy.Expanding

    for btn in (set_button, build_button, swap_side_button):
        btn.setSizePolicy(policy, policy)

    set_button.clicked.connect(on_set_clicked)
    build_button.clicked.connect(on_build_clicked)
    swap_side_button.clicked.connect(on_swap_side_clicked)

    button_layout = QtWidgets.QHBoxLayout()
    button_layout.addWidget(set_button)
    button_layout.addWidget(build_button)
    button_layout.addWidget(swap_side_button)

    return button_layout