try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

try:
  from shiboken6 import wrapInstance
except ImportError:
  from shiboken2 import wrapInstance


from maya import cmds
from maya import OpenMayaUI

from .prebuild import naming


def get_maya_main_window():
    OpenMayaUI.MQtUtil.mainWindow()
    ptr = OpenMayaUI.MQtUtil.mainWindow()
    widget = wrapInstance(int(ptr), QtWidgets.QWidget)
    return widget


def build_module_base_layout(widget, module_layout, on_set_clicked, on_build_clicked, on_swap_side_clicked=None, set_button_name="Set"):
        base_layout = QtWidgets.QVBoxLayout()

        base_layout.addLayout(module_layout)
        base_layout.addStretch()
        module_widget = ModuleButtonWidget(
            on_set_clicked,
            on_build_clicked,
            on_swap_side_clicked,
            set_button_name
        )

        base_layout.addWidget(module_widget)
        widget.setLayout(base_layout)


class ModuleButtonWidget(QtWidgets.QWidget):
    def __init__(self, on_set_clicked, on_build_clicked, on_swap_side_clicked=None, set_button_name="Set", *args, **kwargs):
        super(ModuleButtonWidget, self).__init__(*args, **kwargs)

        main_layout = QtWidgets.QGridLayout()
        self.setLayout(main_layout)

        set_button = QtWidgets.QPushButton(set_button_name)
        set_button.clicked.connect(Callback(on_set_clicked))
        set_button.setSizePolicy(
                QtWidgets.QSizePolicy.Expanding,
                QtWidgets.QSizePolicy.Fixed
            )
        main_layout.addWidget(set_button, 1, 0)

        build_button = QtWidgets.QPushButton("Build")
        build_button.clicked.connect(Callback(on_build_clicked))
        build_button.setSizePolicy(
                QtWidgets.QSizePolicy.Expanding,
                QtWidgets.QSizePolicy.Fixed
            )
        main_layout.addWidget(build_button, 1, 1)
        
        if on_swap_side_clicked:
            swap_side_button = QtWidgets.QPushButton("L ↔ R")
            swap_side_button.clicked.connect(Callback(on_swap_side_clicked))
            swap_side_button.setSizePolicy(
                QtWidgets.QSizePolicy.Expanding,
                QtWidgets.QSizePolicy.Fixed
            )
            main_layout.addWidget(swap_side_button, 1, 2)
        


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


def swap_side_lineedits(lineedits, naming: naming.Naming):
    for lineedit in lineedits:
        text = lineedit.text()
        lineedit.setText(
            swap_side(text, naming)
        )

def swap_side(text: str, naming: naming.Naming):
    if naming.is_left(text):
        return naming.replace_left_to_right(text)
    if naming.is_right(text):
        return naming.replace_right_to_left(text)
    return text

def create_module_buttons(
    on_set_clicked,
    on_build_clicked,
    on_swap_side_clicked=None
):
    set_button = QtWidgets.QPushButton("Set")
    build_button = QtWidgets.QPushButton("Build")
    swap_side_button = QtWidgets.QPushButton("L ↔ R")

    for btn in (set_button, build_button, swap_side_button):
        btn.setSizePolicy(
            QtWidgets.QSizePolicy.Expanding,
            QtWidgets.QSizePolicy.Fixed
)

    button_layout = QtWidgets.QHBoxLayout()
    set_button.clicked.connect(Callback(on_set_clicked))
    button_layout.addWidget(set_button)
    build_button.clicked.connect(Callback(on_build_clicked))
    button_layout.addWidget(build_button)
    if on_swap_side_clicked:
        swap_side_button.clicked.connect(Callback(on_swap_side_clicked))
        button_layout.addWidget(swap_side_button)


    return button_layout