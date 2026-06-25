from maya import cmds

from pathlib import Path
import mue_maya_scripts.control_shape as mue_ctrl_shape


def apply_control_shapes_to_control(ctrl, curve_name, module="root"):
    json_paths = get_curve_json_paths(curve_name, module)
    for json_path in json_paths:
        shapes = mue_ctrl_shape.import_curve_shapes_from_json(json_path, curve_name + "Shape")
        cmds.parent(shapes, ctrl, s=True, r=True)
        cmds.delete(curve_name + "Shape")


def get_curve_json_paths(curve_name, module="root"):
    curve_dir = get_curve_dir(curve_name, module)
    return list(curve_dir.glob("*.json"))


def get_curve_dir(curve_name, module="root"):
    path = (
        Path(__file__).resolve().parent
        / module
        / "curves"
        / curve_name
    )

    if not path.is_dir():
        raise ValueError(f"Curve directory not found: {curve_name}")

    return path