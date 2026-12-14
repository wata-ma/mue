import enum
import json
from pathlib import Path
from collections import OrderedDict

import maya.cmds as cmds
import maya.api.OpenMaya as om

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

def connect_shape_scale(ctrl, target, shape_sources):
    """親のScaleを子のローカル軸に合わせてShapeに適用する。"""
    ctrl = str(ctrl)
    target = str(target)
    shape_sources = str(shape_sources)

    ctrl_shape = cmds.listRelatives(
        ctrl,
        shapes=True,
        noIntermediate=True,
        type="nurbsCurve",
    )[0] or []

    md = cmds.createNode("multiplyDivide")
    cmds.setAttr(md + ".operation", 2)  # Divide

    cmds.connectAttr(
        target + ".scale",
        md + ".input1",
    )
    cmds.connectAttr(
        ctrl + ".scale",
        md + ".input2",
    )

    cm_scale = cmds.createNode("composeMatrix")
    cmds.connectAttr(
        md + ".output",
        cm_scale + ".inputScale",
    )

    original_shape = _duplicate_curve_shape(
        ctrl_shape,
        shape_sources,
    )
    trans_geo = cmds.createNode("transformGeometry")
    cmds.connectAttr(
        original_shape + ".local",
        trans_geo + ".inputGeometry",
    )
    cmds.connectAttr(
        cm_scale + ".outputMatrix",
        trans_geo + ".transform",
    )
    cmds.connectAttr(
        trans_geo + ".outputGeometry",
        ctrl_shape + ".create",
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
    position=(0.0, 0.0, 0.0),
    world_space=False,
    add_ctrl_position=True,
    mirror_from_left=True,
    sdk=False
):
    """コントローラにシェイプを適用する。

    Args:
        ctrl:
            シェイプの適用先。

        curve_name:
            JSONに保存されたカーブ名。

        scale:
            指定された座標空間でのスケール。

        position:
            指定された座標空間でのシェイプの位置。

        world_space:
            Trueの場合はワールド座標空間、
            Falseの場合はローカル座標空間を使用する。

        add_ctrl_position:
            world_space=Trueの場合に、
            コントローラのワールド位置をpositionに加算する。
            world_space=Falseの場合は無効。

        mirror_from_left:
            左側のシェイプからのミラーを許可する。
            world_space=Trueの場合は無効。
            ミラーが成立した場合、JSONからの生成は行わない。

        sdk:
            SDK用の色を適用する。
    """

    shape = None

    if mirror_from_left and not world_space:
        shape = _try_mirror_from_left(ctrl)

    if shape is None:
        shape = _apply_from_json(
            ctrl,
            curve_name,
            scale,
            position,
            world_space,
            add_ctrl_position
        )

    color = _get_control_color(ctrl, sdk)
    set_shapes_color(color, shape)

    return shape


def _try_mirror_from_left(ctrl):
    """対応する左側のシェイプが存在すればミラーする。"""

    ctrl_name = ctrl.name()

    if not naming.is_right(ctrl_name):
        return None

    left_ctrl_name = naming.swap_side(ctrl_name)

    if not cmds.objExists(left_ctrl_name):
        return None

    left_shapes = cmds.listRelatives(
        left_ctrl_name,
        shapes=True,
        noIntermediate=True,
        type="nurbsCurve"
    ) or []

    if not left_shapes:
        return None

    return duplicate_and_mirror_shape(
        left_ctrl_name,
        ctrl
    )


