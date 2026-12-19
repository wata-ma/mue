import maya.cmds as cmds
import maya.api.OpenMaya as om

from ..dependencies import cymel as cm
from .. import control_shape


def collect(controls, shape_names, rgb_per_control=False):
    if isinstance(shape_names, str):
        shape_names = [shape_names] * len(controls)

    if len(controls) != len(shape_names):
        raise ValueError("Control and shape name count mismatch.")

    shapes = [
        cmds.listRelatives(
            ctrl, children=True, shapes=True
        )[0]
        for ctrl in controls
    ]

    sizes = [
        control_shape.get_scale(cm.O(shape), name)
        for shape, name in zip(shapes, shape_names)
    ]

    offsets = [
        get_shape_global_position(ctrl, shape)
        for ctrl, shape in zip(controls, shapes)
    ]

    if rgb_per_control:
        rgb = [
            control_shape.get_rgb(shape)
            for shape in shapes
        ]
    else:
        rgb = control_shape.get_rgb(shapes[0])

    return sizes, offsets, rgb


def collect_one(ctrl, shape_name):
    sizes, offsets, rgb = collect([ctrl], shape_name)
    return sizes[0], offsets[0], rgb


def convert_offset_to_ue(offset):
    """Maya Z-upからUEへの座標変換。"""
    x, y, z = offset
    return [x, -y, z]


def convert_position_to_ue(position):
    """Mayaのワールド座標をUE座標系に変換する。"""
    x, y, z = position

    if cmds.upAxis(q=True, axis=True) == "y":
        return [x, z, y]

    return [x, -y, z]


def get_shape_global_position(ctrl, shape):
    """Shapeの中心位置をUEのGlobal座標系で取得する。"""
    local_position = om.MPoint(
        *control_shape.get_offset(cm.O(shape))
    )

    world_matrix = om.MMatrix(
        cmds.xform(ctrl, q=True, ws=True, matrix=True)
    )

    world_position = local_position * world_matrix

    return convert_position_to_ue(
        (world_position.x, world_position.y, world_position.z)
    )
