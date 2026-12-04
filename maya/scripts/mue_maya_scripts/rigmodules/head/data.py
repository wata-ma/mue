from . import settings as add_ctrl_settings
from .. import shape_data


def create(target, scene_axis_is_y: bool):
    settings = add_ctrl_settings.Settings()

    control = settings.get_control(target)
    shape_name = settings.get_control_shape_name(target)

    size, offset, rgb = shape_data.collect_one(
        control, shape_name
    )

    if scene_axis_is_y:
        if "_y" in shape_name:
            shape_name = shape_name.replace("_y", "_z")
        elif "_z" in shape_name:
            shape_name = shape_name.replace("_z", "_y")

        x, y, z = offset
        offset = [x, -y, z]

    data = settings.get_data(target)
    data[settings.control_shape_name] = shape_name
    data["control_shape_offset"] = offset
    data["control_shape_size"] = size
    data["control_shape_rgb"] = rgb

    return data
