
from maya import cmds
import cymel.main as cm

from ... rigutils import joint_chain




def fk_to_ik(ctrl_fk):
    target_end = cm.O(ctrl_fk.plug("moduleTarget").get())
    targets = [cm.O(target) for target in target_end.target.get().split(",")]
    target_root = targets[0]
    target_mid = targets[1]

    ik_ctrl_str = target_end.ikControl.get()
    ik_ctrl_ls = [cm.O(ik_ctrl) for ik_ctrl in ik_ctrl_str.split(",")]
    ctrl_ik_root = ik_ctrl_ls[0]
    ctrl_ik_mid = ik_ctrl_ls[1]
    ctrl_ik_hand = ik_ctrl_ls[-1]
    ctrl_ik_pv = cm.O(target_end.pvControl.get())
    ctrl_ik_eff = cm.O(target_end.effControl.get())

    # TODO: scale
    ctrl_ik_eff.plug("stretch").set(0)
    pv_pos = joint_chain.calculate_pole_vector_position(target_root, target_mid, target_end)
    cmds.xform(ctrl_ik_pv, worldSpace=True, translation=(pv_pos.x, pv_pos.y, pv_pos.z))
    
    cmds.matchTransform(ctrl_ik_root, target_root, position=True, rotation=False)
    cmds.matchTransform(ctrl_ik_eff, target_end, position=True, rotation=False)
    cmds.matchTransform(ctrl_ik_hand, target_end, position=False, rotation=True)
    
    target_root_scale = target_root.s.get()
    target_mid_scale = target_mid.s.get()
    ctrl_ik_mid_sx = target_mid_scale[0] / target_root_scale[0]

    ctrl_ik_root.plug("stretchUp").set(target_root_scale[0])
    ctrl_ik_mid.plug("stretchLow").set(target_mid_scale[0])
    #ctrl_ik_mid.plug("stretchLow").set(ctrl_ik_mid_sx)
    ctrl_ik_eff.fk.set(0)
    
    

def ik_to_fk(ctrl_ik):
    target_end = cm.O(ctrl_ik.plug("moduleTarget").get())
    targets = [cm.O(target) for target in target_end.target.get().split(",")]
    target_root = targets[0]
    target_mid = targets[1]

    fk_ctrl_str = target_end.plug("fkControl").get()
    fk_ctrls = fk_ctrl_str.split(",")
    fk_ctrls = [cm.O(fk_ctrl) for fk_ctrl in fk_ctrls]
    ctrl_fk_root = fk_ctrls[0]
    ctrl_fk_mid = fk_ctrls[1]
    ctrl_fk_hand = fk_ctrls[2]
    pos = []
    rot = []
    scale = []
    for ctrl_fk, target in zip(
        [ctrl_fk_root, ctrl_fk_mid, ctrl_fk_hand],
        [target_root, target_mid, target_end]):

        target_mat = target.worldMatrix.get() * ctrl_fk.parentInverseMatrix.get()

        pos.append(target_mat.asT())
        rot.append(target_mat.asE())
        scale.append(target_mat.asS())
    # -------------------------------------------------------------------------
    # Set Root Attr
    # -------------------------------------------------------------------------
    ctrl_fk_root.t.set(pos[0])
    ctrl_fk_root.r.set(rot[0])
    ctrl_fk_root.s.set(scale[0])

    # -------------------------------------------------------------------------
    # Set Mid Attr
    # -------------------------------------------------------------------------    
    #ctrl_fk_mid.t.set(pos[1])
    for i, xyz in enumerate("xyz"):
        try:
            ctrl_fk_mid.plug("r" + xyz).set(rot[1][i])
        except:
            pass
    ctrl_fk_mid.sx.set(scale[1].x / scale[0].x)
    ctrl_fk_mid.sy.set(scale[1].y / scale[0].y)
    ctrl_fk_mid.sz.set(scale[1].z / scale[0].z)

    # -------------------------------------------------------------------------
    # Set End Attr
    # -------------------------------------------------------------------------    
    ctrl_fk_hand.t.set(pos[2])
    ctrl_fk_hand.r.set(rot[2])
    ctrl_fk_hand.sx.set(scale[2].x / scale[1].x)
    ctrl_fk_hand.sy.set(scale[2].y / scale[1].y)
    ctrl_fk_hand.sz.set(scale[2].z / scale[1].z)
    ctrl_fk_root.fk.set(1)
