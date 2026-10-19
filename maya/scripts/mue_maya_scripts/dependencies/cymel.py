from maya import cmds

from mue_maya_scripts._vendor.cymel import core as _core


O = _core.O
Matrix = _core.Matrix
M = Matrix
E = _core.E
Plug = _core.Plug
Vector = _core.Vector

nt = _core.nodetypes


def selection():
    return [
        O(node)
        for node in cmds.ls(selection=True, long=True) or []
    ]