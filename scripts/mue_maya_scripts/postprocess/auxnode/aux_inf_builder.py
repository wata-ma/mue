try:
    from PySide6 import QtWidgets
except ImportError:
    from PySide2 import QtWidgets

from ...rigmodules import ui
from . import aux_joints_pos_builder
from . import aux_joints_one_axis_builder
from . import aux_joints_three_axis_builder


class MainWindow(QtWidgets.QMainWindow):
    def __init__(self, parent=None, *args, **kwargs):
        super(MainWindow, self).__init__(parent, *args, **kwargs)

        self.setWindowTitle("MUE Set Driven Key Builder")
        self.resize(500, 400)

        # --------------------------------------------------
        # 切り替えるWidget
        # --------------------------------------------------

        self.widget_pos = aux_joints_pos_builder.Widget()
        self.widget_one_axis = aux_joints_one_axis_builder.Widget()
        self.widget_three_axis = aux_joints_three_axis_builder.Widget()

        self.stacked_widget = QtWidgets.QStackedWidget()
        self.stacked_widget.addWidget(self.widget_one_axis)
        self.stacked_widget.addWidget(self.widget_three_axis)
        self.stacked_widget.addWidget(self.widget_pos)
        # --------------------------------------------------
        # 切り替えボタン
        # --------------------------------------------------

        self.one_axis_button = QtWidgets.QPushButton("One Axis")
        self.three_axis_button = QtWidgets.QPushButton("Three Axis")
        self.pos_button = QtWidgets.QPushButton("Position")

        self.one_axis_button.setCheckable(True)
        self.three_axis_button.setCheckable(True)
        self.pos_button.setCheckable(True)

        self.button_group = QtWidgets.QButtonGroup(self)
        self.button_group.setExclusive(True)
        self.button_group.addButton(self.one_axis_button)
        self.button_group.addButton(self.three_axis_button)
        self.button_group.addButton(self.pos_button)

        self.one_axis_button.clicked.connect(
            lambda: self.stacked_widget.setCurrentWidget(
                self.widget_one_axis
            )
        )

        self.three_axis_button.clicked.connect(
            lambda: self.stacked_widget.setCurrentWidget(
                self.widget_three_axis
            )
        )
        self.pos_button.clicked.connect(
            lambda: self.stacked_widget.setCurrentWidget(
                self.widget_pos
            )
        )

        # --------------------------------------------------
        # ボタン部分
        # --------------------------------------------------

        button_layout = QtWidgets.QVBoxLayout()
        button_layout.addWidget(self.one_axis_button)
        button_layout.addWidget(self.three_axis_button)
        button_layout.addWidget(self.pos_button)
        button_layout.addStretch()

        # --------------------------------------------------
        # MainWindowへ配置
        # --------------------------------------------------

        central_widget = QtWidgets.QWidget()
        main_layout = QtWidgets.QHBoxLayout(central_widget)

        main_layout.addLayout(button_layout)
        main_layout.addWidget(self.stacked_widget, 1)

        self.setCentralWidget(central_widget)

        # 初期状態
        self.one_axis_button.setChecked(True)
        self.stacked_widget.setCurrentWidget(self.widget_one_axis)




def show():


    main_window = MainWindow(
        parent=ui.get_maya_main_window()
    )
    main_window.show()