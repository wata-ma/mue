from contextlib import contextmanager
from . import qt

import maya.cmds as cmds

from ..rigutils import naming as mue_naming


@contextmanager
def busy_dialog(message, parent=None):
    dialog = qt.QtWidgets.QDialog(parent)
    dialog.setWindowTitle("MUE")
    dialog.setModal(True)
    dialog.setWindowFlag(
        qt.QtCore.Qt.WindowCloseButtonHint, False
    )
    dialog.setMinimumWidth(320)

    layout = qt.QtWidgets.QVBoxLayout(dialog)

    label = qt.QtWidgets.QLabel(message)
    label.setAlignment(qt.QtCore.Qt.AlignCenter)
    layout.addWidget(label)

    dialog.show()

    try:
        qt.QtWidgets.QApplication.processEvents(
            qt.QtCore.QEventLoop.ExcludeUserInputEvents
        )
        yield
    finally:
        dialog.close()
        dialog.deleteLater()


class UndoCallback:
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


class EnumRadioButtons(qt.QtWidgets.QWidget):
    def __init__(self, enum_cls, default, parent=None):
        super().__init__(parent)

        self.enum_cls = enum_cls
        self.button_group = qt.QtWidgets.QButtonGroup(self)

        layout = qt.QtWidgets.QHBoxLayout(self)
        layout.setContentsMargins(0, 0, 0, 0)

        for member in enum_cls:
            label = member.name.replace("POSITIVE_", "+ ").replace("NEGATIVE_", "- ")

            button = qt.QtWidgets.QRadioButton(label)
            self.button_group.addButton(button, member.value)
            layout.addWidget(button)

            if member == default:
                button.setChecked(True)

    def value(self):
        return self.enum_cls(
            self.button_group.checkedId()
        )


def build_module_base_layout(
    widget,
    module_layout,
    on_set_clicked,
    on_build_clicked,
    on_swap_side_clicked=None,
    set_button_name="Set"
):
    base_layout = qt.QtWidgets.QVBoxLayout()

    base_layout.addLayout(module_layout)
    base_layout.addStretch()
    module_widget = _ModuleButtonWidget(
        on_set_clicked,
        on_build_clicked,
        on_swap_side_clicked,
        set_button_name
    )

    base_layout.addWidget(module_widget)
    widget.setLayout(base_layout)


class _ModuleButtonWidget(qt.QtWidgets.QWidget):
    def __init__(self, on_set_clicked, on_build_clicked, on_swap_side_clicked=None, set_button_name="Set", *args, **kwargs):
        super(_ModuleButtonWidget, self).__init__(*args, **kwargs)

        main_layout = qt.QtWidgets.QGridLayout()
        self.setLayout(main_layout)

        set_button = qt.QtWidgets.QPushButton(set_button_name)
        set_button.clicked.connect(UndoCallback(on_set_clicked))
        set_button.setSizePolicy(
                qt.QtWidgets.QSizePolicy.Expanding,
                qt.QtWidgets.QSizePolicy.Fixed
            )
        main_layout.addWidget(set_button, 1, 0)

        build_button = qt.QtWidgets.QPushButton("Build")
        build_button.clicked.connect(UndoCallback(on_build_clicked))
        build_button.setSizePolicy(
                qt.QtWidgets.QSizePolicy.Expanding,
                qt.QtWidgets.QSizePolicy.Fixed
            )
        main_layout.addWidget(build_button, 1, 1)
        
        if on_swap_side_clicked:
            swap_side_button = qt.QtWidgets.QPushButton("L ↔ R")
            swap_side_button.clicked.connect(UndoCallback(on_swap_side_clicked))
            swap_side_button.setSizePolicy(
                qt.QtWidgets.QSizePolicy.Expanding,
                qt.QtWidgets.QSizePolicy.Fixed
            )
            main_layout.addWidget(swap_side_button, 1, 2)


def swap_side_lineedits(lineedits):
    for lineedit in lineedits:
        text = lineedit.text()
        if "," in text:
            text_list = text.split(", ")
            swapped_text_list = [mue_naming.swap_side(t) for t in text_list]
            lineedit.setText(", ".join(swapped_text_list))
            continue
        lineedit.setText(
            mue_naming.swap_side(text)
        )


class SwapSideButton(qt.QtWidgets.QPushButton):

    swapped = qt.QtCore.Signal()

    def __init__(self, editors, parent=None):
        super().__init__("L ↔ R", parent)

        self._editors = tuple(editors)

        self.setSizePolicy(
            qt.QtWidgets.QSizePolicy.Expanding,
            qt.QtWidgets.QSizePolicy.Fixed
        )

        self.clicked.connect(self._swap)

    def _swap(self):

        for editor in self._editors:

            if isinstance(
                editor,
                qt.QtWidgets.QLineEdit
            ):
                swap_side_lineedits((editor,))

            elif isinstance(
                editor,
                qt.QtWidgets.QPlainTextEdit
            ):
                names = [
                    name.strip()
                    for name in (
                        editor.toPlainText().splitlines()
                    )
                    if name.strip()
                ]

                swapped_names = [
                    mue_naming.swap_side(name)
                    for name in names
                ]

                editor.setPlainText(
                    "\n".join(swapped_names)
                )

            else:
                raise TypeError(
                    "Unsupported editor type: "
                    f"{type(editor).__name__}"
                )

        self.swapped.emit()
