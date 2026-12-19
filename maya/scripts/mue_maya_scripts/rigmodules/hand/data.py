from . import settings as hand_settings
from .. import shape_data


def create(module_target, scene_axis_is_y):
    settings = hand_settings.Settings()

    shape_name = settings.get_control_shape_name(module_target)
    controls = settings.get_controls(module_target).split(",")

    sizes, offsets, rgb = shape_data.collect(
        controls, shape_name
    )

    data = settings.get_data(module_target)
    data["control_shape_offset"] = offsets
    data["control_shape_size"] = sizes
    data["control_shape_rgb"] = rgb

    return data
