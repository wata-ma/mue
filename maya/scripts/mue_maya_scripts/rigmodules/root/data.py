from . import settings as root_settings
from .. import shape_data


def create(root_rig, scene_axis_is_y):
    settings = root_settings.Settings()

    controls = settings.get_controls(root_rig).split(",")
    shape_name = settings.get_control_shape_name(root_rig)

    sizes, offsets, rgb = shape_data.collect(
        controls, shape_name
    )

    if scene_axis_is_y:
        if "_y" in shape_name:
            shape_name = shape_name.replace("_y", "_z")
        elif "_z" in shape_name:
            shape_name = shape_name.replace("_z", "_y")

        offsets = [
            [x, -y, z]
            for x, y, z in offsets
        ]

    data = settings.get_data(root_rig)
    data[settings.control_shape_name] = shape_name
    data["target"] = root_rig.plug("influenceJoint").get()
    data["control_shape_offset"] = offsets
    data["control_shape_size"] = sizes
    data["control_shape_rgb"] = rgb

    return data
