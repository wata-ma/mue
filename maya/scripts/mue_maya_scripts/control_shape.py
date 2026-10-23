import enum
import json
from pathlib import Path
from collections import OrderedDict

import maya.cmds as cmds

from .dependencies import cymel as cm

from . import control
from .rigutils import naming, transform, hierarchy


def get_or_create_shape_sources(control):
    """Original Shapeを格納するTransformを取得・生成する。"""
    rig_root = hierarchy.find_control_rig_root(control)
    children = cmds.listRelatives(
        rig_root,
        children=True,
        type="transform",
        fullPath=True,
    ) or []

    for child in children:
        if child.rsplit("|", 1)[-1].rsplit(":", 1)[-1] == "shape_sources":
            return child

    sources = cmds.createNode(
        "transform",
        name="shape_sources",
        parent=rig_root,
    )

    cmds.setAttr(sources + ".inheritsTransform", False)
    cmds.setAttr(sources + ".visibility", False)

    return sources


def _duplicate_curve_shape(shape, parent):
    """NURBS Curve Shapeを複製し、指定Transformの子にする。"""
    shape = str(shape)
    parent = str(parent)

    original_parent = cmds.listRelatives(
        shape, parent=True, fullPath=True
    )[0]

    original_shapes = cmds.listRelatives(
        original_parent,
        shapes=True,
        noIntermediate=True,
        type="nurbsCurve",
        fullPath=True,
    ) or []

    shape_index = original_shapes.index(
        cmds.ls(shape, long=True)[0]
    )

    duplicated = cmds.duplicate(
        shape,
        returnRootsOnly=True,
        renameChildren=True,
    )[0]

    if cmds.nodeType(duplicated) == "nurbsCurve":
        duplicated_shape = duplicated
        temp_parent = cmds.listRelatives(
            duplicated_shape, parent=True, fullPath=True
        )[0]
    else:
        temp_parent = duplicated

        duplicated_shapes = cmds.listRelatives(
            temp_parent,
            shapes=True,
            noIntermediate=True,
            type="nurbsCurve",
            fullPath=True,
        ) or []

        if len(duplicated_shapes) == 1:
            duplicated_shape = duplicated_shapes[0]
        elif len(duplicated_shapes) == len(original_shapes):
            duplicated_shape = duplicated_shapes[shape_index]
        else:
            if temp_parent != original_parent:
                cmds.delete(temp_parent)
            raise RuntimeError(
                f"Cannot identify duplicated shape: {shape}"
            )

    result = cmds.parent(
        duplicated_shape,
        parent,
        shape=True,
        relative=True,
    )[0]

    if temp_parent != original_parent:
        cmds.delete(temp_parent)

    shape_name = shape.rsplit("|", 1)[-1]
    result = cmds.rename(result, shape_name + "Orig")

    cmds.setAttr(result + ".intermediateObject", True)

    return result


def connect_shape_scale(ctrl, scale_source, shape_sources):
    """親のScaleを子のローカル座標系へ変換してShapeに適用する。"""
    ctrl = str(ctrl)
    scale_source = str(scale_source)
    shape_sources = str(shape_sources)

    shapes = cmds.listRelatives(
        ctrl,
        shapes=True,
        noIntermediate=True,
        type="nurbsCurve",
        fullPath=True,
    ) or []

    if not shapes:
        raise ValueError(f"No NURBS Curve Shape: {ctrl}")

    for shape in shapes:
        connections = cmds.listConnections(
            shape + ".create",
            source=True,
            destination=False,
        ) or []

        if connections:
            raise ValueError(
                f"Shape already has input history: {shape}"
            )

    ctrl_name = ctrl.rsplit("|", 1)[-1]

    # 親のScale行列
    compose = cmds.createNode(
        "composeMatrix",
        name=ctrl_name + "_shapeScale_cm",
    )
    cmds.connectAttr(
        scale_source + ".scale",
        compose + ".inputScale",
    )

    # 親のワールド回転行列
    parent_rot = cmds.createNode("pickMatrix")
    cmds.connectAttr(
        scale_source + ".worldMatrix[0]",
        parent_rot + ".inputMatrix",
    )

    # 子のワールド回転行列
    child_rot = cmds.createNode("pickMatrix")
    cmds.connectAttr(
        ctrl + ".worldMatrix[0]",
        child_rot + ".inputMatrix",
    )

    for node in (parent_rot, child_rot):
        cmds.setAttr(node + ".useTranslate", False)
        cmds.setAttr(node + ".useScale", False)
        cmds.setAttr(node + ".useShear", False)

    # 逆行列
    parent_rot_inv = cmds.createNode("inverseMatrix")
    child_rot_inv = cmds.createNode("inverseMatrix")

    cmds.connectAttr(
        parent_rot + ".outputMatrix",
        parent_rot_inv + ".inputMatrix",
    )
    cmds.connectAttr(
        child_rot + ".outputMatrix",
        child_rot_inv + ".inputMatrix",
    )

    # 親Scaleを子のローカル空間へ変換
    mm = cmds.createNode(
        "multMatrix",
        name=ctrl_name + "_shapeScale_mm",
    )

    matrices = (
        child_rot + ".outputMatrix",
        parent_rot_inv + ".outputMatrix",
        compose + ".outputMatrix",
        parent_rot + ".outputMatrix",
        child_rot_inv + ".outputMatrix",
    )

    for i, matrix in enumerate(matrices):
        cmds.connectAttr(
            matrix,
            f"{mm}.matrixIn[{i}]",
        )

    # 各Shapeへ適用
    for shape in shapes:
        original_shape = _duplicate_curve_shape(
            shape,
            shape_sources,
        )

        shape_name = shape.rsplit("|", 1)[-1]

        trans_geo = cmds.createNode(
            "transformGeometry",
            name=shape_name + "_scale_tg",
        )

        cmds.connectAttr(
            original_shape + ".local",
            trans_geo + ".inputGeometry",
        )
        cmds.connectAttr(
            mm + ".matrixSum",
            trans_geo + ".transform",
        )
        cmds.connectAttr(
            trans_geo + ".outputGeometry",
            shape + ".create",
        )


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


