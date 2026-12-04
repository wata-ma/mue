import maya.cmds as cmds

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
        convert_offset_to_ue(
            control_shape.get_offset(cm.O(shape))
        )
        for shape in shapes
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
