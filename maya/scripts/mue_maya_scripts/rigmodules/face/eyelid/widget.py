from maya import cmds

from ....dependencies import cymel as cm

from . import build as build_eyelid
from ....gui import qt
from ....gui import widget as gui_widget

class Widget(qt.QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(Widget, self).__init__(*args, **kwargs)
        module_layout = qt.QtWidgets.QFormLayout()

        self.targets_eyelid_line_edit = qt.QtWidgets.QLineEdit()
        module_layout.addRow("Eyelid Joints", self.targets_eyelid_line_edit)

        self.targets_parent_line_edit = qt.QtWidgets.QLineEdit()
        module_layout.addRow("Eyelid Parent Joint", self.targets_parent_line_edit)

        gui_widget.build_module_base_layout(
            self,
            module_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            self.on_swap_side_clicked
        )


    def on_set_clicked(self):
        selection = cmds.ls(selection=True)
        self.targets_eyelid_line_edit.setText(", ".join(selection[:-1]))
        self.targets_parent_line_edit.setText(selection[-1])


    def on_build_clicked(self):
        # Up
        text_targets = self.targets_eyelid_line_edit.text()
        targets_eyelid_ = text_targets.split(", ")
        targets_eyelid = [cm.nt.Joint(target) for target in targets_eyelid_]

        text_targets_parent = self.targets_parent_line_edit.text()
        targets_parent = cm.O(text_targets_parent)
        
        build_eyelid.main(
           targets_eyelid,
           targets_parent
        )

    def on_swap_side_clicked(self):
        gui_widget.swap_side_lineedits(
            (
                self.targets_eyelid_line_edit,
                self.targets_parent_line_edit,
            )
        )