def test_build():
    import maya.cmds as cmds
    from mue_maya_scripts.dependencies import cymel as cm

    import mue_maya_scripts.riggimmicks.control as mue_ctrl
    import mue_maya_scripts.riggimmicks.fkChain as mue_fk_chain
    import mue_maya_scripts.rigutils.rotation as mue_rot

    import importlib
    importlib.reload(mue_fk_chain)
    importlib.reload(mue_ctrl)
    # create_controls
    target_parent = cm.O("chain:target_parent")
    ctrl_root = cm.O("root_ctrl")
    ctrl_parent = mue_ctrl.Control.createNode(target_parent.name() + "_ctrl", target_parent, ctrl_root)
    target_name_ls = ["chain:joint1", "chain:joint2", "chain:joint3", "chain:joint4", "chain:joint5", "chain:joint6", "chain:joint7", "chain:joint8"]
    ctrl_name_ls = [target + "_ctrl" for target in target_name_ls]
    ctrls = mue_ctrl.create_controller_chain(ctrl_name_ls, target_name_ls, target_parent)
    for ctrl in ctrls:
        ctrl.apply_shapes()
    targets = [cm.nt.Joint(target_name) for target_name in target_name_ls]
    mue_fk_chain.build(ctrls, targets, target_parent)