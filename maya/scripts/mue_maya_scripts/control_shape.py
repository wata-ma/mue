import enum
import json
from pathlib import Path
from collections import OrderedDict

import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from .import control

from .rigutils import naming as mue_naming
from .rigutils import transform as transform

class CurveNameBase(enum.Enum):
    pass
class CurveName(CurveNameBase):
    CUBE = "cube"    
    CUBOID_FLAT = "cuboid_flat"
    CUBOID_TALL = "cuboid_tall"    
    IK_EFFECTOR = "ik_effector"
    
    OCTAGON_Y = "octagon_y"
    OCTAGON = "octagon"
    POLE_VECTOR = "pole_vector"
    
    SQUARE_Y = "square_y"
    SQUARE = "square"


    BRACKET_CROSS = "bracket_cross"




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


def apply_to_control(
    ctrl: control.Control,
    curve_name,
    scale=(1.0, 1.0, 1.0),
    offset=(0, 0, 0),
    world_axis=False,
    mirror_from_left=True) -> cm.nt.Shape:
    """_summary_

    Args:
        ctrl (cm.nt.Transform): _description_
        curve_name (_type_): _description_
        naming (_type_): _description_
        scale (tuple, optional): _description_. Defaults to (1.0, 1.0, 1.0).
        offset (tuple, optional): _description_. Defaults to (0, 0, 0).
        world_axis (bool, optional): _description_. Defaults to False.
        mirror_from_left (bool, optional): _description_. Defaults to True.

    Returns:
        cm.nt.Shape: _description_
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
    ctrl_name = ctrl.name()

    if mirror_from_left:
        is_right = mue_naming.is_right(ctrl_name)
        if is_right:
            right_ctrl_name = ctrl.name()
            left_ctrl_name = mue_naming.swap_side(right_ctrl_name)
            if cmds.objExists(left_ctrl_name):
                shape = duplicate_and_mirror_shape(left_ctrl_name, cm.O(right_ctrl_name))
            else:
                cmds.parent(shape, ctrl.name(), s=True, r=True)

        else:
            cmds.parent(shape, ctrl.name(), s=True, r=True)
    else:
        cmds.parent(shape, ctrl.name(), s=True, r=True)

    cmds.delete(curve_transform)
    if tx > epsilon:
        set_shapes_color(OverrideColor.BLUE, shape)    
        return shape
    elif tx < -epsilon:
        set_shapes_color(OverrideColor.RED, shape)
        return shape
    set_shapes_color(OverrideColor.YELLOW, shape)
    return shape




def mirror_shape(shape):
    cvs = cmds.ls(shape.name() + ".cv[*]", fl=True)

    for cv in cvs:
        x, y, z = cmds.xform(cv, q=True, ws=True, t=True)
        cmds.xform(cv, ws=True, t=(-x, y, z))
        


def duplicate_and_mirror_shape(ctrl_left: str, ctrl_right):
    # わざわざ新たなノードを作るのは、transformLimits がセットされた状態で複製されると、
    # makeIdentity する際、シェイプが正しくミラーされない。

    ctrl_left_dup = cm.O(cmds.createNode("transform", name=ctrl_left + "DUP"))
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
    result_nurbs_curve = mue_naming.swap_side(ctrl_left_dup_shape.name()).replace("DUPShape", "")
    
    cmds.delete(ctrl_left_dup)
    
    return cm.O(ctrl_left_dup_shape.rename(result_nurbs_curve))


def _duplicate_shape(transform_curve: str, suffix="DUPShape"):
    dup_transform_curve = transform_curve + "_DUP"

    duplicate(
        transform_curve,
        dup_transform_curve,
    )

    dup_nurbs_curve = cmds.listRelatives(
        dup_transform_curve,
        shapes=True,
        children=True,
    )[0]

    cmds.parent(
        dup_nurbs_curve,
        transform_curve,
        shape=True,
        relative=True,
    )

    result_nurbs_curve = dup_nurbs_curve.replace(
        "_DUP",
        suffix,
    )

    result_nurbs_curve = cmds.rename(
        dup_nurbs_curve,
        result_nurbs_curve,
    )

    transform.delete(dup_transform_curve)

    return result_nurbs_curve


def duplicate(transform_curve: str, name: str):
    """
    TransformとそのShapeを複製する。
    子Transform階層は複製しない。
    """
    if cmds.objExists(name):
        return

    duplicated = cmds.duplicate(
        transform_curve,
        name=name,
        renameChildren=True,
    )[0]

    children = cmds.listRelatives(
        duplicated,
        children=True,
        fullPath=True,
    ) or []

    for child in children:
        if cmds.nodeType(child) in ("transform", "joint"):
            cmds.delete(child)

    return cm.O(duplicated)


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


def get_offset(ctrl_shape):
    return cmds.objectCenter(ctrl_shape, local=True)


def get_rgb(ctrl_shape: str):
    index = cmds.getAttr(ctrl_shape + ".overrideColor")
    return list(cmds.colorIndex(index, query=True))


def get_scale(ctrl_shape, shape_name):
    """_summary_

    Args:
        ctrl_shape (cm.nt.NurbsCurve): _description_

    Returns:
        _type_: _description_
    """
    path = get_curve_json_path(shape_name, False)

    orig_curve = import_from_json(path)
    try:
        orig_shape = cm.O(cmds.listRelatives(orig_curve)[0])

        ctrl_size = _get_size(ctrl_shape)
        orig_size = _get_size(orig_shape)

        return tuple(
            current / original if original != 0 else 1
            for current, original in zip(ctrl_size, orig_size)
        )
    finally:
        cmds.delete(orig_curve)


def _get_size(ctrl_shape):
    """_summary_

    Args:
        ctrl_shape (cm.nt.NurbsCurve): _description_

    Returns:
        _type_: _description_
    """
    bb = ctrl_shape.boundingBox(ws=False)

    return tuple(
        clean_size(size)
        for size in (
            bb.width(),
            bb.height(),
            bb.depth(),
        )
    )


def clean_size(value, epsilon=1e-6):
    return 0.0 if abs(value) < epsilon else value