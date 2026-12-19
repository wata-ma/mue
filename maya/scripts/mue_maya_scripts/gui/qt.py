try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

try:
  from shiboken6 import wrapInstance
except ImportError:
  from shiboken2 import wrapInstance

try:
  from PySide6 import QtCore
except ImportError:
  from PySide2 import QtCore
