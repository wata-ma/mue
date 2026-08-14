from pathlib import Path
import json

try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets


from . import naming_settings
from . import naming

class Widget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(Widget, self).__init__(*args, **kwargs)
        self.__dir_path_box = QtWidgets.QLineEdit()
        self.__dir_path_box.setReadOnly(True)

        self.__select_dir_btn = QtWidgets.QPushButton("Browse")
        self.__select_dir_btn.clicked.connect(self.__on_select_dir_clicked)

        select_dir_widget = QtWidgets.QWidget()
        select_dir_layout = QtWidgets.QHBoxLayout(select_dir_widget)
        select_dir_layout.setContentsMargins(0, 0, 0, 0)
        select_dir_layout.setSpacing(4)
        select_dir_layout.addWidget(self.__dir_path_box)
        select_dir_layout.addWidget(self.__select_dir_btn)


        self.__left_token_box = QtWidgets.QComboBox()
        self.__left_token_box.addItem("L")
        self.__left_token_box.addItem("l")
        self.__left_token_box.addItem("Left")
        self.__left_token_box.addItem("LEFT")

        self.__right_token_box = QtWidgets.QComboBox()
        self.__right_token_box.addItem("R")
        self.__right_token_box.addItem("r")
        self.__right_token_box.addItem("Right")
        self.__right_token_box.addItem("RIGHT")

        self.__token_style_box = QtWidgets.QComboBox()
        self.__token_style_box.addItem("_token")
        self.__token_style_box.addItem("token_")
        self.__token_style_box.addItem("_token_")
        self.__token_style_box.addItem("token")

        self.__character_name_box = QtWidgets.QLineEdit()
        self.__character_name_box.setFixedWidth(100)
        self.__save_btn = QtWidgets.QPushButton("Save")
        self.__save_btn.clicked.connect(self.__on_save_clicked)


        self.__browse_file_btn = QtWidgets.QPushButton("Browse")
        self.__browse_file_btn.clicked.connect(self.__on_browse_clicked)
      

        self.__naming_settings_file_path_box = QtWidgets.QLineEdit()
        self.__naming_settings_file_path_box.setReadOnly(True)
        self.__naming_settings_file_path_box.setPlaceholderText(
           "Exported naming settings file will be shown here."
           )


        #------------------------------------------------------------------------------------------
        # layout
        #------------------------------------------------------------------------------------------
        main_layout = QtWidgets.QFormLayout(self)
        main_layout.addRow("Directory Path", select_dir_widget)
        main_layout.addRow("Character Name", self.__character_name_box)
        name_settings_grp = QtWidgets.QGroupBox("Name Settings")
        name_settings_layout = QtWidgets.QFormLayout()
        name_settings_layout.addRow("Left Token", self.__left_token_box)        
        name_settings_layout.addRow("Right Token", self.__right_token_box)
        name_settings_layout.addRow("Token Style", self.__token_style_box)
        name_settings_layout.addRow("Name Settings Path", self.__naming_settings_file_path_box)
        export_browse_widget = QtWidgets.QWidget()
        export_browse_layout = QtWidgets.QHBoxLayout(export_browse_widget)
        export_browse_layout.addWidget(self.__save_btn)
        export_browse_layout.addWidget(self.__browse_file_btn)
        name_settings_layout.addRow(export_browse_widget)           
        name_settings_grp.setLayout(name_settings_layout)
        main_layout.addRow(name_settings_grp)
        try:
            self.__initialize_value()
        except:
           pass
        
        self.__save_dir_path()

    def __initialize_value(self):
         with open(Path(__file__).parent / "ui_data.json", "r" ) as f:
               data = json.load(f)
         self.__dir_path_box.setText(data["dir_path"])
         self.__character_name_box.setText(data["character_name"])
         self.__left_token_box.setCurrentIndex(data["left_token"])
         self.__right_token_box.setCurrentIndex(data["right_token"])         
         self.__token_style_box.setCurrentIndex(data["token_style"])
         self.__naming_settings_file_path_box.setText(data["name_settings_path"])


    def __save_dir_path(self):
      data = {
         "dir_path": self.__dir_path_box.text(),
      }
      data_path = Path(__file__).parent.parent / "settings_path.json"
      with open(data_path, "w", encoding="utf-8") as f:
         json.dump(
               data,
               f,
               indent=4,
               ensure_ascii=False)
         

    def __on_select_dir_clicked(self):
        path = QtWidgets.QFileDialog.getExistingDirectory(
            self,
            "Select Directory",
            "",               # 初期ディレクトリ
        )

        if path:  # キャンセルされていなければ
           self.__dir_path_box.setText(path)
           self.__save_dir_path()

    @property
    def token_style(self):
        if self.__token_style_box.currentIndex() == 0:
           return naming_settings.TokenStyle.AFTER_UNDERSCORE
        if self.__token_style_box.currentIndex() == 1:
           return naming_settings.TokenStyle.BEFORE_UNDERSCORE
        if self.__token_style_box.currentIndex() == 2:
           return naming_settings.TokenStyle.SURROUNDED_BY_UNDERSCORES
        if self.__token_style_box.currentIndex() == 3:
            return naming_settings.TokenStyle.NO_UNDERSCORE

    @property
    def left_token(self):
         if self.__left_token_box.currentIndex() == 0:
            return naming_settings.LeftToken.L
         if self.__left_token_box.currentIndex() == 1:
            return naming_settings.LeftToken.l
         if self.__left_token_box.currentIndex() == 2:
            return naming_settings.LeftToken.Left
         if self.__left_token_box.currentIndex() == 3:
            return naming_settings.LeftToken.LEFT
                  
    @property
    def right_token(self):
         i = self.__left_token_box.currentIndex()
         if i == 0:
            return naming_settings.RightToken.R
         if i == 1:
            return naming_settings.RightToken.r
         if i == 2:
            return naming_settings.RightToken.Right
         if i == 3:
            return naming_settings.RightToken.RIGHT
                 
    def __on_save_clicked(self):
        character_name = self.__character_name_box.text()
        dir_path = self.__dir_path_box.text()
        token_style = self.token_style
        left_token = self.left_token
        right_token = self.right_token

        path = naming_settings.export(character_name, dir_path, token_style, left_token, right_token)
        self.__naming_settings_file_path_box.setText(str(path))

        
        save_ui_data(
            dir_path,
            character_name,
            self.__left_token_box.currentIndex(),
            self.__right_token_box.currentIndex(),
            self.__token_style_box.currentIndex(),
            str(path))

   
    def __on_browse_clicked(self):
      path, _ = QtWidgets.QFileDialog.getOpenFileName(
         self,
         "Import Settings File",
         "",  # 初期ディレクトリ
         "Settings Files (*.json);;All Files (*)"
      )

      if path:  # キャンセルされていなければ
         self.__naming_settings_file_path_box.setText(path)

         split_path = path.split("/")
         dir_path = "/".join(split_path[:-1])
         self.__dir_path_box.setText(dir_path)
         character_name = split_path[-1].split("_")[0]
         self.__character_name_box.setText(character_name)   
    @property
    def naming_settings_file_path(self):
       return self.__naming_settings_file_path_box.text()
    
    @property
    def settings_dir_path(self):
       return self.__dir_path_box.text()
    
    @property
    def Naming(self):
       return naming.Naming(self.naming_settings_file_path)


def save_ui_data(
      dir_path,
      character_name,
      left_token_index,
      right_token_index,
      token_style_index,
      naming_settings_file_path):

    data = {
        "dir_path": dir_path,
        "character_name": character_name,
        "left_token": left_token_index,
        "right_token": right_token_index,
        "token_style": token_style_index, 
        "name_settings_path": naming_settings_file_path
    }
    data_path = Path(__file__).parent / "widget_settings_data.json"
    with open(data_path, "w", encoding="utf-8") as f:
        json.dump(
            data,
            f,
            indent=4,
            ensure_ascii=False)
        