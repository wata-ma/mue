from maya import cmds

from PySide2 import QtWidgets

from ..utils import naming


class Callback:
    def __init__(self, func, *args, **kwargs):
        self.__func = func
        self.__args = args
        self.__kwargs = kwargs
    
    def __call__(self):
        cmds.undoInfo(openChunk=True)
        try:
            return self.__func(*self.__args, **self.__kwargs)
        except:
            raise
        finally:
            cmds.undoInfo(closeChunk=True)


def swap_side_lineedits(lineedits):
    for lineedit in lineedits:
        text = lineedit.text()
        lineedit.setText(
            naming.swap_side(text)
        )


def create_module_buttons(
    on_set_clicked,
    on_build_clicked,
    on_swap_side_clicked=None
):
    set_button = QtWidgets.QPushButton("Set")
    build_button = QtWidgets.QPushButton("Build")
    swap_side_button = QtWidgets.QPushButton("L ↔ R")

    policy = QtWidgets.QSizePolicy.Expanding

    for btn in (set_button, build_button, swap_side_button):
        btn.setSizePolicy(policy, policy)

    button_layout = QtWidgets.QHBoxLayout()
    set_button.clicked.connect(Callback(on_set_clicked))
    button_layout.addWidget(set_button)
    build_button.clicked.connect(Callback(on_build_clicked))
    button_layout.addWidget(build_button)
    if on_swap_side_clicked:
        swap_side_button.clicked.connect(Callback(on_swap_side_clicked))
        button_layout.addWidget(swap_side_button)


    return button_layout