import sys
import os

import unreal

import mue_editor_menu


mue_editor_menu.register_menu()

python_path = os.path.join(
    unreal.Paths.project_plugins_dir(),
    "MUE_UE",
    "Content",
    "Python"
)

if python_path not in sys.path:
    sys.path.append(python_path)