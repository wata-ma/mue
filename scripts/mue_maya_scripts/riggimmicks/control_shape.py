from maya import cmds

import glob
import json
from pathlib import Path
from collections import OrderedDict


def apply(control, curve_json_ls, shape_name="hexagon_plane"):
    for curve_json in curve_json_ls:
        create_transform_curve_from_json(curve_json)
    shapes = cmds.listRelatives(shape_name, children=True, shapes=True)
    cmds.parent(shapes, control, s=True, r=True)
    for s in shapes:
        cmds.rename(s, control.name() + "Shape")
    cmds.delete(shape_name)

def get_curve_info_json_files(path) -> list:
    return glob.glob(path + "\\*")
    
def create_transform_curve_from_json(curve_info_json, transform_curve_name):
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
                name=transform_curve_name,
                per=per,
                p=jsn["points"],
                d=jsn["degree"],
                k=jsn["knots"])
        shapes = cmds.listRelatives(curve_name, shapes=True, children=True)
        for shape in shapes:
            cmds.rename(shape, curve_name + "Shape")


def module_curve_json_paths(module="root") -> list[Path]:
    module_curves_dir = module_curve_dir_paths(module)
    curves_json = []
    for module_curve_dir in module_curves_dir:
        curves_json.extend(module_curve_dir.rglob("*.json"))
    return curves_json


def module_curve_dir_paths(module="root"):
    curves_dir = Path(__file__).resolve().parent / "curves"
    module_dir = curves_dir / "modules" / module
    module_curves_dir = [p for p in module_dir.iterdir() if p.is_dir()]
    return module_curves_dir


def export_curve_shape_to_json(curve_dir, file_name, curve_shape):
    """シーン内のcurve_shape の情報をjson ファイルとして保存する。

    Args:
        curve_dir (Path): JSONファイルの保存先ディレクトリ。
        file_name (str): 保存するファイル名（拡張子なし）。
        curve_shape (str): カーブシェイプノード名。
    """

    curve_info_json = curve_dir / (file_name + ".json")
    with open(curve_info_json, "w") as f:
        node = OrderedDict([("name", curve_shape),
                            ("form", _form(curve_shape)),
                            ("degree", _degree(curve_shape)),
                            ("points", _controlPoints(curve_shape)),
                            ("knots", _knotVector(curve_shape))])
        json.dump([node], f, indent=4)




def _controlPoints(nurbsCurve) -> list:
    curve_info_node = "curveInfo"
    cmds.createNode("curveInfo", name=curve_info_node)
    cmds.connectAttr(nurbsCurve + ".worldSpace", curve_info_node + ".inputCurve" )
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


