from __future__ import annotations

from maya import cmds


def connect_attr_xyz(srcAttr, dstAttr):
    for i in ["X", "Y", "Z"]:
        cmds.connectAttr(srcAttr + i, dstAttr + i)