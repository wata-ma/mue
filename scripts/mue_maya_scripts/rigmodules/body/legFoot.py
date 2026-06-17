from maya import cmds
import cymel.main as cm

import cymel.main as cm
# constrain bone
def get_offset_matrix(p, jnt):
    jnt_world_mat = jnt.worldMatrix.get()
    p_world_inv_mat = p.worldInverseMatrix.get()
    return jnt_world_mat * p_world_inv_mat

# init
foot_roll_attr = cm.O("leg_l_settings_ctrl")
foot_ik_ctrl, foot_bone = cm.selection
foot_bone_bw_solve = cm.O(foot_bone.name() + "_BW_Solve")
offset_mat = get_offset_matrix(foot_ik_ctrl, foot_bone)


# main
ball_bone_bw_solve_rz = cm.O("ball_l_ik_BW_Solve").rz.getu()
cmds.matchTransform(foot_ik_ctrl, foot_bone_bw_solve)
# rot
# bone が0 以下だと変になる
# o 以下になったらball fk ctrl に何とかしてもらう
foot_ik_ctrl.rotate.set((offset_mat.inverse() * foot_ik_ctrl.worldMatrix.get()).asE())
cmds.setAttr(foot_ik_ctrl.name() + ".rx", cmds.getAttr(foot_ik_ctrl.name() + ".rotateX") - ball_bone_bw_solve_rz)

foot_roll_attr.FootRoll.set(- ball_bone_bw_solve_rz)

offset_pos = get_offset_matrix(foot_ik_ctrl, foot_bone).asT()# 差分を考慮する前のコントローラである子にボーンを置いた値
# コントローラとボーンには開きがある。その開きの値がうえのoffset_pos である。開いた分を移動させる


# translate
neg_offset_pos = offset_pos* -1
# これが目標の値だが、これはまだコントローラを親としたときの値だから、ローカライズしなきゃならん。

neg_offset_mat = cm.Matrix(cm.Vector(), cm.Vector(), cm.Vector(), neg_offset_pos)
foot_ik_ctrl_pos = (neg_offset_mat * foot_ik_ctrl.matrix.get()).asT()
# neg_offset_mat をコントローラと同じ階層にする

foot_ik_ctrl.translate.set(foot_ik_ctrl_pos)