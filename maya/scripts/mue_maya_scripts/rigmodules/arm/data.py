from . import settings as arm_settings
from .. import shape_data


def create(target, scene_axis_is_y, parent_module):
    settings = arm_settings.Settings()

    shape_name = settings.get_fk_control_shape_name(target)
    controls = settings.get_fk_controls(target).split(",")

    sizes, offsets, rgb = shape_data.collect(
        controls, shape_name
    )

    if scene_axis_is_y:
        shape_name = shape_name.replace("_y", "_z")

    data = settings.get_data(target)
    data[settings.fk_control_shape_name] = shape_name
    data["fk_control_shape_offset"] = offsets
    data["fk_control_shape_size"] = sizes
    data["fk_control_shape_rgb"] = rgb

    data["create_dummy_space"] = parent_module == "clavicle"
    data["parent_target"] = target.plug(settings.parent_target).get()

    return data