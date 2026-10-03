try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets
from pathlib import Path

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
from . legrevfoot import widget as widget_legrevfoot
from . face.mouth import widget as widget_mouth
from . face.eye import widget as widget_eye
from . face.eyebrow import widget as widget_eyebrow
class MainWindow(QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Rig Module Builder")
        self.resize(800, 100)

        main_tabs = QtWidgets.QTabWidget()
        self.setCentralWidget(main_tabs)
        #############################################
        # Main tabs
        #############################################
        prebuild = widget_prebuild.Widget()
        main_tabs.addTab(prebuild, "Pre Build")

        main_tabs.addTab(widget_root.RootWidget(prebuild), "Root")

        util_tabs = QtWidgets.QTabWidget()
        main_tabs.addTab(util_tabs, "Utils")

        body_tabs = QtWidgets.QTabWidget()
        main_tabs.addTab(body_tabs, "Body")

        face_tabs = QtWidgets.QTabWidget()
        main_tabs.addTab(face_tabs, "Face")
                
        #############################################
        # Util tabs
        #############################################
        UTIL_MODULES = [
           ("Add Control", widget_addctrl.AddControlWidget)

        ]
        for label, widget_cls in UTIL_MODULES:
            util_tabs.addTab(widget_cls(prebuild), label)

        #############################################
        # Body tabs
        #############################################
        BODY_MODULES = [
            #("Spine", widget_spine.SpineWidget),
            ("Spine1", widget_spine1.Spine1Widget),
            ("Clavicle", widget_clavicle.ClavicleWidget),
            ("Arm", widget_arm.ArmWidget),
            ("Hand", widget_hand.HandWidget),
            ("Leg Foot", widget_legfoot.LegFootWidget),
            ("Leg Reverse Foot", widget_legrevfoot.LegRevFootWidget),
        ]

        
        for label, widget_cls in BODY_MODULES:
            body_tabs.addTab(widget_cls(prebuild), label)
        #############################################
        # Face tabs
        #############################################
        FACE_MODULES = [
            ("Mouth", widget_mouth.MouthWidget),
            ("Eye", widget_eye.EyeWidget),
            ("Eyebrow", widget_eyebrow.EyebrowWidget)
        ]

        
        for label, widget_cls in FACE_MODULES:
            face_tabs.addTab(widget_cls(prebuild), label)


def show():
    main_window = MainWindow(parent=ui.get_maya_main_window())
    main_window.show()