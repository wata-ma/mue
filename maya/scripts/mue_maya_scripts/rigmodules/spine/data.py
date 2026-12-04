from . import settings as spine_settings
from .. import shape_data


def create(module_target, scene_axis_is_y):
    settings = spine_settings.Settings()

    shape_name = settings.get_fk_control_shape_name(module_target)
    controls = settings.get_fk_control(module_target).split(",")

    sizes, offsets, rgb = shape_data.collect(
        controls, shape_name
    )

    if scene_axis_is_y:
        if "_y" in shape_name:
            shape_name = shape_name.replace("_y", "_z")
        elif "_z" in shape_name:
            shape_name = shape_name.replace("_z", "_y")

    data = settings.get_data(module_target)
    data[settings.fk_control_shape_name] = shape_name
    data["fk_control_shape_offset"] = offsets
    data["fk_control_shape_size"] = sizes
    data["fk_control_shape_rgb"] = rgb

    return data
