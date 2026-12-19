from . import settings as clavicle_settings
from .. import shape_data


def create(module_target, scene_axis_is_y):
    settings = clavicle_settings.Settings()

    shape_names = settings.get_control_shape_names(module_target)
    controls = settings.get_controls(module_target)

    sizes, offsets, rgb = shape_data.collect(
        controls, shape_names
    )

    if scene_axis_is_y:
        shape_names = [
            name.replace("_y", "_z")
            for name in shape_names
        ]

    data = settings.get_data(module_target)
    data["controlShapeName"] = shape_names[0]
    data["endControlShapeName"] = shape_names[1]
    data["control_shape_offset"] = offsets
    data["control_shape_size"] = sizes
    data["control_shape_rgb"] = rgb

    return data
