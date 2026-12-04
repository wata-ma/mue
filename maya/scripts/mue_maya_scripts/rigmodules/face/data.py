from . import settings as face_settings
from .. import shape_data


def create(target, scene_axis_is_y):
    settings = face_settings.Settings()

    shape_name = settings.get_control_shape_name(target)
    controls = settings.get_control(target).split(",")

    sizes, offsets, rgb = shape_data.collect(
        controls,
        shape_name,
        rgb_per_control=True,
    )

    if scene_axis_is_y:
        if "_y" in shape_name:
            shape_name = shape_name.replace("_y", "_z")
            offsets = [[x, -y, z] for x, y, z in offsets]

        elif "_z" in shape_name:
            shape_name = shape_name.replace("_z", "_y")
            offsets = [[-x, y, z] for x, y, z in offsets]

    data = settings.get_data(target)
    data[settings.control_shape_name] = shape_name
    data["control_shape_offset"] = offsets
    data["control_shape_size"] = sizes
    data["control_shape_rgb"] = rgb

    return data
