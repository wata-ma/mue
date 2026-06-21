from maya import cmds

import cymel.main as cm

import mue_maya_scripts.utils.transform as mue_transform
import mue_maya_scripts.riggimmicks.control as mue_ctrl

import mue_maya_scripts.riggimmicks.target as mue_target
import mue_maya_scripts.riggimmicks.fkChain as mue_fk_chain
import mue_maya_scripts.riggimmicks.fkSDKChain as mue_fk_sdk_chain

import importlib
importlib.reload(mue_fk_chain)
importlib.reload(mue_fk_sdk_chain)


def build(targets_root, target_parent):
    setup_grp = _create_setup_grp(target_parent.name() + "_setup_grp", target_parent)
    for target_root in targets_root:
        targets_ = [target_root.name()] + cmds.listRelatives(target_root, allDescendents=True)[::-1]
        targets = [cm.nt.Joint(target) for target in targets_]
        targets_sdk = mue_target.duplicate_target_chain(target_root.name())
        cmds.parent(targets_sdk[0], setup_grp)
        ctrls_name = [target.name() + "_ctrl" for target in targets]
        ctrls = mue_ctrl.create_controller_chain(ctrls_name, targets, target_parent)

        ctrls_sdk_name = [target.name() + "_sdk_ctrl" for target in targets]
        ctrls_sdk = mue_ctrl.create_controller_chain(ctrls_sdk_name, targets_sdk, setup_grp)
        
        mue_fk_sdk_chain.build(ctrls, ctrls_sdk, targets, targets_sdk, target_parent, setup_grp)


def duplicate_target_chain(target_root, suffix="_sdk"):
    target_chain = [target_root] + cmds.listRelatives(target_root, ad=True, type="joint")[::-1]
    targets_dup = []
    for target in target_chain:
        name = target + suffix
        mue_transform.duplicate_transform(target, name)
        targets_dup.append(name)
    for i, target in enumerate(targets_dup[1:]):
        cmds.parent(target, targets_dup[i])
    return targets_dup


def _create_setup_grp(name, target_parent):
    setup_grp = cm.nt.Transform(cmds.createNode("transform", name=name))
    cmds.matchTransform(setup_grp, target_parent)
    return setup_grp