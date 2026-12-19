from ..gui import maya_window, qt

from ..rigmodules.root import widget as widget_root
from ..rigmodules.addcontrol import widget as widget_addctrl
from ..rigmodules.spine import widget as widget_spine
from ..rigmodules.head import widget as widget_head
from ..rigmodules.clavicle import widget as widget_clavicle
from ..rigmodules.arm import widget as widget_arm
from ..rigmodules.hand import widget as widget_hand
from ..rigmodules.legfoot import widget as widget_legfoot
from ..rigmodules.legrevfoot import widget as widget_legrevfoot
from ..rigmodules.face.mouth import widget as widget_mouth
from ..rigmodules.face.eyeball import widget as  widget_eyeball
from ..rigmodules.face.eyelid import widget as  widget_eyelid
from ..rigmodules.face.eyebrow import widget as widget_eyebrow

class MainWindow(qt.QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)
        self.setWindowTitle("MUE Rig Module Builder")
        self.resize(600, 400)

        main_tabs = qt.QtWidgets.QTabWidget()
        self.setCentralWidget(main_tabs)
        #############################################
        # Main tabs
        #############################################
        main_tabs.addTab(widget_root.RootWidget(), "Root")

        util_tabs = qt.QtWidgets.QTabWidget()
        main_tabs.addTab(util_tabs, "Utils")

        body_tabs = qt.QtWidgets.QTabWidget()
        main_tabs.addTab(body_tabs, "Body")

        face_tabs = qt.QtWidgets.QTabWidget()
        main_tabs.addTab(face_tabs, "Face")
                
        #############################################
        # Util tabs
        #############################################
        UTIL_MODULES = [
           ("Add Control", widget_addctrl.AddControlWidget)

        ]
        for label, widget_cls in UTIL_MODULES:
            util_tabs.addTab(widget_cls(), label)

        #############################################
        # Body tabs
        #############################################
        BODY_MODULES = [
            ("Spine", widget_spine.Spine1Widget),
            ("Head", widget_head.HeadWidget),
            ("Clavicle", widget_clavicle.ClavicleWidget),
            ("Arm", widget_arm.ArmWidget),
            ("Hand", widget_hand.HandWidget),
            ("Leg Foot", widget_legfoot.LegFootWidget),
            ("Leg Reverse Foot", widget_legrevfoot.LegRevFootWidget),
        ]

        
        for label, widget_cls in BODY_MODULES:
            body_tabs.addTab(widget_cls(), label)
        #############################################
        # Face tabs
        #############################################
        FACE_MODULES = [
            ("Mouth", widget_mouth.MouthWidget),
            ("Eyeball",  widget_eyeball.Widget),
            ("Eyelid",  widget_eyelid.Widget),
            ("Eyebrow", widget_eyebrow.EyebrowWidget)
        ]

        
        for label, widget_cls in FACE_MODULES:
            face_tabs.addTab(widget_cls(), label)


def show():
    main_window = MainWindow(parent=maya_window.get())
    main_window.show()