def _apply_from_json(
    ctrl,
    curve_name,
    scale,
    position,
    world_space,
    add_ctrl_position
):
    """JSONからシェイプを生成してコントローラに適用する。"""

    ctrl_name = ctrl.name()

    json_path = get_curve_json_path(
        curve_name,
        world_space
    )
    curve_transform = import_from_json(json_path)

    try:
        shape_name = cmds.listRelatives(
            curve_transform,
            shapes=True,
            fullPath=True
        )[0]

        ctrl_path = (
            om.MSelectionList()
            .add(ctrl_name)
            .getDagPath(0)
        )

        # Add control position
        if world_space and add_ctrl_position:
            ctrl_position = ctrl.getMatrix(ws=True).asT()

            position = tuple(
                om.MVector(*position)
                + om.MVector(*ctrl_position)
            )

        # Apply position and scale
        cmds.setAttr(
            curve_transform + ".translate",
            *position
        )
        cmds.setAttr(
            curve_transform + ".scale",
            *scale
        )
        cmds.makeIdentity(
            curve_transform,
            apply=True
        )

        # World space -> Local space
        if world_space:
            inverse_matrix = (
                ctrl_path.inclusiveMatrixInverse()
            )

            curve_path = (
                om.MSelectionList()
                .add(shape_name)
                .getDagPath(0)
            )

            curve_fn = om.MFnNurbsCurve(curve_path)

            points = curve_fn.cvPositions(
                om.MSpace.kObject
            )

            local_points = om.MPointArray()

            for point in points:
                local_points.append(
                    point * inverse_matrix
                )

            curve_fn.setCVPositions(
                local_points,
                om.MSpace.kObject
            )
            curve_fn.updateCurve()

        # Parent shape
        shape_name = cmds.parent(
            shape_name,
            ctrl_name,
            shape=True,
            relative=True
        )[0]

        return cm.O(
            cmds.rename(
                shape_name,
                ctrl_name + "Shape"
            )
        )

    finally:
        cmds.delete(curve_transform)


def _get_control_color(ctrl, sdk=False):
    """コントローラの位置と用途からシェイプの色を決定する。"""

    tx = ctrl.getMatrix(ws=True).asT().x
    epsilon = 1e-4

    if sdk:
        return OverrideColor.LIGHT_BLUE

    if tx > epsilon:
        return OverrideColor.BLUE

    if tx < -epsilon:
        return OverrideColor.RED

    return OverrideColor.YELLOW


def duplicate_and_mirror_shape(
    ctrl_left: str,
    ctrl_right,
    source_shape=None,
):
    ctrl_left = str(ctrl_left)
    ctrl_right = str(ctrl_right)

    if source_shape is None:
        source_shape = cmds.listRelatives(
            ctrl_left,
            shapes=True,
            noIntermediate=True,
            type="nurbsCurve",
            fullPath=True,
        )[0]

    # Get DAG paths
    left_path = (
        om.MSelectionList()
        .add(ctrl_left)
        .getDagPath(0)
    )

    right_path = (
        om.MSelectionList()
        .add(ctrl_right)
        .getDagPath(0)
    )

    source_path = (
        om.MSelectionList()
        .add(str(source_shape))
        .getDagPath(0)
    )

    # Matrices
    left_matrix = left_path.inclusiveMatrix()
    right_inverse_matrix = right_path.inclusiveMatrixInverse()

    # Source curve
    source_fn = om.MFnNurbsCurve(source_path)
    source_points = source_fn.cvPositions(om.MSpace.kObject)

    # Mirror CV positions
    mirrored_points = om.MPointArray()

    for point in source_points:
        # Local -> World
        point = point * left_matrix

        # Mirror X
        point.x = -point.x

        # World -> Right Local
        point = point * right_inverse_matrix

        mirrored_points.append(point)

    # Copy curve
    right_fn = om.MFnNurbsCurve()
    right_fn.copy(
        source_path.node(),
        right_path.node(),
    )

    # Apply mirrored CV positions
    right_fn.setCVPositions(
        mirrored_points,
        om.MSpace.kObject,
    )
    right_fn.updateCurve()

    # Finalize
    shape = right_fn.fullPathName()
    cmds.setAttr(shape + ".intermediateObject", False)

    shape = cmds.rename(
        shape,
        ctrl_right.rsplit("|", 1)[-1] + "Shape",
    )

    return cm.O(shape)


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
