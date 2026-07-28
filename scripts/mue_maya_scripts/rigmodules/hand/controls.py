import mue_maya_scripts.rigutils.transform as mue_transform
import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.control_shape as mue_ctrl_shape


def create(targets, target_parent):
    ctrls_name = [target.name() + "_ctrl" for target in targets]
    return mue_ctrl.create_controller_chain(ctrls_name, targets, target_parent)


def create_sdk(targets_sdk, setup_grp):
    ctrls_sdk_name = [target.name() + "_ctrl" for target in targets_sdk]
    return mue_ctrl.create_controller_chain(ctrls_sdk_name, targets_sdk, setup_grp)


def apply_curves(controller_chain):
    scale_values = []
    scale_multiplier = 0.8 * 1/2
    for ctrl_pairs in pairNextToEachOther(controller_chain):
        print(ctrl_pairs)
        dist_up = mue_transform.get_distance(ctrl_pairs[0], ctrl_pairs[1])
        print(dist_up)
        scale_value = dist_up * scale_multiplier
        scale_values.append(scale_value)
    for scale_value, ctrl in zip(scale_values, controller_chain):
        mue_ctrl_shape.apply_to_control(ctrl, "cuboid_tall", (scale_value, scale_value, scale_value), False)
    mue_ctrl_shape.apply_to_control(controller_chain[-1], "cuboid_tall", (scale_values[-1], scale_values[-1], scale_values[-1]), False)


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