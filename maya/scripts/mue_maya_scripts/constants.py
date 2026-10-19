from enum import Enum


class Tolerance:
    POSITION = 1e-2
    SCALE = 1e-2
    ROTATION = 1e-2
    AXIS_DOT = 1e-2

class XYZ(Enum):
    X = 0
    Y = 1
    Z = 2


class PrimaryAxis(Enum):
    POSITIVE_X = 0
    NEGATIVE_X = 1
    POSITIVE_Y = 2
    NEGATIVE_Y = 3
    POSITIVE_Z = 4
    NEGATIVE_Z = 5

class SecondaryAxis(Enum):
    POSITIVE_Y = 0
    NEGATIVE_Y = 1
    POSITIVE_Z = 2
    NEGATIVE_Z = 3


class OverrideColor(Enum):
    BLACK = 1  
    DARK_GRAY = 2
    GRAY = 3
    DARK_RED = 4
    DEFAULT = 5
    BLUE = 6
    GREEN = 7
    # BLACK = 8
    PURPLE = 9
    BROWN = 10
    DARK_BROWN = 11
    RED = 13
    DARK_BLUE = 15
    WHITE = 16
    YELLOW = 17
    LIGHT_BLUE = 18
    DARK_YELLOW = 25
    YELLOW_GREEN = 26


class RGB(Enum):

    BLUE = (0, 0, 1)

    RED = (1, 0, 0)
