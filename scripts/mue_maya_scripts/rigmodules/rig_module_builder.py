try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets


from . import ui

from . prebuild import widget as widget_prebuild
from . root import widget as widget_root
from . addcontrol import widget as widget_addctrl
from . spine import widget as widget_spine
from . spine1 import widget as widget_spine1
from . clavicle import widget as widget_clavicle
from . arm import widget as widget_arm
from . hand import widget as widget_hand
from . legfoot import widget as widget_legfoot
from . face.mouth import widget as widget_mouth
from . face.eye import widget as widget_eye
from . face.eyebrow import widget as widget_eyebrow
class MainWindow(QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Rig Module Builder")
        self.resize(500, 100)

        tabs = QtWidgets.QTabWidget()
        self.setCentralWidget(tabs)

        MODULES = [
            ("Root", widget_root.RootWidget),
            ("Add Control", widget_addctrl.AddControlWidget),
            #("Spine", widget_spine.SpineWidget),
            ("Spine1", widget_spine1.Spine1Widget),
            ("Clavicle", widget_clavicle.ClavicleWidget),
            ("Arm", widget_arm.ArmWidget),
            ("Hand", widget_hand.HandWidget),
            ("Leg Foot", widget_legfoot.LegFootWidget),
            ("Mouth", widget_mouth.MouthWidget),
            ("Eye", widget_eye.EyeWidget),
            ("Eyebrow", widget_eyebrow.EyebrowWidget)
        ]
        prebuild = widget_prebuild.Widget()
        tabs.addTab(prebuild, "Pre Build")
        
        for label, widget_cls in MODULES:
            tabs.addTab(widget_cls(prebuild), label)


def show():
    main_window = MainWindow(parent=ui.get_maya_main_window())
    main_window.show()