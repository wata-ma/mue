from maya import cmds

import cymel.main as cm


def create_effector(target_end, ctrl_ball):
    """
    target_end(cm.nt.Transform):
        位置合わせのための
    ctrl_ball(cm.nt.Transform):
        effector の親
    """
    pass


def matrix_sum_ctrls_eff_foot(effector, ctrl_ball, ctrl_toe, ctrl_heel, ctrl_end, ctrl_eff):
    ctrls_foot = [ctrl_ball, ctrl_toe, ctrl_heel]
    ctrls = ctrls_foot + [ctrl_end, ctrl_eff]
    mm = cm.O(cmds.createNode("multMatrix"))
    mm.matrixIn[0].set(effector.matrix.get())
    for i, ctrl in enumerate(ctrls, start=1):
        cmds.connectAttr(ctrl.matrixSum, mm.name() + f"matrixIn[{i}]")
    return mm.matrixSum


def constrain_target_end(attr_matrix_sum_ctrls_eff_foot, target_root, target_mid, target_end):
    # eff -> target end rot
    mm = cm.O(cmds.createNode("multMatrix"))
    attr_matrix_sum_ctrls_eff_foot.connectTo(mm.matrixIn[0])
    target_root.inverseMatrix.connectTo(mm.matrixIn[1])
    target_mid.inverseMatrix.connectTo(mm.matrixIn[2])

    cm_ = cm.O(cmds.createNode("composeMatrix"))
    target_mid[1].s.connectTo(cm_.inputScale)
    cm_.outputMatrix.connectTo(mm.matrixIn[3])
    
    target_jo_inv = cm.E(target_end.jointOrient.get()).asM().inverse()
    mm.matrixIn[5].set(target_jo_inv)
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target_end.rx)
    dm.ory.connectTo(target_end.ry)
    dm.orz.connectTo(target_end.rz)


def constrain_target_ball():
    # ctrl toe -> target ball
    pass


def ik_two_bone(
    attr_matrix_sum_ctrls_eff_foot,
        
    ctrl_root_matrix_sum_decomposed,
    ctrl_pv_matrix_sum_decomposed,

    target_root,
    target_mid,
    target_end
    ):
    # TODO: up vector をベクターで渡す。今はint を渡している。
    # TODO: name
    ik = cm.O(cmds.createNode("mue_ikTwoBone"))
    ctrl_root_matrix_sum_decomposed.ot.connectTo(ik.translateRoot)

    #ctrl_eff_matrix_sum_decomposed.ot.connectTo(ik.translateEff)    # ここが通常のlimb とは違うところ。

    dm = cm.O(cmds.createNode("decomposeMatrix"))
    attr_matrix_sum_ctrls_eff_foot.connectTo(dm.inputMatrix)
    dm.ot.connectTo(ik.translateEff)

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


