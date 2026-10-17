from maya import cmds

from ....dependencies import cymel as cm

from .... import control as control
from .... import control_shape
from ....rigutils import transform


def create(
    eyeball_target,
    target_parent
):
    ctrl_root = control.Control.createNode(eyeball_target, "_ctrl", target_parent)
    target_end = cm.O(cmds.createNode("joint"))
    end_vec = cm.Vector(0, 0, 20)
    root_vec = ctrl_root.worldMatrix.get().asT()
    end_pos = root_vec + end_vec
    target_end.t.set(end_pos)
    ctrl_end = control.Control.createNode(target_end, "_end_ctrl", target_parent)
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