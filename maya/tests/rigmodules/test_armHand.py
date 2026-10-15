def test_build_hand():
    from mue_maya_scripts.dependencies import cymel as cm
    
    import mue_maya_scripts.riggimmicks.target as mue_target
    import mue_maya_scripts.rigmodules.body.hand as mue_hand

    import importlib
    
    importlib.reload(mue_target)
    importlib.reload(mue_hand)


    target_root_ls = [
        cm.nt.Joint('armHand:index_metacarpal_l'),
        cm.nt.Joint('armHand:middle_metacarpal_l'),
        cm.nt.Joint('armHand:ring_metacarpal_l'),
        cm.nt.Joint('armHand:pinky_metacarpal_l'),
        cm.nt.Joint('armHand:thumb_01_l')]    
    ctrl_parent = cm.O("armHand:hand_l")

    mue_hand.build(target_root_ls, ctrl_parent)

def test_build_hand_():
    from maya import cmds

    from mue_maya_scripts.dependencies import cymel as cm

    import mue_maya_scripts.rigutils.transform as mue_transform
    import mue_maya_scripts.riggimmicks.control as mue_ctrl
    import mue_maya_scripts.riggimmicks.fkSDKChain as mue_fk_sdk_chain

    import importlib
    importlib.reload(mue_fk_sdk_chain)


    def duplicate_target_chain(target_root: str, suffix="_sdk"):
        """_summary_

        Args:
            target_root (str): _description_
            suffix (str, optional): _description_. Defaults to "_sdk".

        Returns:
            cm.nt.Joint: _description_
        """
        target_chain = [target_root] + cmds.listRelatives(target_root, ad=True, type="joint")[::-1]
        targets_dup = []
        for target in target_chain:
            name = target + suffix
            mue_transform.duplicate_transform(target, name)
            targets_dup.append(cm.nt.Joint(name))
        for i, target in enumerate(targets_dup[1:]):
            cmds.parent(target, targets_dup[i])
        return targets_dup
    
    # metacarpal の有無は関係ない。    
    target_root_ls = [
        cm.nt.Joint('armHand:index_metacarpal_l'),
        cm.nt.Joint('armHand:middle_metacarpal_l'),
        cm.nt.Joint('armHand:ring_metacarpal_l'),
        cm.nt.Joint('armHand:pinky_metacarpal_l'),
        cm.nt.Joint('armHand:thumb_01_l')]    
    ctrl_parent = cm.O("armHand:hand_l")

    setup_grp = cm.nt.Transform(cmds.createNode("transform", name="setup_grp"))
    cmds.matchTransform(setup_grp, ctrl_parent)
    for target_root in target_root_ls:
        targets_ = [target_root.name()] + cmds.listRelatives(target_root, allDescendents=True)[::-1]
        targets = [cm.nt.Joint(target) for target in targets_]
        targets_sdk = duplicate_target_chain(target_root.name())
        cmds.parent(targets_sdk[0], setup_grp)
        ctrls_name = [target.name() + "_ctrl" for target in targets]
        ctrls = mue_ctrl.create_controller_chain(ctrls_name, targets, ctrl_parent)

        ctrls_sdk_name = [target.name() + "_sdk_ctrl" for target in targets]
        ctrls_sdk = mue_ctrl.create_controller_chain(ctrls_sdk_name, targets_sdk, setup_grp)
        
        mue_fk_sdk_chain.build(ctrls, ctrls_sdk, targets, targets_sdk, ctrl_parent, setup_grp)