def mirror_opposite_side(shape):
    """指定したシェイプを反対側の既存シェイプへミラーする。"""
    opposite_shape_name = naming.swap_side(shape)
    source_cvs = cmds.ls(
        f"{shape}.cv[*]", flatten=True
    ) or []
    target_cvs = cmds.ls(
        f"{opposite_shape_name}.cv[*]", flatten=True
    ) or []

    if (
        len(source_cvs) != len(target_cvs)
        or cmds.getAttr(shape + ".degree")
        != cmds.getAttr(opposite_shape_name + ".degree")
        or cmds.getAttr(shape + ".form")
        != cmds.getAttr(opposite_shape_name + ".form")
    ):
        raise ValueError("Curve topology mismatch.")

    for source_cv, target_cv in zip(source_cvs, target_cvs):
        x, y, z = cmds.xform(
            source_cv, query=True, worldSpace=True, translation=True
        )

        cmds.xform(
            target_cv,
            worldSpace=True,
            translation=(-x, y, z),
        )

# ----------------------------------------------------------
# 
# ----------------------------------------------------------


def apply_to_control(
    ctrl: control.Control,
    curve_name,
    scale=(1.0, 1.0, 1.0),
    offset=(0, 0, 0),
    world_axis=False,
    mirror_from_left=True,
    sdk=False
) -> cm.nt.Shape:

    ctrl_name = ctrl.name()
    shape = None

    # Mirror from left
    if mirror_from_left and naming.is_right(ctrl_name):
        left_ctrl_name = naming.swap_side(ctrl_name)

        if cmds.objExists(left_ctrl_name):
            left_shapes = cmds.listRelatives(
                left_ctrl_name,
                shapes=True,
                noIntermediate=True,
                type="nurbsCurve"
            ) or []

            if left_shapes:
                shape = duplicate_and_mirror_shape(
                    left_ctrl_name, ctrl
                )

    # Apply shape from JSON
    if shape is None:
        json_path = get_curve_json_path(curve_name, world_axis)
        curve_transform = import_from_json(json_path)

        try:
            shape_name = cmds.listRelatives(
                curve_transform,
                children=True,
                shapes=True
            )[0]

            cmds.setAttr(curve_transform + ".translate", *offset)
            cmds.setAttr(curve_transform + ".scale", *scale)
            cmds.makeIdentity(curve_transform, apply=True)

            shape_name = cmds.parent(
                shape_name,
                ctrl_name,
                shape=True,
                relative=True
            )[0]

            shape = cm.O(
                cmds.rename(shape_name, ctrl_name + "Shape")
            )
        finally:
            cmds.delete(curve_transform)

    # Set color
    tx = ctrl.getMatrix(ws=True).asT().x
    epsilon = 1e-4

    if tx > epsilon:
        color = OverrideColor.BLUE
    elif tx < -epsilon:
        color = OverrideColor.RED
    else:
        color = OverrideColor.YELLOW
    if sdk:
        color = OverrideColor.LIGHT_BLUE

    set_shapes_color(color, shape)
    return shape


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
    result_nurbs_curve = naming.swap_side(ctrl_left_dup_shape.name()).replace("DUPShape", "")
    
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
