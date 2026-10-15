import math


from maya import cmds


from mue_maya_scripts.dependencies import cymel as cm


from ...import utils
from ...constants import XYZ, PrimaryAxis, SecondaryAxis
from ... rigutils import joint_chain
from ... rigutils.sdk import main as sdk


def fk_to_ik(ctrl_fk):
    target_ball = cm.O(ctrl_fk.plug("moduleTarget").get())
    targets = [cm.O(target) for target in target_ball.target.get().split(",")]
    target_root = targets[0]
    target_mid = targets[1]
    target_end = targets[2]

    ik_ctrl_str = target_ball.ikControl.get()
    ik_ctrl_ls = [cm.O(ik_ctrl) for ik_ctrl in ik_ctrl_str.split(",")]
    ctrl_ik_root = ik_ctrl_ls[0]
    if not ctrl_ik_root.plug("fk").get():
        raise ValueError
    ctrl_ik_mid = ik_ctrl_ls[1]
    ctrl_ik_foot = ik_ctrl_ls[-1]
    ctrl_ik_pv = cm.O(target_ball.pvControl.get())
    ctrl_ik_eff = cm.O(target_ball.effControl.get())
    ctrl_sdk_ball = cm.O(target_ball.ballSdkControl.get())
    ctrl_sdk_driver = cm.O(target_ball.sdkDriverControl.get())
    ctrl_ik_ball = cm.O(target_ball.ballControl.get())

    ctrl_ik_pv.plug("lock").set(False)
    ctrl_ik_eff.plug("stretch").set(True)
    ctrl_ik_root.plug("stretchUp").set(1)
    ctrl_ik_mid.plug("stretchLow").set(1)

    
    fk_ctrl_str = target_ball.fkControl.get()
    fk_ctrl_ls = [cm.O(fk_ctrl) for fk_ctrl in fk_ctrl_str.split(",")]
    cmds.matchTransform(ctrl_ik_eff.name(), fk_ctrl_ls[2].name())

    # -------------------------------------------------------------------------
    # Driver
    # -------------------------------------------------------------------------
    ctrl_ik_root.plug("fk").set(1)
    ctrl_sdk_driver.plug("toeRoll").set(0)
    ctrl_sdk_driver.plug("heelRoll").set(0)
    # foot control の roll 以外の回転は ctrl_ik_foot の方で吸収する。
    sdk_node = sdk.get_sdk_nodes(ctrl_sdk_ball, driven_attr_r=True)[0]
    
    ball_rotate_axis = XYZ(int(target_ball.plug("ballRotateAxis").get()))
    _extend_key_range(sdk_node, fk_ctrl_ls[-1], ctrl_sdk_ball, ball_rotate_axis)
    input_t = sdk.calc_input_t_from_out_rot(sdk_node, fk_ctrl_ls[-1].name())
    ctrl_sdk_driver.plug("ballRoll").set(input_t)
    ctrl_ik_root.plug("fk").set(0)

    # -------------------------------------------------------------------------
    # Pole vector position
    # -------------------------------------------------------------------------
    ctrl_ik_root.plug("fk").set(1)
    pri_axis = PrimaryAxis(int(target_ball.primaryAxis.get()))
    sec_axis = SecondaryAxis(int(target_ball.secondaryAxis.get()))
    pv_pos = joint_chain.calculate_pole_vector_position(target_root, target_mid, target_end, pri_axis, sec_axis)
    cmds.xform(ctrl_ik_pv, worldSpace=True, translation=(pv_pos.x, pv_pos.y, pv_pos.z))    
    
    # -------------------------------------------------------------------------
    # Rot
    # -------------------------------------------------------------------------
    # target foot world mat in fk
    ctrl_ik_foot.plug("fk").set(1)
    target_foot_fk = target_end.worldMatrix.get()

    # ctrl and target offset in ik
    ctrl_ik_foot.plug("fk").set(0)
    target_foot_ik = target_end.worldMatrix.get()
    ctrl_foot_ik_world_inv_mat = ctrl_ik_foot.worldInverseMatrix.get()
    offset = target_foot_ik * ctrl_foot_ik_world_inv_mat

    # set
    cmds.xform(ctrl_ik_foot, rotation=(offset.inverse()*target_foot_fk).asD(), ws=True)
    ctrl_ik_foot.plug("fk").set(1)

    # -------------------------------------------------------------------------
    # Pos
    # -------------------------------------------------------------------------
    ctrl_ik_foot.plug("fk").set(1)
    target_foot_fk = target_end.worldMatrix.get()
    # ctrl and target offset in ik
    ctrl_ik_foot.plug("fk").set(0)
    target_foot_ik = target_end.worldMatrix.get()
    ctrl_foot_ik_world_inv_mat = ctrl_ik_foot.worldInverseMatrix.get()
    offset = target_foot_ik*ctrl_foot_ik_world_inv_mat
    # set
    cmds.xform(ctrl_ik_eff, t=(offset.inverse()*target_foot_fk).asT(), ws=True)
    # -------------------------------------------------------------------------
    # Scale
    # -------------------------------------------------------------------------
    ctrl_ik_foot.plug("fk").set(0)
    target_root_s_in_ik = target_root.s.get()
    target_mid_s_in_ik = target_mid.s.get()
    ctrl_ik_foot.plug("fk").set(1)
    target_root_s_in_fk = target_root.s.get()
    target_mid_s_in_fk = target_mid.s.get()
    stretch_up_value = target_root_s_in_fk[0] / target_root_s_in_ik[0]
    stretch_low_value = target_mid_s_in_fk[0] / target_mid_s_in_ik[0]
    
    ctrl_ik_foot.plug("fk").set(0)
    ctrl_ik_root.plug("stretchUp").set(stretch_up_value)
    ctrl_ik_root.sy.set(fk_ctrl_ls[0].sy.get())
    ctrl_ik_root.sz.set(fk_ctrl_ls[0].sz.get())

    ctrl_ik_mid.plug("stretchLow").set(stretch_low_value)
    ctrl_ik_mid.sy.set(fk_ctrl_ls[1].sy.get())
    ctrl_ik_mid.sz.set(fk_ctrl_ls[1].sz.get())
    
    ctrl_ik_foot.uniformScale.set(target_end.sx.get())

    # ball
    ctrl_ik_foot.plug("fk").set(1)
    target_ball_scale_in_fk = target_ball.s.get()
    target_end_scale_in_fk = target_end.s.get()
    res = [
        target_ball_scale_in_fk[0] / target_end_scale_in_fk[0],
        target_ball_scale_in_fk[1] / target_end_scale_in_fk[1],
        target_ball_scale_in_fk[2] / target_end_scale_in_fk[2]]
    ctrl_ik_ball.s.set(res)
    ctrl_ik_foot.plug("fk").set(0)
    ctrl_ik_eff.plug("stretch").set(True)


