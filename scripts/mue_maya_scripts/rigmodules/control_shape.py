from maya import cmds

from pathlib import Path
import mue_maya_scripts.control_shape as mue_ctrl_shape


def make_curves_dir(module):
    module="arm"
    dir_path = (
        Path(__file__).resolve().parent
        / module
        / "curves")
    dir_path.mkdir(parents=True, exist_ok=True)


def make_json_file(module, curve_name):
    dir_path = (
        Path(__file__).resolve().parent
        / module
        / "curves")
    dir_path.mkdir(parents=True, exist_ok=True)
    dir_path_fk = dir_path / curve_name
    dir_path_fk.mkdir(parents=True, exist_ok=True)
    file_path_fk = dir_path_fk / (curve_name + ".json")
    file_path_fk.touch(exist_ok=True)


def apply_control_shapes_to_control(ctrl, curve_name, module="root"):
    json_paths = get_curve_json_paths(curve_name, module)
    for json_path in json_paths:
        shapes = mue_ctrl_shape.import_curve_shapes_from_json(json_path, curve_name + "Shape")
        cmds.parent(shapes, ctrl, s=True, r=True)
        cmds.delete(curve_name + "Shape")
    tx = ctrl.getMatrix(ws=True).asT().x
    epsilon = 1e-6
    if tx > epsilon:
        mue_ctrl_shape.set_shapes_color(mue_ctrl_shape.OverrideColor.BLUE, ctrl)
        return    
    elif tx < -epsilon:
        mue_ctrl_shape.set_shapes_color(mue_ctrl_shape.OverrideColor.RED, ctrl)
        return
    mue_ctrl_shape.set_shapes_color(mue_ctrl_shape.OverrideColor.YELLOW, ctrl)
        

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