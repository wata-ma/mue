
from maya import cmds
import cymel.main as cm

from ... rigutils import joint_chain




def ik_to_fk(
        ctrl_ik_root, ctrl_ik_pv, ctrl_ik_eff, ctrl_ik_hand,
        target_root, target_mid, target_end):
    
    # TODO: scale

    pv_pos = joint_chain.calculate_pole_vector_position(target_root, target_mid, target_end)
    cmds.xform(ctrl_ik_pv, worldSpace=True, translation=(pv_pos.x, pv_pos.y, pv_pos.z))
    
    cmds.matchTransform(ctrl_ik_root, target_root, position=True, rotation=False)
    cmds.matchTransform(ctrl_ik_eff, target_end, position=True, rotation=False)
    cmds.matchTransform(ctrl_ik_hand, target_end, position=False, rotation=True)
    ctrl_ik_eff.fk.set(0)

def fk_to_ik(
        ctrl_fk_root, ctrl_fk_mid, ctrl_fk_hand,
        target_root, target_mid, target_end):
    
    pos = []
    rot = []
    scale = []
    for ctrl_fk, target in zip([ctrl_fk_root, ctrl_fk_mid, ctrl_fk_hand], [target_root, target_mid, target_end]):
        target_mat = target.worldMatrix.get() * ctrl_fk.parentInverseMatrix.get()
    
        pos.append(target_mat.asT())
        rot.append(target_mat.asE())
        scale.append(target_mat.asS())
    for i, ctrl_fk in enumerate([ctrl_fk_root, ctrl_fk_mid, ctrl_fk_hand]):
        ctrl_fk.t.set(pos[i])
        ctrl_fk.r.set(rot[i])
        if i == 0:
            ctrl_fk.s.set(scale[i])
        else:
            ctrl_fk.sx.set(scale[i].x / scale[i-1].x)
            ctrl_fk.sy.set(scale[i].y / scale[i-1].y)
            ctrl_fk.sz.set(scale[i].z / scale[i-1].z)
            
    ctrl_fk_root.fk.set(1)