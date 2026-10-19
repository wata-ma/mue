def test_build():
    import maya.cmds as cmds
    from mue_maya_scripts.dependencies import cymel as cm

    import mue_maya_scripts.rigutils.transform as mue_transform
    import mue_maya_scripts.riggimmicks.control as mue_ctrl
    import mue_maya_scripts.riggimmicks.fkSDKChain as mue_fk_sdk_chain

    import importlib
    importlib.reload(mue_fk_sdk_chain)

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

    target_chain_name = [
        "chain:joint1",
        "chain:joint2",
        "chain:joint3",
        "chain:joint4",
        "chain:joint5",
        "chain:joint6",
        "chain:joint7",
        "chain:joint8"]
    ctrl_parent = cm.O("chain:target_parent")

    target_chain = [cm.nt.Joint(target_name) for target_name in target_chain_name]
    target_root = target_chain[0]
    target_chain_sdk = duplicate_target_chain(target_root)
    
    target_sdk_root = target_chain_sdk[0]
    setup_grp = cm.nt.Transform(cmds.createNode("transform", name="setup_grp"))

    cmds.matchTransform(setup_grp, ctrl_parent)
    cmds.parent(target_sdk_root, setup_grp)

    # ctrl sdk chain
    ctrl_chain_sdk_name = [target_name + "_sdk_ctrl" for target_name in target_chain_name]
    ctrl_chain_sdk = mue_ctrl.create_controller_chain(ctrl_chain_sdk_name, target_chain_sdk, setup_grp)

    target_chain_sdk = [cm.nt.Joint(target_name) for target_name in target_chain_sdk]
    
    # fk chain
    ctrl_chain_name = [target_name + "_ctrl" for target_name in target_chain_name]
    ctrl_chain = mue_ctrl.create_controller_chain(ctrl_chain_name, target_chain, ctrl_parent)
    mue_fk_sdk_chain.build(
        ctrl_chain,
        ctrl_chain_sdk,
        
        target_chain,
        target_chain_sdk,
        
        ctrl_parent,
        setup_grp)