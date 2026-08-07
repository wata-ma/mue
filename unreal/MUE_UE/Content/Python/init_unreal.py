import sys
import unreal
import os


python_path = os.path.join(
    unreal.Paths.project_plugins_dir(),
    "MUE_UE",
    "Content",
    "Python"
)

if python_path not in sys.path:
    sys.path.append(python_path)