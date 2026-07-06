import mue_maya_scripts.utils.transform as mue_transform
import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.control_shape as mue_ctrl_shape


def create_fk(driven_jnt_chain, driven_parent):
    control_chain_names = [jnt.name() + "_fk_ctrl" for jnt in driven_jnt_chain]
    controller_chain = mue_ctrl.create_controller_chain(control_chain_names, driven_jnt_chain, driven_parent)
    return controller_chain


def create_ik(root_ik_jnt, end_ik_jnt, driven_parent):
    root_ik_ctrl = mue_ctrl.Control.createNode(root_ik_jnt.name() + "_ik_ctrl", root_ik_jnt, driven_parent)
    end_ik_ctrl = mue_ctrl.Control.createNode(end_ik_jnt.name() + "_ik_ctrl", end_ik_jnt, driven_parent)
    return root_ik_ctrl, end_ik_ctrl


def apply_curves_to_fk(controller_chain):
    scale_values = []
    scale_multiplier = 0.8 * 1/2
    for ctrl_pairs in pairNextToEachOther(controller_chain):
        print(ctrl_pairs)

        dist_up = mue_transform.get_distance(ctrl_pairs[0], ctrl_pairs[1])
        scale_value = dist_up * scale_multiplier
        scale_values.append(scale_value)
    for scale_value, ctrl in zip(scale_values, controller_chain):
        mue_ctrl_shape.apply_to_control(ctrl, "cuboid_flat", (scale_value, scale_value * 2, scale_value * 2), False)
    mue_ctrl_shape.apply_to_control(controller_chain[-1], "cuboid_flat", (scale_values[-1], scale_values[-1] * 2, scale_values[-1] * 2), False)


def apply_curves_to_ik(ctrl_root, ctrl_end):
    scale_multiplier = 0.8 * 1/2
    dist_up = mue_transform.get_distance(ctrl_root, ctrl_end)
    scale_value = dist_up * scale_multiplier
    mue_ctrl_shape.apply_to_control(ctrl_root, "octagon", (scale_value, scale_value * 2, scale_value * 2), False)
    mue_ctrl_shape.apply_to_control(ctrl_end, "octagon", (scale_value, scale_value * 2, scale_value * 2), False)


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