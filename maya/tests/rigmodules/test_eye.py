
def test_build():
    from mue_maya_scripts.dependencies import cymel as cm

    import mue_maya_scripts.rigmodules.face.eye as mue_eye

    import importlib
    importlib.reload(mue_eye)


    #def build(main_target, targets, frames, ctrl_parent, setup_grp, driver_attrs=None):
    sl = cm.selection()
    main_target = sl[0]
    targets = sl[1:]
    ctrl_parent = cm.O("root_ctrl")
    grp_setup = cm.O("eye_sdk_grp")
    # 既存シーンにアニメーションなし
    mue_eye.build(main_target, targets, (0, 1), ctrl_parent, grp_setup)