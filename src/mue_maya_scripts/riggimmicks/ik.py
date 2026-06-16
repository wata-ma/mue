from maya import cmds

import cymel.main as cm


def ik_two_bone(
    ctrl_root_matrix_sum_decomposed,
    ctrl_eff_matrix_sum_decomposed,
    ctrl_pv_matrix_sum_decomposed,
    target_root,
    target_mid,
    target_end
    ):
    # TODO: up vector をベクターで渡す。今はint を渡している。
    # TODO: name
    ik = cm.O(cmds.createNode("mue_ikTwoBone"))
    ctrl_root_matrix_sum_decomposed.ot.connectTo(ik.translateRoot)
    ctrl_eff_matrix_sum_decomposed.ot.connectTo(ik.translateEff)
    ctrl_pv_matrix_sum_decomposed.ot.connectTo(ik.translatePv)
    # len
    
    # TODO: name
    len_up = cm.O(cmds.createNode("math_Multiply", name="len_up"))
    target_root.sx.connectTo(len_up.input1)
    len_up.input2.set(target_mid.tx.get())
    len_up.output.connectTo(ik.lengthUp)
    
    # TODO: name
    len_low = cm.O(cmds.createNode("math_Multiply", name="len_low"))
    target_mid.sx.connectTo(len_low.input1)
    len_low.input2.set(target_end.tx.get())
    len_low.output.connectTo(ik.lengthLow)
    
    return ik


