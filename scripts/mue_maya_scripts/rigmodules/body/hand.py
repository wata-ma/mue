from maya import cmds

import cymel.main as cm

import mue_maya_scripts.utils.transform as mue_transform
import mue_maya_scripts.riggimmicks.control as mue_ctrl
import mue_maya_scripts.riggimmicks.fkChain as mue_fk_chain
import mue_maya_scripts.riggimmicks.fkSDKChain as mue_fk_sdk_chain

import importlib
importlib.reload(mue_fk_chain)
importlib.reload(mue_fk_sdk_chain)


def build(targets_root, target_parent):
    setup_grp = _create_setup_grp(target_parent.name() + "_setup_grp", target_parent)
    for target_root in targets_root:
        target_chain_name = [target_root.name()] + cmds.listRelatives(target_root, allDescendents=True)[::-1]
        target_chain = [cm.nt.Joint(target_name) for target_name in target_chain_name]
        ctrl_chain_name = [target.name() + "_ctrl" for target in target_chain]
        ctrl_chain = mue_ctrl.create_controller_chain(ctrl_chain_name, target_chain, target_parent)
        
        target_chain_sdk_name = duplicate_target_chain(target_root)
        target_chain_sdk = [cm.nt.Joint(target_name) for target_name in target_chain_sdk_name]
        cmds.parent(target_chain_sdk[0], setup_grp)
        ctrl_chain_sdk_name = [target_sdk.name() + "_sdk" for target_sdk in target_chain_sdk]
        ctrl_chain_sdk = mue_ctrl.create_controller_chain(ctrl_chain_sdk_name, target_chain_sdk, setup_grp)

        mue_fk_chain.build(ctrl_chain_sdk, target_chain_sdk, setup_grp)
        mue_fk_sdk_chain.build(
            ctrl_chain,
            ctrl_chain_sdk,
            
            target_chain,
            target_chain_sdk,
            
            target_parent)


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