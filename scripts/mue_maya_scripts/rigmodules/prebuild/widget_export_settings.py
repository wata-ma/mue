from traceback import format_list

from maya import cmds
try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import cymel.main as cm


from . import naming_settings
from . import naming

class Widget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(Widget, self).__init__(*args, **kwargs)

        self.left_token_box = QtWidgets.QComboBox()
        self.left_token_box.addItem("L")
        self.left_token_box.addItem("l")
        self.left_token_box.addItem("Left")
        self.left_token_box.addItem("LEFT")

        self.right_token_box = QtWidgets.QComboBox()
        self.right_token_box.addItem("R")
        self.right_token_box.addItem("r")
        self.right_token_box.addItem("Right")
        self.right_token_box.addItem("RIGHT")

        self.token_style_box = QtWidgets.QComboBox()
        self.token_style_box.addItem("_token")
        self.token_style_box.addItem("token_")
        self.token_style_box.addItem("_token_")
        self.token_style_box.addItem("token")

        self.dir_path_box = QtWidgets.QLineEdit()
        self.dir_path_box.setReadOnly(True)

        self.select_dir_btn = QtWidgets.QPushButton("Browse")
        self.select_dir_btn.clicked.connect(self.select_directory)

        select_dir_widget = QtWidgets.QWidget()
        select_dir_layout = QtWidgets.QHBoxLayout(select_dir_widget)
        select_dir_layout.setContentsMargins(0, 0, 0, 0)
        select_dir_layout.setSpacing(4)
        select_dir_layout.addWidget(self.dir_path_box)
        select_dir_layout.addWidget(self.select_dir_btn)



        self.character_name_box = QtWidgets.QLineEdit()
        self.character_name_box.setFixedWidth(100)
        self.export_btn = QtWidgets.QPushButton("Export")
        self.export_btn.clicked.connect(self.export)


        self.import_file_btn = QtWidgets.QPushButton("Browse")
        self.import_file_btn.clicked.connect(self.import_file)
      

        self.settings_file_path_box = QtWidgets.QLineEdit()
        self.settings_file_path_box.setReadOnly(True)
        self.settings_file_path_box.setPlaceholderText(
           "Exported settings file will be shown here."
           )





        main_layout = QtWidgets.QFormLayout(self)
        main_layout.addRow("Directory Path", select_dir_widget)
        main_layout.addRow("Character Name", self.character_name_box)





        name_settings_grp = QtWidgets.QGroupBox("Name Settings")


        name_settings_layout = QtWidgets.QFormLayout()

        name_settings_layout.addRow("Left Token", self.left_token_box)        
        name_settings_layout.addRow("Right Token", self.right_token_box)
        name_settings_layout.addRow("Token Style", self.token_style_box)
        name_settings_layout.addRow("Name Settings Path", self.settings_file_path_box)

        export_browse_widget = QtWidgets.QWidget()
        export_browse_layout = QtWidgets.QHBoxLayout(export_browse_widget)
        export_browse_layout.addWidget(self.export_btn)
        export_browse_layout.addWidget(self.import_file_btn)
        name_settings_layout.addRow(export_browse_widget)

                        
        name_settings_grp.setLayout(name_settings_layout)


        main_layout.addRow(name_settings_grp)
        
    def select_directory(self):
        path = QtWidgets.QFileDialog.getExistingDirectory(
            self,
            "Select Directory",
            "",               # 初期ディレクトリ
        )

        if path:  # キャンセルされていなければ
           self.dir_path_box.setText(path)

    @property
    def token_style(self):
        if self.token_style_box.currentIndex() == 0:
           return naming_settings.TokenStyle.AFTER_UNDERSCORE
        if self.token_style_box.currentIndex() == 1:
           return naming_settings.TokenStyle.BEFORE_UNDERSCORE
        if self.token_style_box.currentIndex() == 2:
           return naming_settings.TokenStyle.SURROUNDED_BY_UNDERSCORES
        if self.token_style_box.currentIndex() == 3:
            return naming_settings.TokenStyle.NO_UNDERSCORE

    @property
    def left_token(self):
        if self.left_token_box.currentIndex() == 0:
           return naming_settings.LeftToken.L
        if self.left_token_box.currentIndex() == 1:
           return naming_settings.LeftToken.l
        if self.left_token_box.currentIndex() == 2:
           return naming_settings.LeftToken.Left
        if self.left_token_box.currentIndex() == 3:
           return naming_settings.LeftToken.LEFT
                
    @property
    def right_token(self):
        i = self.left_token_box.currentIndex()
        if i == 0:
           return naming_settings.RightToken.R
        if i == 1:
           return naming_settings.RightToken.r
        if i == 2:
           return naming_settings.RightToken.Right
        if i == 3:
           return naming_settings.RightToken.RIGHT
                 
    def export(self):
       character_name = self.character_name_box.text()
       dir_path = self.dir_path_box.text()
       token_style = self.token_style
       left_token = self.left_token
       right_token = self.right_token
              
       path = naming_settings.export(character_name, dir_path, token_style, left_token, right_token)
       self.settings_file_path_box.setText(str(path))
   
    def import_file(self):
      path, _ = QtWidgets.QFileDialog.getOpenFileName(
         self,
         "Import Settings File",
         "",  # 初期ディレクトリ
         "Settings Files (*.json);;All Files (*)"
      )

      if path:  # キャンセルされていなければ
         self.settings_file_path_box.setText(path)
   
    @property
    def settings_file_path(self):
       return self.settings_file_path_box.text()

    @property
    def Naming(self):
       return naming.Naming(self.settings_file_path)