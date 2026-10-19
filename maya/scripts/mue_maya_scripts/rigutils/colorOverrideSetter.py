from PySide2 import QtWidgets
import gui
import colorOverride


def show():
    ow = OptionWidget()
    window = gui.MainWindow("Dag Node Color", ow)
    window.show()


class OptionWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(OptionWidget, self).__init__(*args, **kwargs)
        mainLayout = QtWidgets.QGridLayout(self)
        
        self.__red = QtWidgets.QPushButton("")
        self.__red.setStyleSheet("background-color: red;")
        self.__red.clicked.connect(self.change_red)
        mainLayout.addWidget(self.__red, 0, 0)
    
        self.__dark_red = QtWidgets.QPushButton("")
        self.__dark_red.setStyleSheet("background-color: darkred;")
        self.__dark_red.clicked.connect(self.change_dark_red)
        mainLayout.addWidget(self.__dark_red, 0, 1)
        
        self.__sky_blue = QtWidgets.QPushButton("")
        self.__sky_blue.setStyleSheet("background-color: skyblue;")
        self.__sky_blue.clicked.connect(self.change_sky_blue)
        mainLayout.addWidget(self.__sky_blue, 1, 0)
        
        self.__blue = QtWidgets.QPushButton("")
        self.__blue.setStyleSheet("background-color: blue;")
        self.__blue.clicked.connect(self.change_blue)
        mainLayout.addWidget(self.__blue, 1, 1)
        
        self.__yellow = QtWidgets.QPushButton("")
        self.__yellow.setStyleSheet("background-color: yellow;")
        self.__yellow.clicked.connect(self.change_yellow)
        mainLayout.addWidget(self.__yellow, 2, 0)
        
        self.__dark_khaki = QtWidgets.QPushButton("")
        self.__dark_khaki.setStyleSheet("background-color: darkkhaki;")
        self.__dark_khaki.clicked.connect(self.change_dark_khaki)
        mainLayout.addWidget(self.__dark_khaki, 2, 1)


    def change_red(self):
        colorOverride.set(colorOverride.OverrideColor.RED.value)


    def change_dark_red(self):
        colorOverride.set(colorOverride.OverrideColor.DARK_RED.value)


    def change_sky_blue(self):
        colorOverride.set(colorOverride.OverrideColor.LIGHT_BLUE.value)


    def change_blue(self):
        colorOverride.set(colorOverride.OverrideColor.BLUE.value)


    def change_yellow(self):
        colorOverride.set(colorOverride.OverrideColor.YELLOW.value)


    def change_dark_khaki(self):
        colorOverride.set(colorOverride.OverrideColor.DARK_YELLOW.value)


    def apply(self):
        pass
