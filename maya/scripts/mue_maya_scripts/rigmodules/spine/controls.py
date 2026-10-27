import maya.cmds as cmds

from ... rigutils import transform
from ... import control, control_shape


def create_fk(driven_jnt_chain, driven_parent):
    
    controller_chain = control.create_controller_chain(driven_jnt_chain, "_fk_ctrl", driven_parent)
    return controller_chain


def create_ik(root_ik_jnt, end_ik_jnt, target_parent):

    root_ik_ctrl = control.Control.createNode(
        name=root_ik_jnt.name() + "_ctrl",
        world_matrix=root_ik_jnt.worldMatrix.get(),
        parent=target_parent
    )
    end_ik_ctrl = control.Control.createNode(
        end_ik_jnt.name() + "_ctrl",
        world_matrix=end_ik_jnt.worldMatrix.get(),
        parent=target_parent
    )
    end_ik_ctrl.apply_dummy_space(root_ik_ctrl, target_parent)
    
    return root_ik_ctrl, end_ik_ctrl


def apply_curves_to_fk(controller_chain, curve_name):
    scale_values = []
    ctrl_root = controller_chain[0]
    ctrl_end = controller_chain[-1]
    dist_root_end = transform.get_distance(ctrl_root, ctrl_end) * 0.6
    scale_multiplier = 0.8 * 1/2
    for ctrl_pairs in pairNextToEachOther(controller_chain):
        dist_up = transform.get_distance(ctrl_pairs[0], ctrl_pairs[1])
        scale_value = dist_up * scale_multiplier
        scale_values.append(scale_value)
    for scale_value, ctrl in zip(scale_values, controller_chain):
        shape = control_shape.apply_to_control(ctrl, curve_name, (scale_value, dist_root_end, dist_root_end))
        control_shape.set_shapes_color(control_shape.OverrideColor.DARK_YELLOW, shape)
    shape = control_shape.apply_to_control(controller_chain[-1], curve_name, (scale_values[-1], dist_root_end, dist_root_end))
    control_shape.set_shapes_color(control_shape.OverrideColor.DARK_YELLOW, shape)

def apply_curves_to_ik(ctrl_root, ctrl_end):
    scale_multiplier = 1/2
    dist_up = transform.get_distance(ctrl_root, ctrl_end)
    scale_value = dist_up * scale_multiplier
    control_shape.apply_to_control(ctrl_root, "octagon", (scale_value, scale_value * 2, scale_value * 2))
    control_shape.apply_to_control(ctrl_end, "octagon", (scale_value, scale_value * 2, scale_value * 2))


def pairNextToEachOther(list: list):
    """
    list = [elem01, elem02, ..., elem09, elemTip]

    result = [
        [elem01, elem02],
        [elem02, elem03],
        ...
        [elem09, elemTip]
    ]
    """
    result = []
    for i, elem in enumerate(list):
        try:
            result.append([elem, list[i+1]])
        except:
            pass
    return result


def lock_and_hide_unused_attributes(ik_ctrl_root, ik_ctrl_end):
    ik_ctrl_root.s.lock()

    ik_ctrl_root.sx.setKeyable(False)
    ik_ctrl_root.sy.setKeyable(False)
    ik_ctrl_root.sz.setKeyable(False)

    ik_ctrl_end.s.lock()

    ik_ctrl_end.sx.setKeyable(False)
    ik_ctrl_end.sy.setKeyable(False)
    ik_ctrl_end.sz.setKeyable(False)
