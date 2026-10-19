import maya.cmds as cmds

from ....dependencies import cymel as cm

from .... import control
from .... import control_shape
from ....constants import XYZ
from ....rigutils import transform


from maya import cmds

from ....dependencies import cymel as cm
from ....constants import XYZ

from .... import control as control
from .... import control_shape
from ....rigutils import transform


def create(
    eyeball_target,
    target_parent,
    primary_axis: XYZ,
    primary_axis_is_negative=False
):
    ctrl_root = control.Control.createNode(
        eyeball_target,
        "_ctrl",
        target_parent
    )

    target_end = cm.O(cmds.createNode("joint"))

    direction = -1 if primary_axis_is_negative else 1
    end_vec = (
        transform.get_world_axis(eyeball_target, primary_axis) * 20 * direction
    )

    root_vec = ctrl_root.worldMatrix.get().asT()
    end_pos = root_vec + end_vec

    target_end.t.set(end_pos)

    ctrl_end = control.Control.createNode(
        target_end,
        "_end_ctrl",
        target_parent
    )

    cmds.delete(target_end)

    return ctrl_root, ctrl_end


def apply_curves(
    ctrl_root,
    ctrl_end,
    root_shape_name,
    end_shape_name
):

    dist_clavicle = transform.get_distance(ctrl_root, ctrl_end)

    scale_multiplier = 0.3
    scale_value = dist_clavicle * scale_multiplier
    root_shape = control_shape.apply_to_control(ctrl_root, root_shape_name, (scale_value, scale_value, scale_value))

    scale_multiplier = 0.8
    scale_value = dist_clavicle * scale_multiplier
    end_shape = control_shape.apply_to_control(ctrl_end, end_shape_name, (scale_value, scale_value, scale_value))

    return root_shape, end_shape


def lock_and_hide_unused_attributes(ctrl_root, ctrl_end):
    ctrl_root.r.lock()

    ctrl_root.rx.setKeyable(False)
    ctrl_root.ry.setKeyable(False)
    ctrl_root.rz.setKeyable(False)

    ctrl_end.r.lock()

    ctrl_end.rx.setKeyable(False)
    ctrl_end.ry.setKeyable(False)
    ctrl_end.rz.setKeyable(False)

    ctrl_end.s.lock()

    ctrl_end.sx.setKeyable(False)
    ctrl_end.sy.setKeyable(False)
    ctrl_end.sz.setKeyable(False)