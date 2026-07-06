import enum
import json
from pathlib import Path
from collections import OrderedDict

from maya import cmds
import maya.api.OpenMaya as om2

import cymel.main as cm

import mue_maya_scripts.utils.transform as mue_transform


def get_curve_dir_path(world_axis=False):
    if world_axis:
        return (
        Path(__file__).resolve().parent
        / "curves"
        / "world_axis"
    )
    return (
        Path(__file__).resolve().parent
        / "curves"
    )


def get_curve_json_path(curve_name, world_axis=False):
    return get_curve_dir_path(world_axis) / (curve_name + ".json")


# ----------------------------------------------------------
# 
# ----------------------------------------------------------


def apply_to_control(ctrl: cm.nt.Transform, curve_name, scale=(1.0, 1.0, 1.0), world_axis=False):
    """
    # TODO
    Primary axis がneg x なら、
    スケールX にマイナスX
    """
    json_path = get_curve_json_path(curve_name, world_axis)
    curve_transform = import_from_json(json_path)
    shape = cmds.listRelatives(curve_transform, children=True, shapes=True)[0]    
    shape = cm.O(cmds.rename(shape, ctrl.name() + "Shape"))

    cmds.setAttr(curve_transform + ".scale", *scale)
    cmds.makeIdentity(curve_transform, apply=True)

    tx = ctrl.getMatrix(ws=True).asT().x
    epsilon = 1e-6
    if world_axis:
        attach_shape_keep_orientation(shape, ctrl.name())
    else:
        cmds.parent(shape, ctrl.name(), s=True, r=True)
    cmds.delete(curve_transform)
    if tx > epsilon:
        set_shapes_color(OverrideColor.BLUE, shape)    
        return
    elif tx < -epsilon:
        set_shapes_color(OverrideColor.RED, shape)
        return
    set_shapes_color(OverrideColor.YELLOW, shape)


def attach_shape_keep_orientation(shape: str, ctrl: str):
    """
    curve_transform の見た目の向きを維持したまま
    shape を ctrl に移植する。

    ・位置 → ctrl
    ・向き → curve のまま
    """

    curve_transform = cmds.listRelatives(
        shape, parent=True
    )[0]

    # ワールド行列取得
    curve_mat = om2.MMatrix(
        cmds.getAttr(f"{curve_transform}.worldMatrix[0]")
    )

    ctrl_mat = om2.MMatrix(
        cmds.getAttr(f"{ctrl}.worldMatrix[0]")
    )

    # 回転のみ取得
    curve_rot = om2.MTransformationMatrix(curve_mat).asRotateMatrix()
    ctrl_rot = om2.MTransformationMatrix(ctrl_mat).asRotateMatrix()

    # curveの向きをctrl空間へ焼き込むための差分
    rot_offset = curve_rot * ctrl_rot.inverse()


    cvs = cmds.ls(f"{shape}.cv[*]", fl=True)

    for cv in cvs:

        pos = cmds.xform(cv, q=True, os=True, t=True)

        p = om2.MPoint(pos)
        p *= rot_offset

        cmds.xform(
            cv,
            os=True,
            t=(p.x, p.y, p.z)
        )

    cmds.parent(shape, ctrl, s=True, r=True)


def mirror_shape(shape: str):
    cvs = cmds.ls(shape + ".cv[*]", fl=True)

    for cv in cvs:
        x, y, z = cmds.xform(cv, q=True, os=True, t=True)
        cmds.xform(cv, os=True, t=(-x, y, z))


def duplicate_and_mirror_shape(ctrl_left: str, ctrl_right):
    dup_transform_curve = ctrl_left + "_DUP"
    mue_transform.duplicate_transform(ctrl_left, dup_transform_curve)
    
    dup_nurbs_curve = cmds.listRelatives(dup_transform_curve, shapes=True, children=True)[0]
    mirror_shape(dup_nurbs_curve)
    attach_shape_keep_orientation(dup_transform_curve, ctrl_right)
    result_nurbs_curve = dup_nurbs_curve.replace("_l1", "_r")
    cmds.rename(dup_nurbs_curve, result_nurbs_curve)
    cmds.delete(dup_transform_curve)
    return result_nurbs_curve



def is_negative_x_joint(joint: str) -> bool:
    """
    Joint のローカルX軸が子方向を向いているか調べる。

    Returns:
        True  : -X が子方向
        False : +X が子方向
    """
    children = cmds.listRelatives(joint, children=True, type="joint") or []

    if not children:
        raise RuntimeError(f"{joint} has no child joint.")

    child = children[0]

    # Joint のワールド行列
    mat = om2.MMatrix(cmds.getAttr(f"{joint}.worldMatrix[0]"))

    # Joint のローカルX軸（ワールド空間）
    x_axis = om2.MVector(mat[0], mat[1], mat[2]).normal()

    # Joint → Child 方向
    joint_pos = om2.MVector(cmds.xform(joint, q=True, ws=True, t=True))
    child_pos = om2.MVector(cmds.xform(child, q=True, ws=True, t=True))

    child_dir = (child_pos - joint_pos).normal()

    # 内積
    dot = x_axis * child_dir

    return dot < 0


def import_from_json(curve_info_json):
    with open(f"{curve_info_json}", "r") as f:
        jsn = json.load(f)[0]
        if jsn["form"] == 0:
            per = False
        else:
            per = True
        return cmds.curve(
            name = curve_info_json.stem,
            per=per,
            p=jsn["points"],
            d=jsn["degree"],
            k=jsn["knots"])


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


def set_shapes_color(color: OverrideColor, shape):
    shape.overrideEnabled.set(1)
    shape.overrideColor.set(color.value)


# ----------------------------------------------------------
# 
# ----------------------------------------------------------
def export_to_json(json_path, curve_shape):
    """シーン内のcurve_shape の情報をjson ファイルとして保存する。

    Args:
        curve_dir (Path): JSONファイルの保存先ファイル（拡張子あり）。
        curve_shape (str): カーブシェイプノード名。
    """

    with open(json_path, "w") as f:
        node = OrderedDict([
            ("form", _form(curve_shape)),
            ("degree", _degree(curve_shape)),
            ("points", _controlPoints(curve_shape)),
            ("knots", _knotVector(curve_shape))])
        json.dump([node], f, indent=4)


def make_json_file(curve_name, world_axis=False):
    dir_path = get_curve_dir_path(world_axis)
    dir_path.mkdir(parents=True, exist_ok=True)
    file_path = dir_path / (curve_name + ".json")
    file_path.touch(exist_ok=True)
    return file_path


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