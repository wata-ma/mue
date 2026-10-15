import math

from maya import cmds
from mue_maya_scripts.dependencies import cymel as cm

from ... rigutils import joint_chain
from ...constants import PrimaryAxis, SecondaryAxis



def fk_to_ik(ctrl_fk):
    target_end = cm.O(ctrl_fk.plug("moduleTarget").get())
    targets = [cm.O(target) for target in target_end.target.get().split(",")]
    target_root = targets[0]
    target_mid = targets[1]

    ik_ctrl_str = target_end.ikControl.get()
    ik_ctrl_ls = [cm.O(ik_ctrl) for ik_ctrl in ik_ctrl_str.split(",")]
    ctrl_ik_root = ik_ctrl_ls[0]
    if not ctrl_ik_root.plug("fk").get():
        raise ValueError
    ctrl_ik_mid = ik_ctrl_ls[1]
    ctrl_ik_hand = ik_ctrl_ls[-1]
    ctrl_ik_pv = cm.O(target_end.pvControl.get())
    ctrl_ik_eff = cm.O(target_end.effControl.get())


    ctrl_ik_pv.plug("lock").set(False)
    ctrl_ik_eff.plug("stretch").set(True)
    ctrl_ik_root.plug("stretchUp").set(1)
    ctrl_ik_mid.plug("stretchLow").set(1)

    
    fk_ctrl_str = target_end.fkControl.get()
    fk_ctrl_ls = [cm.O(fk_ctrl) for fk_ctrl in fk_ctrl_str.split(",")]
    cmds.matchTransform(ctrl_ik_eff.name(), fk_ctrl_ls[2].name())


    # -------------------------------------------------------------------------
    # Pole vector position
    # -------------------------------------------------------------------------
    primary_axis = PrimaryAxis(int(target_end.primaryAxis.get()))
    sec_axis = SecondaryAxis(int(target_end.secondaryAxis.get()))
    pv_pos = joint_chain.calculate_pole_vector_position(target_root, target_mid, target_end, primary_axis, sec_axis)
    cmds.xform(ctrl_ik_pv, worldSpace=True, translation=(pv_pos.x, pv_pos.y, pv_pos.z))    

    
    # -------------------------------------------------------------------------
    # Rot
    # -------------------------------------------------------------------------
    # target foot world mat in fk
    ctrl_ik_hand.plug("fk").set(1)
    target_foot_fk = target_end.worldMatrix.get()

    # ctrl and target offset in ik
    ctrl_ik_hand.plug("fk").set(0)
    target_foot_ik = target_end.worldMatrix.get()
    ctrl_foot_ik_world_inv_mat = ctrl_ik_hand.worldInverseMatrix.get()
    offset = target_foot_ik * ctrl_foot_ik_world_inv_mat

    # set
    cmds.xform(ctrl_ik_hand, rotation=(offset.inverse()*target_foot_fk).asD(), ws=True)
    ctrl_ik_hand.plug("fk").set(1)

    # -------------------------------------------------------------------------
    # Pos
    # -------------------------------------------------------------------------
    ctrl_ik_hand.plug("fk").set(1)
    target_foot_fk = target_end.worldMatrix.get()
    # ctrl and target offset in ik
    ctrl_ik_hand.plug("fk").set(0)
    target_foot_ik = target_end.worldMatrix.get()
    ctrl_foot_ik_world_inv_mat = ctrl_ik_hand.worldInverseMatrix.get()
    offset = target_foot_ik*ctrl_foot_ik_world_inv_mat
    # set
    cmds.xform(ctrl_ik_eff, t=(offset.inverse()*target_foot_fk).asT(), ws=True)
    ctrl_ik_root.plug("fk").set(0)
    target_root_s_in_ik = target_root.s.get()
    target_mid_s_in_ik = target_mid.s.get()
    ctrl_ik_root.plug("fk").set(1)
    target_root_s_in_fk = target_root.s.get()
    target_mid_s_in_fk = target_mid.s.get()
    stretch_up_value = target_root_s_in_fk[0] / target_root_s_in_ik[0]
    stretch_low_value = target_mid_s_in_fk[0] / target_mid_s_in_ik[0]
    
    ctrl_ik_root.plug("fk").set(0)
    ctrl_ik_root.plug("stretchUp").set(stretch_up_value)
    ctrl_ik_root.sy.set(fk_ctrl_ls[0].sy.get())
    ctrl_ik_root.sz.set(fk_ctrl_ls[0].sz.get())

    ctrl_ik_mid.plug("stretchLow").set(stretch_low_value)
    ctrl_ik_mid.sy.set(fk_ctrl_ls[1].sy.get())
    ctrl_ik_mid.sz.set(fk_ctrl_ls[1].sz.get())
    
    ctrl_ik_hand.s.set(fk_ctrl_ls[2].s.get())


def ik_to_fk(ctrl_ik):
    module_target = cm.O(ctrl_ik.plug("moduleTarget").get())

    targets = [
        cm.O(target)
        for target in module_target.target.get().split(",")
    ]
    target_root = targets[0]
    target_mid = targets[1]
    target_end = targets[2]

    fk_ctrls = [
        cm.O(fk_ctrl)
        for fk_ctrl in module_target.plug("fkControl").get().split(",")
    ]
    ctrl_fk_root = fk_ctrls[0]
    ctrl_fk_mid = fk_ctrls[1]
    ctrl_fk_hand = fk_ctrls[2]

    if ctrl_fk_root.plug("fk").get():
        raise ValueError

    # IK姿勢を変更前に保存
    target_world_mats = [
        cm.Matrix(target.worldMatrix.get())
        for target in targets
    ]

    scale = [
        cm.Vector(target.s.get())
        for target in targets
    ]

    # -------------------------------------------------------------------------
    # Set Root Attr
    # -------------------------------------------------------------------------
    root_world_mat = target_world_mats[0]

    ctrl_fk_root.setT(root_world_mat.asT(), ws=True)
    ctrl_fk_root.setQ(root_world_mat.asQ(), ws=True)
    ctrl_fk_root.s.set(scale[0])

    # -------------------------------------------------------------------------
    # Set Mid Attr
    # -------------------------------------------------------------------------

    # Root を合わせた「後」の parentInverseMatrix を使う
    mid_local_mat = (
        target_world_mats[1]
        * ctrl_fk_mid.parentInverseMatrix.get()
    )

    mid_rot = mid_local_mat.asQ().asE(ctrl_fk_mid.ro.get())

    for i, xyz in enumerate("xyz"):
        plug = ctrl_fk_mid.plug("r" + xyz)

        if plug.isLocked():
            continue

        res = mid_rot[i]

        if res > math.pi:
            res -= 2 * math.pi

        plug.set(res)

    ctrl_fk_mid.sx.set(scale[1].x / scale[0].x)
    ctrl_fk_mid.sy.set(scale[1].y / scale[0].y)
    ctrl_fk_mid.sz.set(scale[1].z / scale[0].z)

    # -------------------------------------------------------------------------
    # Set End Attr
    # -------------------------------------------------------------------------
    ctrl_fk_hand.setQ(target_world_mats[2].asQ(), ws=True)

    ctrl_fk_hand.sx.set(target_end.sx.get())
    ctrl_fk_hand.sy.set(target_end.sy.get())
    ctrl_fk_hand.sz.set(target_end.sz.get())

    ctrl_fk_root.fk.set(1)