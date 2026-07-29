from maya import cmds

import cymel.main as cm

import mue_maya_scripts.rigutils.transform as mue_transform
import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.rigmodules.control_shape as mue_ctrl_shape_module

import mue_maya_scripts.riggimmicks.target as mue_target
import mue_maya_scripts.riggimmicks.fkSDKChain as mue_fk_sdk_chain

from . import controls as mue_hand_ctrls

def main(targets_root, target_parent, naming):
    setup_grp = _create_setup_grp(target_parent.name() + "_setup_grp", target_parent)
    for target_root in targets_root:
        targets_ = [target_root.name()] + cmds.listRelatives(target_root, allDescendents=True, type="joint")[::-1]
        targets = [cm.nt.Joint(target) for target in targets_]
        targets_sdk = mue_target.duplicate_target_chain(target_root.name())
        cmds.parent(targets_sdk[0], setup_grp)

        ctrls = mue_hand_ctrls.create(targets, target_parent)
        mue_hand_ctrls.apply_curves(ctrls, naming)

        ctrls_sdk = mue_hand_ctrls.create_sdk(targets, setup_grp)
        mue_hand_ctrls.apply_curves(ctrls_sdk, naming)

        mue_fk_sdk_chain.build(ctrls, ctrls_sdk, targets, targets_sdk, target_parent, setup_grp)


def duplicate_target_chain(target_root, suffix="_sdk"):
    target_chain = [target_root] + cmds.listRelatives(target_root, ad=True, type="joint")[::-1]
    targets_dup = []
    for target in target_chain:
        name = target + suffix
        mue_transform.duplicate(target, name)
        targets_dup.append(name)
    for i, target in enumerate(targets_dup[1:]):
        cmds.parent(target, targets_dup[i])
    return targets_dup


def _create_setup_grp(name, target_parent):
    setup_grp = cm.nt.Transform(cmds.createNode("transform", name=name))
    cmds.matchTransform(setup_grp, target_parent)
    return setup_grp