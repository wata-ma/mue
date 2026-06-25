import enum

from maya import cmds

import glob
import json
from collections import OrderedDict


class OverrideColor(enum.Enum):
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


def set_shapes_color(color: OverrideColor, control):
    control.overrideEnabled.set(1)
    control.overrideColor.set(color.value)


def apply_to_control(control, curve_json_ls, shape_name="hexagon_plane"):
    for curve_json in curve_json_ls:
        create_transform_curve_from_json(curve_json)
    shapes = cmds.listRelatives(shape_name, children=True, shapes=True)
    cmds.parent(shapes, control, s=True, r=True)
    for s in shapes:
        cmds.rename(s, control.name() + "Shape")
    cmds.delete(shape_name)


def import_curve_shapes_from_json(curve_info_json, transform_curve_name):
    with open(f"{curve_info_json}", "r") as f:
        jsn = json.load(f)[0]
        curve_name = jsn["name"]
        if jsn["form"] == 0:
            per = False
        else:
            per = True
        cmds.curve(
            name=transform_curve_name,
            per=per,
            p=jsn["points"],
            d=jsn["degree"],
            k=jsn["knots"])
        return cmds.listRelatives(transform_curve_name, shapes=True, children=True)


def export_curve_shape_to_json(json_path, curve_shape):
    """シーン内のcurve_shape の情報をjson ファイルとして保存する。

    Args:
        curve_dir (Path): JSONファイルの保存先ファイル（拡張子あり）。
        curve_shape (str): カーブシェイプノード名。
    """

    with open(json_path, "w") as f:
        node = OrderedDict([("name", curve_shape),
                            ("form", _form(curve_shape)),
                            ("degree", _degree(curve_shape)),
                            ("points", _controlPoints(curve_shape)),
                            ("knots", _knotVector(curve_shape))])
        json.dump([node], f, indent=4)


def create_transform_curve_from_json(curve_info_json):
    with open(f"{curve_info_json}", "r") as f:
        jsn = json.load(f)[0]
        curve_name = jsn["name"]
        if jsn["form"] == 0:
            per = False
        else:
            per = True
        if cmds.objExists(curve_name):
            curve_name_tmp = curve_name + "TMP"
            cmds.curve(
                name=curve_name_tmp,
                per=per,
                p=jsn["points"],
                d=jsn["degree"],
                k=jsn["knots"])
            shapes = cmds.listRelatives(curve_name_tmp, shapes=True, children=True)
            cmds.parent(shapes, curve_name, s=True, r=True)
            cmds.delete(curve_name_tmp)
        else:
            cmds.curve(
                name=curve_name,
                per=per,
                p=jsn["points"],
                d=jsn["degree"],
                k=jsn["knots"])
        shapes = cmds.listRelatives(curve_name, shapes=True, children=True)
        for shape in shapes:
            cmds.rename(shape, curve_name + "Shape")


def get_curve_info_json_files(path) -> list:
    return glob.glob(path + "\\*")

    





def _controlPoints(nurbsCurve) -> list:
    curve_info_node = "curveInfo"
    cmds.createNode("curveInfo", name=curve_info_node)
    cmds.connectAttr(nurbsCurve + ".local", curve_info_node + ".inputCurve" )
    control_points = cmds.getAttr(curve_info_node + ".controlPoints[*]")
    cmds.delete(curve_info_node)
    return control_points
def _degree(nurbsCurve):
    return cmds.getAttr(nurbsCurve + ".degree")


def _form(nurbsCurve):
    return cmds.getAttr(nurbsCurve + ".form")


def _knotVector(nurbsCurve) -> list:
    curve_info_node = "tmp"
    cmds.createNode("curveInfo", name=curve_info_node)
    cmds.connectAttr(nurbsCurve + ".worldSpace", curve_info_node + ".inputCurve" )
    knots = cmds.getAttr(curve_info_node + ".knots[*]")
    cmds.delete(curve_info_node)
    return knots


