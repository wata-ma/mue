import enum
import json
from pathlib import Path
from collections import OrderedDict

from maya import cmds
import maya.api.OpenMaya as om2

import cymel.main as cm

import mue_maya_scripts.rigutils.transform as transform

import enum
class CurveNameBase(enum.Enum):
    pass
class CurveName(CurveNameBase):
    SQUARE = "square"
    OCTAGON = "octagon"
    CUBE = "cube"
    CUBOID_FLAT = "cuboid_flat"
    CUBOID_TALL = "cuboid_tall"
    BRACKET_CROSS = "bracket_cross"
    IK_EFFECTOR = "ik_effector"
    POLE_VECTOR = "pole_vector"


class CurveNameWorldAxis(CurveNameBase):
    ARROW_X_NEG = "arrow_x_neg"
    ARROW_Y_NEG = "arrow_y_neg"
    #ARROW_Z_NEG = "arrow_z_neg"

    ARROW_X_POS = "arrow_x_pos"
    ARROW_Y_POS = "arrow_y_pos"
    #ARROW_Z_POS = "arrow_z_pos"

    OCTAGON_Z = "octagon_z"
    SQUARE_Z = "square_z"

class CurveSizePresets(enum.Enum):
    DEFAULT = ("default", (1, 1, 1))
    HIP = ("hip", (20, 20, 20))
    NECK = ("neck", (15, 15, 15))
    HEAD = ("head", (20, 20, 20))

    @property
    def size(self):
        return self.value[1]
    

def _get_curve_dir_path(world_axis=False):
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
    return _get_curve_dir_path(world_axis) / (curve_name + ".json")


# ----------------------------------------------------------
# 
# ----------------------------------------------------------


def apply_to_control(ctrl: cm.nt.Transform, curve_name, naming, scale=(1.0, 1.0, 1.0), offset=(0, 0, 0), world_axis=False, mirror_from_left=True):
    """
    # TODO
    Primary axis がneg x なら、
    スケールX にマイナスX
    """
    json_path = get_curve_json_path(curve_name, world_axis)
    curve_transform = import_from_json(json_path)
    shape = cmds.listRelatives(curve_transform, children=True, shapes=True)[0]    
    shape = cm.O(cmds.rename(shape, ctrl.name() + "Shape"))
    cmds.setAttr(curve_transform + ".translate", *offset)
    cmds.setAttr(curve_transform + ".scale", *scale)
    cmds.makeIdentity(curve_transform, apply=True)

    tx = ctrl.getMatrix(ws=True).asT().x
    epsilon = 1e-4
    target_name = ctrl.name().replace(ctrl.suffix.get(), "")
    if mirror_from_left:
        is_right = naming.is_right(target_name)
        if is_right:
            if cmds.objExists(naming.replace_right_to_left(target_name) + ctrl.suffix.get()):
                shape = duplicate_and_mirror_shape(cm.O(naming.replace_right_to_left(target_name) + ctrl.suffix.get()), ctrl, naming)
            else:
                cmds.parent(shape, ctrl.name(), s=True, r=True)

        else:
            cmds.parent(shape, ctrl.name(), s=True, r=True)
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


    cvs = cmds.ls(f"{shape.name()}.cv[*]", fl=True)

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


def mirror_shape(shape):
    cvs = cmds.ls(shape.name() + ".cv[*]", fl=True)

    for cv in cvs:
        x, y, z = cmds.xform(cv, q=True, ws=True, t=True)
        cmds.xform(cv, ws=True, t=(-x, y, z))
        


def duplicate_and_mirror_shape(ctrl_left: str, ctrl_right, naming):
    # わざわざ新たなノードを作るのは、transformLimits がセットされた状態で複製されると、
    # makeIdentity する際、シェイプが正しくミラーされない。

    ctrl_left_dup = cm.O(cmds.createNode("transform", name=ctrl_left.name() + "DUP"))
    cmds.matchTransform(ctrl_left_dup, ctrl_left)
    ctrl_left_dup_shape = _duplicate_shape(ctrl_left)
    cmds.parent(ctrl_left_dup_shape, ctrl_left_dup, s=True, r=True)
    ctrl_left_dup_shape = cm.nt.Shape(cmds.listRelatives(ctrl_left_dup, shapes=True, children=True)[0])

    cvs = cmds.ls(ctrl_left_dup_shape.name() + ".cv[*]", fl=True)
    for cv in cvs:
        x, y, z = cmds.xform(cv, q=True, ws=True, t=True)
        cmds.xform(cv, ws=True, t=(-x, y, z))

    ctrl_left_dup.setParent(ctrl_right)
    cmds.makeIdentity(ctrl_left_dup, apply=True)
    cmds.makeIdentity(ctrl_left_dup)
    ctrl_left_dup_shape.setParent(ctrl_right, r=True)
    result_nurbs_curve = naming.replace_left_to_right(ctrl_left_dup_shape.name()).replace("DUPShape", "")
    
    cmds.delete(ctrl_left_dup)
    
    return cm.O(ctrl_left_dup_shape.rename(result_nurbs_curve))


def _duplicate_shape(transform_curve: str, suffix = "DUPShape"):
    dup_transform_curve = transform_curve + "_DUP"
    transform.duplicate(transform_curve, dup_transform_curve)
    dup_nurbs_curve = cmds.listRelatives(dup_transform_curve, shapes=True, children=True)[0]
    cmds.parent(dup_nurbs_curve, transform_curve, shape=True, relative=True)
    result_nurbs_curve = dup_nurbs_curve.replace("_DUP", suffix)
    cmds.rename(dup_nurbs_curve, result_nurbs_curve)
    transform.delete(dup_transform_curve)
    return result_nurbs_curve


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
    dir_path = _get_curve_dir_path(world_axis)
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