
from maya import cmds
import cymel.main as cm

import cymel.main as cm

from ... rigutils import joint_chain


# constrain bone
def _get_offset_matrix(p, jnt):
    jnt_world_mat = jnt.worldMatrix.get()
    p_world_inv_mat = p.worldInverseMatrix.get()
    return jnt_world_mat * p_world_inv_mat
# sdk コントローラかそうじゃないかで処理が変わる。
# これは カーブコントローラ

def ik_to_fk(
        ctrl_ik_pv, ctrl_ik_eff, ctrl_ik_foot, ctrl_ik_ball, ctrl_ik_toe, ctrl_ik_heel, eff_ik,
        ctrl_fk_root, ctrl_fk_mid, ctrl_fk_foot, ctrl_fk_ball):
    
    # TODO: scale

    pv_pos = joint_chain.calculate_pole_vector_position(ctrl_fk_root, ctrl_fk_mid, ctrl_fk_foot)
    cmds.xform(ctrl_ik_pv, worldSpace=True, translation=(pv_pos.x, pv_pos.y, pv_pos.z))
    
    # foot control の roll 以外の回転は ctrl_ik_foot の方で吸収する。
    ctrl_ik_ball.rotate.set((0, 0, 0))
    ctrl_ik_toe.rotate.set((0, 0, 0))
    ctrl_ik_heel.rotate.set((0, 0, 0))
    
    cmds.matchTransform(ctrl_ik_eff, ctrl_fk_foot, position=True, rotation=False)
    cmds.matchTransform(ctrl_ik_foot, ctrl_fk_foot, position=False, rotation=True)

    # TODO: どのアトリビュートにどのようにセットするかはセカンダリ軸に依存する。
    #       現状 NEGATIVE Y で実装する。
    ctrl_fk_ball_rot = ctrl_fk_ball.ry.get()
    ctrl_ik_heel.ry.set(ctrl_fk_ball_rot)
    ctrl_ik_ball.ry.set(-ctrl_fk_ball_rot)


    offset_pos = _get_offset_matrix(ctrl_ik_eff, eff_ik).asT()
    neg_offset_pos = offset_pos* -1
    neg_offset_mat = cm.Matrix(cm.Vector(), cm.Vector(), cm.Vector(), neg_offset_pos)
    foot_ik_ctrl_pos = (neg_offset_mat * ctrl_ik_eff.matrix.get()).asT()
    ctrl_ik_eff.translate.set(foot_ik_ctrl_pos)
    ctrl_ik_eff.fk.set(0)



def fk_to_ik(
        ctrl_fk_root, ctrl_fk_mid, ctrl_fk_foot, ctrl_fk_ball,
        target_root, target_mid, target_end, target_ball):
    
    pos = []
    rot = []
    scale = []
    for ctrl_fk, target in zip([ctrl_fk_root, ctrl_fk_mid, ctrl_fk_foot, ctrl_fk_ball], [target_root, target_mid, target_end, target_ball]):
        target_mat = target.worldMatrix.get() * ctrl_fk.parentInverseMatrix.get()
    
        pos.append(target_mat.asT())
        rot.append(target_mat.asE())
        scale.append(target_mat.asS())
    for i, ctrl_fk in enumerate([ctrl_fk_root, ctrl_fk_mid, ctrl_fk_foot, ctrl_fk_ball]):
        ctrl_fk.t.set(pos[i])
        ctrl_fk.r.set(rot[i])
        if i == 0:
            ctrl_fk.s.set(scale[i])
        else:
            ctrl_fk.sx.set(scale[i].x / scale[i-1].x)
            ctrl_fk.sy.set(scale[i].y / scale[i-1].y)
            ctrl_fk.sz.set(scale[i].z / scale[i-1].z)
            
    ctrl_fk_root.fk.set(1)