def _extend_key_range(sdk_node, ball_fk_ctrl, ball_ik_sdk_ctrl, axis: XYZ):
    
    ball_fk_ctrl_rot = cmds.getAttr(ball_fk_ctrl.r)[0]
    sdk_node = cm.O(sdk.get_sdk_nodes(ball_ik_sdk_ctrl, driven_attr_r=True)[0])
    keys_values = sdk_node.plug("keys").get()
    key_t_values = [keys_value[0] for keys_value in keys_values]
    key_rot_values = [keys_value[1:-1] for keys_value in keys_values]
    replaced_key_rot_values = utils.replace_out_of_range_value(ball_fk_ctrl_rot, key_rot_values, axis.value)
    for i, (t, rot) in enumerate(zip(key_t_values, replaced_key_rot_values[::-1])):
        sdk.set_key_value(sdk_node, i, t, [-r for r in rot])



def ik_to_fk(ctrl_ik):
    target_ball = cm.O(ctrl_ik.plug("moduleTarget").get())
    targets = [cm.O(target) for target in target_ball.target.get().split(",")]
    target_root = targets[0]
    target_mid = targets[1]
    target_end = targets[2]

    fk_ctrl_str = target_ball.plug("fkControl").get()
    fk_ctrls = fk_ctrl_str.split(",")
    fk_ctrls = [cm.O(fk_ctrl) for fk_ctrl in fk_ctrls]
    ctrl_fk_root = fk_ctrls[0]
    if ctrl_fk_root.plug("fk").get():
        raise ValueError
    ctrl_fk_mid = fk_ctrls[1]
    ctrl_fk_hand = fk_ctrls[2]
    ctrl_ball = fk_ctrls[-1]
    pos = []
    rot = []
    scale = []
    for ctrl_fk, target in zip(
        [ctrl_fk_root, ctrl_fk_mid, ctrl_fk_hand, ctrl_ball],
        [target_root, target_mid, target_end, target_ball]):

            target_mat = target.worldMatrix.get() * ctrl_fk.parentInverseMatrix.get()

            pos.append(target_mat.asT())
            rot.append(target_mat.asE())
            scale.append(cm.Vector(target.s.get()))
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
            res = rot[1][i]
            if res > math.pi:
                res -= 2*math.pi
            ctrl_fk_mid.plug("r" + xyz).set(res)
        except:
            pass
    ctrl_fk_mid.sx.set(scale[1].x / scale[0].x)
    ctrl_fk_mid.sy.set(scale[1].y / scale[0].y)
    ctrl_fk_mid.sz.set(scale[1].z / scale[0].z)

    # -------------------------------------------------------------------------
    # Set End Attr
    # -------------------------------------------------------------------------    
    #ctrl_fk_hand.t.set(pos[2])
    ctrl_fk_hand.r.set(rot[2])
    ctrl_fk_hand.uniformScale.set(target_end.sx.get())
    #ctrl_fk_hand.sx.set(scale[2].x / scale[1].x)
    #ctrl_fk_hand.sy.set(scale[2].y / scale[1].y)
    #ctrl_fk_hand.sz.set(scale[2].z / scale[1].z)

    # -------------------------------------------------------------------------
    # Set Ball Attr
    # -------------------------------------------------------------------------
    ctrl_sdk_ball = cm.O(target_ball.plug("ballSdkControl").get())
    sdk_node = sdk.get_sdk_nodes(
        ctrl_sdk_ball,
        driven_attr_r=True,
    )[0]

    sdk_rot = cmds.getAttr(
        sdk_node + ".outRotate"
    )[0]

    for i, xyz in enumerate("xyz"):
        try:
            cmds.setAttr(
                (ctrl_ball).plug("r" + xyz).name(),
                -sdk_rot[i],
            )
        except:
            pass
    ctrl_ball.sx.set(scale[3].x / scale[2].x)
    ctrl_ball.sy.set(scale[3].y / scale[2].y)
    ctrl_ball.sz.set(scale[3].z / scale[2].z)
    
    ctrl_fk_root.fk.set(1)