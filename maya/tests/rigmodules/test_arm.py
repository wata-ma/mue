def test_main():
    from maya import cmds
    from mue_maya_scripts.dependencies import cymel as cm
    import mue_maya_scripts.riggimmicks.control as mue_ctrl
    import mue_maya_scripts.rigmodules.arm as mue_arm

    import importlib
    importlib.reload(mue_ctrl)
    importlib.reload(mue_arm)
    
    # nodes in scene ###########################
    target_limb = cm.selection()
    target_root = target_limb[0]
    target_mid = target_limb[1]
    target_end = target_limb[2]

    ctrl_parent = "parent_ctrl"
    target_pv = "target_pv"    # locator

    # input ###############################################
    limb = mue_arm.Limb.ARM
    limb_value = limb.value

    # main ################################################
    end_parts_name = mue_arm.get_limb_end_parts(limb)

    grp_setup_name = target_end.name().replace(end_parts_name, limb_value) + "_setup_grp"
    grp_setup = cm.O(cmds.createNode("transform", name=grp_setup_name))


    # fk controller #
    ctrl_root_fk_name = target_root.name() + "_fk_ctrl"
    ctrl_mid_fk_name = target_mid.name() + "_fk_ctrl"
    ctrl_end_fk_name = target_end.name() + "_fk_ctrl"

    fk_ctrl_ls = [ctrl_root_fk_name, ctrl_mid_fk_name, ctrl_end_fk_name]
    mue_ctrl.create_controller_chain(fk_ctrl_ls, target_limb, ctrl_parent)    # TODO: apply_shape

    # ik controller #
    ctrl_root_ik_name = target_root.name() + "_ik_ctrl"
    ctrl_mid_ik_name = target_mid.name() + "_ik_ctrl"
    ctrl_end_ik_eff_name = target_end.name().replace(mue_arm.get_limb_end_parts(limb), limb_value) + "_eff_ik_ctrl"    # pos
    ctrl_end_ik_name = target_end.name() + "_ik_ctrl"    # scale and rot
    ctrl_pv_ik_name = target_end.name().replace(mue_arm.get_limb_end_parts(limb), limb_value) + "_pv_ik_ctrl"    # pos

    ctrl_root_ik, ctrl_mid_ik = mue_ctrl.create_controller_chain((ctrl_root_ik_name, ctrl_mid_ik_name), (target_root, target_mid), ctrl_parent)    # TODO: apply_shape
    # TODO: ctrl_eff はワールド軸か？
    # TODO: ctrl_chain だがbuild_controller_chain を実行していない。limb_end のコントローラは特殊だから、
    #       別関数、またはクラスで定義するか？
    #       なぜctrl_chain じゃなくて個別で作っているか説明できる？
    ctrl_ik_eff = mue_ctrl.Control.createNode(ctrl_end_ik_eff_name, target_end, ctrl_parent)
    ctrl_ik_end = mue_ctrl.Control.createNode(ctrl_end_ik_name, target_end, ctrl_ik_eff)
    # TODO: ctrl_pv の位置を決める関数
    ctrl_ik_pv = mue_ctrl.Control.createNode(ctrl_pv_ik_name, target_pv, ctrl_parent)



