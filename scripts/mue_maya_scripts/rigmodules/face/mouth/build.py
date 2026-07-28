import re
import math
from maya import cmds

import maya.api.OpenMaya as om

import cymel.main as cm

from mue_maya_scripts import control
from mue_maya_scripts import control_shape

from mue_maya_scripts.rigutils import transform

"""
TODO:(refac) build rig とconstrain srt が別々になっている
             build rig がcontrol のdst に対しての処理
             constrain srt がtargetに対しての処理
"""


def calc_master_ctrl_pos(pos_main_l, pos_main_r):
    mx = (pos_main_l[0] + pos_main_r[0]) * 0.5
    my = (pos_main_l[1] + pos_main_r[1]) * 0.5
    mz = (pos_main_l[2] + pos_main_r[2]) * 0.5
    return cm.Vector(mx, my, mz)


def calc_main_side_ctrl_pos(up, bottom, side = "Left" or "Right"):
    up_pos = cmds.xform(up, q=True, ws=True, t=True)
    bottom_pos = cmds.xform(bottom, q=True, ws=True, t=True)
    vx = bottom_pos[0] - up_pos[0]
    vy = bottom_pos[1] - up_pos[1]
    length = math.sqrt(vx * vx + vy * vy)
    mx = (up_pos[0] + bottom_pos[0]) * 0.5
    my = (up_pos[1] + bottom_pos[1]) * 0.5
    nx = -vy / length
    ny =  vx / length
    h = length * math.sqrt(3) * 0.5
    c1 = (
        mx + nx * h,
        my + ny * h,
        up_pos[2]
    )
    c2 = (
        mx - nx * h,
        my - ny * h,
        up_pos[2]
    )
    if side == "Left":
        return cm.Vector(c1)
    elif side == "Right":
        return cm.Vector(c2)


def main(targets_all, target_jaw, target_jaw_tip, ctrl_parent):
    """
    TODO:(refac) 下の図は環境によって見え方が変わる

                           target_top
                               ↓
    targets_up→             ○○○◎○○○
    ctrl_corner→           □        □
    targets_bottom→         ○○○◎○○○    
                               ↑
                           target_top
    """

    targets_up, targets_bottom = split_list_up_bottom(targets_all)

    target_up_top, targets_up_l, targets_up_r = split_list_top_l_r(targets_up)
    target_bottom_top, targets_bottom_l, targets_bottom_r = split_list_top_l_r(targets_bottom)
    
 
    grp_sdk = cm.O(cmds.createNode("transform", name="mouth_settings_grp"))    
    ############################################################
    ### create controls        
    ############################################################
    #######################
    # master
    #######################

    pos_left = calc_main_side_ctrl_pos(targets_up_l[-1], targets_bottom_l[-1], side="Left")    
    pos_right = calc_main_side_ctrl_pos(targets_up_r[-1], targets_bottom_r[-1], side="Right")
    pos_master = calc_master_ctrl_pos(pos_left, pos_right)

    target_master = cm.O(cmds.createNode("transform"))
    target_master.t.set(pos_master)

    ctrl_mouth_master_name = "mouth_master_ctrl"
    ctrl_master = control.Control.createNode(ctrl_mouth_master_name, target_master, ctrl_parent)
    cmds.delete(target_master)

    yz = (pos_left - pos_right).length() / 2
    ctrl_master_scale = (yz, yz, 1)
    control_shape.apply_to_control(ctrl_master, "octagon_z", scale=ctrl_master_scale, world_axis=True)

    ctrl_master_mat_scale_inv_ = ctrl_master_mat_scale_inv(ctrl_master)
    #######################
    # jaw
    #######################
    ctrl_jaw_name = target_jaw.name() + "_ctrl"
    ctrl_jaw = control.Control.createNode(ctrl_jaw_name, target_jaw, ctrl_master)

    x = transform.get_distance(target_jaw, target_jaw_tip) * 1.5
    yz = (pos_left - pos_right).length() / 3
    ctrl_jaw_scale = (x, yz, yz)
    control_shape.apply_to_control(ctrl_jaw, "cuboid_tall", scale=ctrl_jaw_scale)
    cmds.addAttr(ctrl_jaw, ln="fixLip", at="double", keyable=True)
   
    #######################
    # main corner l, r
    #######################
    # corner はup, low 共通で使うから先に作る


    target_corner_l = cm.O(cmds.createNode("transform"))
    target_corner_l.t.set(pos_left)
    ctrl_main_corner_l_name =  "lip_l_main_ctrl"
    ctrl_main_corner_l = control.Control.createNode(ctrl_main_corner_l_name, target_corner_l, ctrl_master)
    cmds.delete(target_corner_l)
    control_shape.apply_to_control(ctrl_main_corner_l, "arrow_x_neg", world_axis=True)

    
    target_corner_r = cm.O(cmds.createNode("transform"))
    target_corner_r.t.set(pos_right)
    ctrl_main_corner_r_name =  "lip_r_main_ctrl"
    ctrl_main_corner_r = control.Control.createNode(ctrl_main_corner_r_name, target_corner_r, ctrl_master)
    cmds.delete(target_corner_r)
    control_shape.apply_to_control(ctrl_main_corner_r, "arrow_x_pos", world_axis=True, mirror_from_left=False)

    #######################
    # main top up, low
    #######################

    ctrl_main_up_top_name = target_up_top.name() + "_main_ctrl"
    ctrl_main_up_top = control.Control.createNode(ctrl_main_up_top_name, target_up_top, ctrl_master)
    control_shape.apply_to_control(ctrl_main_up_top, "arrow_y_neg", world_axis=True)

    ctrl_main_bottom_top_name = target_bottom_top.name() + "_main_ctrl"
    ctrl_main_bottom_top = control.Control.createNode(ctrl_main_bottom_top_name, target_bottom_top, ctrl_master)
    control_shape.apply_to_control(ctrl_main_bottom_top, "arrow_y_pos", world_axis=True)
    #######################
    # tweak up, low, l, r
    #######################
    ctrl_up_top = create_control_tweak_top(target_up_top, ctrl_master)
    ctrl_bottom_top = create_control_tweak_top(target_bottom_top, ctrl_master)
    ctrls_up_l = create_controls_tweak_side(targets_up_l, ctrl_master)
    ctrls_bottom_l = create_controls_tweak_side(targets_bottom_l, ctrl_master)
    ctrls_up_r = create_controls_tweak_side(targets_up_r, ctrl_master)
    ctrls_bottom_r = create_controls_tweak_side(targets_bottom_r, ctrl_master)

    for ctrl in [ctrl_up_top] + [ctrl_bottom_top] + ctrls_up_l + ctrls_bottom_l + ctrls_up_r + ctrls_bottom_r:
        control_shape.apply_to_control(ctrl, "octagon_z", world_axis=True)

    #######################
    # Set initial weight jaw
    #######################
    ctrl_bottom_top.wtJaw.set(1)
    # (len(targets_up)+2) 端の分の +2
    # range(1, len(ctrls_up_l)+1) 最初が 0 になるから +1
    jaw_weights_up = [i/(len(targets_up)+2) for i in range(1, len(ctrls_up_l)+1)]
    jaw_weights_bottom = [1 - wt for wt in jaw_weights_up]


    for ctrl_l, ctrl_r, wt in zip(ctrls_up_l, ctrls_up_r, jaw_weights_up):
        ctrl_l.wtJaw.set(wt)
        ctrl_r.wtJaw.set(wt)

    for ctrl_l, ctrl_r, wt in zip(ctrls_bottom_l, ctrls_bottom_r, jaw_weights_bottom):
        ctrl_l.wtJaw.set(wt)
        ctrl_r.wtJaw.set(wt)


    #######################
    # Set initial weight jaw
    #######################
    jaw_weights_up = [i/(len(targets_up_l)+1) for i in range(1, len(ctrls_up_l)+1)]
    jaw_weights_bottom = [1 - wt for wt in jaw_weights_up]
    jaw_weights_bottom.reverse()

    for ctrl_l, ctrl_r, wt in zip(ctrls_up_l, ctrls_up_r, jaw_weights_up):
        ctrl_l.wtCorner.set(wt)
        ctrl_r.wtCorner.set(wt)

    for ctrl_l, ctrl_r, wt in zip(ctrls_bottom_l, ctrls_bottom_r, jaw_weights_bottom):
        ctrl_l.wtCorner.set(wt)
        ctrl_r.wtCorner.set(wt)

    #######################
    # sdk        
    #######################
    # まとめて作ってる
    ctrls_sdk = create_controls_sdk(targets_all, grp_sdk)
    for ctrl in ctrls_sdk:
        control_shape.apply_to_control(ctrl, "octagon_z", world_axis=True)
    ctrls_sdk_up, ctrls_sdk_bottom = split_list_up_bottom(ctrls_sdk)
    ctrl_sdk_up_top, ctrls_sdk_up_l, ctrls_sdk_up_r = split_list_top_l_r(ctrls_sdk_up)
    ctrl_sdk_bottom_top, ctrls_sdk_bottom_l, ctrls_sdk_bottom_r = split_list_top_l_r(ctrls_sdk_bottom)


    ############################################################
    ### build rig
    ############################################################
    build_ctrl_tweak_top(ctrl_up_top, ctrl_sdk_up_top, ctrl_jaw, ctrl_main_up_top)
    build_ctrl_tweak_top(ctrl_bottom_top, ctrl_sdk_bottom_top, ctrl_jaw, ctrl_main_bottom_top)
    
    build_ctrls_tweak_side(ctrls_up_l, ctrls_sdk_up_l, ctrl_jaw, ctrl_main_up_top, ctrl_main_corner_l)
    build_ctrls_tweak_side(ctrls_bottom_l, ctrls_sdk_bottom_l, ctrl_jaw, ctrl_main_bottom_top, ctrl_main_corner_l)

    build_ctrls_tweak_side(ctrls_up_r, ctrls_sdk_up_r, ctrl_jaw, ctrl_main_up_top, ctrl_main_corner_r)
    build_ctrls_tweak_side(ctrls_bottom_r, ctrls_sdk_bottom_r, ctrl_jaw, ctrl_main_bottom_top, ctrl_main_corner_r)


    mat_jo_target_jaw = cm.E(target_jaw.jointOrient.get()).asM()
    constrain_target_top_S(ctrl_up_top, ctrl_master, ctrl_main_up_top, ctrl_jaw, target_up_top, mat_jo_target_jaw)
    constrain_target_top_S(ctrl_bottom_top, ctrl_master, ctrl_main_bottom_top, ctrl_jaw, target_bottom_top, mat_jo_target_jaw)

    constrain_target_R(ctrl_up_top, ctrl_master, target_up_top, ctrl_master_mat_scale_inv_)
    constrain_target_R(ctrl_bottom_top, ctrl_master, target_bottom_top, ctrl_master_mat_scale_inv_)

    constrain_target_T(ctrl_up_top, ctrl_master, target_up_top)
    constrain_target_T(ctrl_bottom_top, ctrl_master, target_bottom_top)


    constrain_targets_side_S(ctrls_up_l,
                             ctrl_master,
                             ctrl_main_up_top,
                             ctrl_main_corner_l,
                             ctrl_jaw,
                             targets_up_l,
                             mat_jo_target_jaw)
    constrain_targets_side_S(ctrls_bottom_l,
                             ctrl_master,
                             ctrl_main_bottom_top,
                             ctrl_main_corner_l,
                             ctrl_jaw,
                             targets_bottom_l,
                             mat_jo_target_jaw)
    constrain_targets_side_S(ctrls_up_r,
                             ctrl_master,
                             ctrl_main_up_top,
                             ctrl_main_corner_r,
                             ctrl_jaw,
                             targets_up_r,
                             mat_jo_target_jaw)
    constrain_targets_side_S(ctrls_bottom_r,
                             ctrl_master,
                             ctrl_main_bottom_top,
                             ctrl_main_corner_r,
                             ctrl_jaw,
                             targets_bottom_r,
                             mat_jo_target_jaw)

    constrain_targets_R(ctrls_up_l, ctrl_master, targets_up_l, ctrl_master_mat_scale_inv_)
    constrain_targets_R(ctrls_bottom_l, ctrl_master, targets_bottom_l, ctrl_master_mat_scale_inv_)
    constrain_targets_R(ctrls_up_r, ctrl_master, targets_up_r, ctrl_master_mat_scale_inv_)
    constrain_targets_R(ctrls_bottom_r, ctrl_master, targets_bottom_r, ctrl_master_mat_scale_inv_)

    constrain_targets_T(ctrls_up_l, ctrl_master, targets_up_l)
    constrain_targets_T(ctrls_bottom_l, ctrl_master, targets_bottom_l)
    constrain_targets_T(ctrls_up_r, ctrl_master, targets_up_r)
    constrain_targets_T(ctrls_bottom_r, ctrl_master, targets_bottom_r)




# TODO: editSDK で可視性制御
def visibility_edit_sdk():
    pass


def ctrl_master_mat_scale_inv(ctrl_master):
    compose_scale_mat = cm.O(cmds.createNode("composeMatrix", name=ctrl_master.name() + "_composeScaleMatrix_cm"))
    ctrl_master.scale.connectTo(compose_scale_mat.inputScale)
    inv_scale_mat = cm.O(cmds.createNode("inverseMatrix", name=ctrl_master.name() + "_inverseScaleMatrix_im"))
    compose_scale_mat.outputMatrix.connectTo(inv_scale_mat.inputMatrix)
    return inv_scale_mat


def split_list_up_bottom(targets_all: list):
    """ targets_all 内の全要素を targets_up と targets_bottom に分けて出力する。

    Args:
        targets_all (list): _description_

    Returns:
        (list, list): _description_
    """
    targets_up = []
    targets_bottom = []
    for target in targets_all:
        if "_up" in target.name():
            targets_up.append(target)
            continue
        if "_bottom" in target.name():
            targets_bottom.append(target)
    def sort_key(target):
        name = target.name()

        m = re.search(r"_(\d+)_", name)
        if m:
            return int(m.group(1))
        return 0  # 番号なし(lip_up, lip_bottom)は先頭

    targets_up.sort(key=sort_key)
    targets_bottom.sort(key=sort_key)

    return targets_up, targets_bottom


def exclude_elements(a, b, c):
    """ a から b と c の要素を除外したリストを返す。"""
    b_set = set(b)
    c_set = set(c)
    return [x for x in a if x not in b_set and x not in c_set]


def _split_list_l_r(targets):
    targets_l = []
    targets_r = []
    for target in targets:
        if "_l" in target.name():
            targets_l.append(target)
        if "_r" in target.name():
            targets_r.append(target)

    return targets_l, targets_r


def split_list_top_l_r(targets):
    """
    targets はup or low
    """
    targets_l, targets_r = _split_list_l_r(targets)
    target_top = exclude_elements(targets, targets_l, targets_r)
    return target_top[0], targets_l, targets_r


def create_control_master():
    pass


def create_control_tweak_top(target_top, ctrl_parent):
    ctrl_name = target_top.name() + "_ctrl"
    ctrl = control.Control.createNode(ctrl_name, target_top, ctrl_parent)
    # TODO: default Value, min max value
    cmds.addAttr(ctrl_name, ln="wtJaw", at="double", keyable=True)
    return ctrl

def create_controls_tweak_side(targets_side, ctrl_parent):
    """
    targets_side は_l, _r どちらか。
    TODO: 分かりにくい。どっちも含んでいるかどちらかだけか変数名で判断できない。
    """
    ctrls = []
    for target in targets_side:
        ctrl_name = target.name() + "_ctrl"
        ctrl = control.Control.createNode(ctrl_name, target, ctrl_parent)
        ctrls.append(ctrl)
        # TODO: default Value, min max value
        cmds.addAttr(ctrl_name, ln="wtCorner", at="double", keyable=True)
        cmds.addAttr(ctrl_name, ln="wtJaw", at="double", keyable=True)
    return ctrls


def create_controls_sdk(targets_all, grp_sdk):
    ctrls_sdk_all = []
    for target in targets_all:
        ctrl_name = target.name() + "_sdk_ctrl"
        ctrl = control.Control.createNode(ctrl_name, target, grp_sdk)
        ctrls_sdk_all.append(ctrl)
    return ctrls_sdk_all


def _lerp_matrix_top_and_corner(ctrl_tweak, ctrl_main_top, ctrl_main_corner):
    mm_main_top_name = ctrl_tweak.name() + "_mainTop_mm"
    mm_main_top = _get_matrix(ctrl_tweak, ctrl_main_top, mm_main_top_name)

    mm_main_corner_name = ctrl_tweak.name() + "_mainCorner_mm"
    mm_main_corner = _get_matrix(ctrl_tweak, ctrl_main_corner, mm_main_corner_name)

    lerp_mat_top_corner = cm.O(cmds.createNode("math_LerpMatrix", name=ctrl_tweak.name() + "_lerpMatTopCorner_lm"))
    mm_main_top.matrixSum.connectTo(lerp_mat_top_corner.input1)
    mm_main_corner.matrixSum.connectTo(lerp_mat_top_corner.input2)
    ctrl_tweak.wtCorner.connectTo(lerp_mat_top_corner.alpha)
    return lerp_mat_top_corner


def _lerp_matrix_identity_and_jaw(ctrl_tweak, ctrl_jaw):
    # TODO: fixLip=True 時のjaw_ctrl をスケールした際の挙動
    mm_jaw_name = ctrl_tweak.name() + "_jaw_mm"
    mm_jaw = _get_matrix(ctrl_tweak, ctrl_jaw, mm_jaw_name)
    lerp_mat_jaw = cm.O(cmds.createNode("math_LerpMatrix", name=ctrl_tweak.name() + "_lerpMatJaw_lm"))
    mm_jaw.matrixSum.connectTo(lerp_mat_jaw.input2)

    weight_jaw_fix_lip = cm.O(cmds.createNode("floatCondition"))
    ctrl_jaw.fixLip.connectTo(weight_jaw_fix_lip.condition)
    weight_jaw_fix_lip.floatA.set(0.5)
    ctrl_tweak.wtJaw.connectTo(weight_jaw_fix_lip.floatB)
    weight_jaw_fix_lip.outFloat.connectTo(lerp_mat_jaw.alpha)
    return lerp_mat_jaw


def _lerp_matrix_identity_and_jaw_R(ctrl_tweak, ctrl_jaw):
    mm_jaw_name = ctrl_tweak.name() + "_jaw_R_mm"
    mm_jaw = _get_matrix_R(ctrl_tweak, ctrl_jaw, mm_jaw_name)
    lerp_mat_jaw = cm.O(cmds.createNode("math_LerpMatrix", name=ctrl_tweak.name() + "_lerpMatJaw_R_lm"))
    mm_jaw.matrixSum.connectTo(lerp_mat_jaw.input2)

    weight_jaw_fix_lip = cm.O(cmds.createNode("floatCondition"))
    ctrl_jaw.fixLip.connectTo(weight_jaw_fix_lip.condition)
    weight_jaw_fix_lip.floatA.set(0.5)
    ctrl_tweak.wtJaw.connectTo(weight_jaw_fix_lip.floatB)
    weight_jaw_fix_lip.outFloat.connectTo(lerp_mat_jaw.alpha)
    return lerp_mat_jaw



def build_ctrl_tweak_top(ctrl_tweak_top, ctrl_sdk_top, ctrl_jaw, ctrl_main_top):
    ####################################################################################################
    # T ################################################################################################
    ####################################################################################################
    lerp_mat_jaw = _lerp_matrix_identity_and_jaw(ctrl_tweak_top, ctrl_jaw)
    
    ####################################################################################################
    # mult(sdk, lerp_mat_jaw_T)
    ####################################################################################################
    mm_result = cm.O(cmds.createNode("multMatrix", name=ctrl_tweak_top.name() + "_result_mm"))
    ctrl_sdk_top.matrix.connectTo(mm_result.matrixIn[0])
    lerp_mat_jaw.output.connectTo(mm_result.matrixIn[1])
    ctrl_main_top.matrixSum.connectTo(mm_result.matrixIn[2])
    ctrl_tweak_top.offset.inverseMatrix.connectTo(mm_result.matrixIn[3])
    dm_result = cm.O(cmds.createNode("decomposeMatrix", name=ctrl_tweak_top.name() + "_result_dm"))
    mm_result.matrixSum.connectTo(dm_result.inputMatrix)

    dm_result.otx.connectTo(ctrl_tweak_top.dst.tx)
    dm_result.oty.connectTo(ctrl_tweak_top.dst.ty)
    dm_result.otz.connectTo(ctrl_tweak_top.dst.tz)
    
    ####################################################################################################
    # Rot ##############################################################################################
    ####################################################################################################
    lerp_mat_jaw = _lerp_matrix_identity_and_jaw_R(ctrl_tweak_top, ctrl_jaw)

    ####################################################################################################
    # mult(sdk, lerp_mat_jaw_R, lerp_mat_top_corner)
    ####################################################################################################
    mm_result = cm.O(cmds.createNode("multMatrix", name=ctrl_tweak_top.name() + "_result_R_mm"))
    ctrl_sdk_top.matrix.connectTo(mm_result.matrixIn[0])
    lerp_mat_jaw.output.connectTo(mm_result.matrixIn[1])
    # TODO: そのままつなぐとscale 成分が入っちゃうけどいい？
    ctrl_main_top.matrixSum.connectTo(mm_result.matrixIn[2])
    ctrl_tweak_top.offset.inverseMatrix.connectTo(mm_result.matrixIn[3])
    
    dm_result = cm.O(cmds.createNode("decomposeMatrix", name=ctrl_tweak_top.name() + "_result_R_dm"))
    mm_result.matrixSum.connectTo(dm_result.inputMatrix)

    dm_result.orx.connectTo(ctrl_tweak_top.dst.rx)
    dm_result.ory.connectTo(ctrl_tweak_top.dst.ry)
    dm_result.orz.connectTo(ctrl_tweak_top.dst.rz)


def build_ctrls_tweak_side(ctrls_side, ctrls_sdk_side, ctrl_jaw, ctrl_main_top, ctrl_main_corner):
    """
    ctrls_side は(_up or low) and (_l or _r)\n
    TODO: 分かりにくい。どっちも含んでいるかどちらかだけ含んでいるか変数名で判断できない。
    """
    # TODO: dst へのmat, rot の時scale を抜く(mat lerp top corner)
    # R, T それぞれのlerp mat を作る

    # top, l, r それぞれを処理する。まとめて処理しない。
    # top はcorner いらない、ctrl_l のcorner はctrl_corner_l, ctrl_r のcorner はctrl_corner_r
    # という違いがあるため。
    for ctrl_tweak, ctrl_sdk in zip(ctrls_side, ctrls_sdk_side):
        lerp_mat_top_corner = _lerp_matrix_top_and_corner(ctrl_tweak, ctrl_main_top, ctrl_main_corner)

        ####################################################################################################
        # T ################################################################################################
        ####################################################################################################
        lerp_mat_jaw = _lerp_matrix_identity_and_jaw(ctrl_tweak, ctrl_jaw)
        
        ####################################################################################################
        # mult(sdk, lerp_mat_jaw_T, lerp_mat_top_corner)
        ####################################################################################################
        mm_result = cm.O(cmds.createNode("multMatrix", name=ctrl_tweak.name() + "_result_mm"))
        ctrl_sdk.matrix.connectTo(mm_result.matrixIn[0])
        lerp_mat_jaw.output.connectTo(mm_result.matrixIn[1])
        lerp_mat_top_corner.output.connectTo(mm_result.matrixIn[2])
        
        dm_result = cm.O(cmds.createNode("decomposeMatrix", name=ctrl_tweak.name() + "_result_dm"))
        mm_result.matrixSum.connectTo(dm_result.inputMatrix)
    
        dm_result.otx.connectTo(ctrl_tweak.dst.tx)
        dm_result.oty.connectTo(ctrl_tweak.dst.ty)
        dm_result.otz.connectTo(ctrl_tweak.dst.tz)
        
        ####################################################################################################
        # Rot ##############################################################################################
        ####################################################################################################
        lerp_mat_jaw = _lerp_matrix_identity_and_jaw_R(ctrl_tweak, ctrl_jaw)

        ####################################################################################################
        # mult(sdk, lerp_mat_jaw_R, lerp_mat_top_corner)
        ####################################################################################################
        mm_result = cm.O(cmds.createNode("multMatrix", name=ctrl_tweak.name() + "_result_R_mm"))
        ctrl_sdk.matrix.connectTo(mm_result.matrixIn[0])
        lerp_mat_jaw.output.connectTo(mm_result.matrixIn[1])
        lerp_mat_top_corner.output.connectTo(mm_result.matrixIn[2])
        
        dm_result = cm.O(cmds.createNode("decomposeMatrix", name=ctrl_tweak.name() + "_result_R_dm"))
        mm_result.matrixSum.connectTo(dm_result.inputMatrix)

        dm_result.orx.connectTo(ctrl_tweak.dst.rx)
        dm_result.ory.connectTo(ctrl_tweak.dst.ry)
        dm_result.orz.connectTo(ctrl_tweak.dst.rz)


def _get_relative_matrix(child, parent):
    return om.MMatrix(child.worldMatrix.get()) * om.MMatrix(parent.worldInverseMatrix.get())


def _get_matrix(tweak_ctrl, main_ctrl, mm_name):
    # tweak and top
    offset_mat = _get_relative_matrix(tweak_ctrl.dst, main_ctrl)
    mm_main = cm.O(cmds.createNode("multMatrix", name=mm_name))
    mm_main.matrixIn[0].set(offset_mat)
    main_ctrl.matrixSum.connectTo(mm_main.matrixIn[1])
    tweak_ctrl.offset.inverseMatrix.connectTo(mm_main.matrixIn[2])
    return mm_main


def _get_matrix_R(tweak_ctrl, main_ctrl, mm_name):
    # tweak and top
    offset_mat = _get_relative_matrix(tweak_ctrl.dst, main_ctrl)
    mm_main = cm.O(cmds.createNode("multMatrix", name=mm_name))
    mm_main.matrixIn[0].set(offset_mat)

    # TODO: 何回も同じpickMatrix を作っている
    pm = cm.O(cmds.createNode("pickMatrix", name=mm_name))
    main_ctrl.matrixSum.connectTo(pm.inputMatrix)
    pm.useScale.set(0)

    pm.outputMatrix.connectTo(mm_main.matrixIn[1])
    tweak_ctrl.offset.inverseMatrix.connectTo(mm_main.matrixIn[2])
    return mm_main


def constrain_target_top_S(ctrl, ctrl_master, ctrl_main_top, jaw_ctrl, target, mat_joint_orient_jaw):
    mm = cm.O(cmds.createNode("multMatrix", name=ctrl.name() + "_constrainS_mm"))
    # TODO: jaw_ctrl.scale がウェイト関係なく掛けられている
    mm.matrixIn[0].set(mat_joint_orient_jaw)
    jaw_ctrl.matrixSum.connectTo(mm.matrixIn[1])
    dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainS_dm"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    
    md = cm.O(cmds.createNode("multiplyDivide", name=ctrl.name() + "_multiplyScaleJawTweak_md"))
    dm.outputScale.connectTo(md.input1)
    ctrl.scale.connectTo(md.input2)

    md1 = cm.O(cmds.createNode("multiplyDivide", name=ctrl.name() + "_multiplyScaleJawTweakMain_md"))
    md.output.connectTo(md1.input1)
    ctrl_main_top.scale.connectTo(md1.input2)
    
    cons_scale = cm.O(cmds.createNode("multiplyDivide", name=ctrl.name() + "_constrainS_md"))
    md1.output.connectTo(cons_scale.input1)
    ctrl_master.scale.connectTo(cons_scale.input2)

    cons_scale.ox.connectTo(target.sx)
    cons_scale.oy.connectTo(target.sy)
    cons_scale.oz.connectTo(target.sz)
    cmds.addAttr(cons_scale, ln='MUE_Module_Mouth', at='message', hidden=True)


def constrain_target_side_S(ctrl, ctrl_master, ctrl_main_top, ctrl_main_corner, jaw_ctrl, target, mat_joint_orient_jaw):
    mm = cm.O(cmds.createNode("multMatrix", name=ctrl.name() + "_constrainS_mm"))
    # TODO: jaw_ctrl.scale がウェイト関係なく掛けられている
    #       jaw_ctrl.scale がかかるtargets はbottom のみでいいのでは？
    mm.matrixIn[0].set(mat_joint_orient_jaw)
    jaw_ctrl.matrixSum.connectTo(mm.matrixIn[1])
    ctrl_master.matrixSum.connectTo(mm.matrixIn[2])
    dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainS_dm"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    
    md = cm.O(cmds.createNode("multiplyDivide", name=ctrl.name() + "_multiplyScaleJawTweak_md"))
    dm.outputScale.connectTo(md.input1)
    ctrl.scale.connectTo(md.input2)
    
    lerp_scale_top_and_corner = cm.O(cmds.createNode("math_LerpVector", name=ctrl.name() + "_lerpScaleTopCorner_lv"))
    ctrl.wtCorner.connectTo(lerp_scale_top_and_corner.alpha)
    ctrl_main_top.scale.connectTo(lerp_scale_top_and_corner.input1)
    ctrl_main_corner.scale.connectTo(lerp_scale_top_and_corner.input2)

    md1 = cm.O(cmds.createNode("multiplyDivide", name=ctrl.name() + "_constrainS_md"))
    md.output.connectTo(md1.input1)
    lerp_scale_top_and_corner.output.connectTo(md1.input2)

    # TODO: cons_scale の名前
    cons_scale = cm.O(cmds.createNode("multiplyDivide", name=ctrl.name() + "_constrainS_md"))
    md1.output.connectTo(cons_scale.input1)
    ctrl_master.scale.connectTo(cons_scale.input2)

    cons_scale.ox.connectTo(target.sx)
    cons_scale.oy.connectTo(target.sy)
    cons_scale.oz.connectTo(target.sz)
    cmds.addAttr(cons_scale, ln='MUE_Module_Mouth', at='message', hidden=True)


def constrain_targets_side_S(controls, ctrl_master, ctrl_main_top, ctrl_main_corner, jaw_ctrl, targets, mat_joint_orient_jaw):
    for ctrl, target in zip(controls, targets):
        constrain_target_side_S(ctrl, ctrl_master, ctrl_main_top, ctrl_main_corner, jaw_ctrl, target, mat_joint_orient_jaw)


def constrain_target_R(ctrl, ctrl_master, target, parent_scale_mat_inv):
    mm = cm.O(cmds.createNode("multMatrix", name=ctrl.name() + "_constrainR_mm"))
    ctrl.matrixSum.connectTo(mm.matrixIn[0])
    ctrl_master.matrixSum.connectTo(mm.matrixIn[1])
    
    parent_scale_mat_inv.outputMatrix.connectTo(mm.matrixIn[2])
    target_jo_inv = cm.E(target.jointOrient.get()).asM().inverse()
    mm.matrixIn[3].set(target_jo_inv)
    dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainR_dm"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target.rx)
    dm.ory.connectTo(target.ry)
    dm.orz.connectTo(target.rz)
    cmds.addAttr(dm, ln='MUE_Module_Mouth', at='message', hidden=True)




def constrain_targets_R(controls, ctrl_master, targets, parent_scale_mat_inv):
    for ctrl, target in zip(controls, targets):
        constrain_target_R(ctrl, ctrl_master, target, parent_scale_mat_inv)


def constrain_target_T(ctrl, ctrl_master, target):
    mm_t = cm.O(cmds.createNode("multMatrix", name=ctrl.name() + "_constrainT_mm"))
    ctrl.matrixSum.connectTo(mm_t.matrixIn[0])
    ctrl_master.matrixSum.connectTo(mm_t.matrixIn[1])
    dm_t = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainT_dm"))
    mm_t.matrixSum.connectTo(dm_t.inputMatrix)
    dm_t.otx.connectTo(target.tx)
    dm_t.oty.connectTo(target.ty)
    dm_t.otz.connectTo(target.tz)
    cmds.addAttr(dm_t, ln='MUE_Module_Mouth', at='message', hidden=True)


def constrain_targets_T(controls, ctrl_master, targets):
    for ctrl, target in zip(controls, targets):
        constrain_target_T(ctrl, ctrl_master, target)


def copy_weight_values_from_l_to_r(ctrls_tweak_l):
    for ctrl_l in ctrls_tweak_l:
        ctrl_r = cm.O(ctrl_l.name().replace("_l_ctrl", "_r_ctrl"))
        ctrl_r.wtJaw.set(ctrl_l.wtJaw.get())
        ctrl_r.wtCorner.set(ctrl_l.wtCorner.get())

def set_weight_jaw_complement_value_to_bottom(ctrls_tweak_up):
    for ctrl_up in ctrls_tweak_up:
        ctrl_bottom = cm.O(ctrl_up.name().replace("_up", "_bottom"))
        ctrl_bottom.wtJaw.set(1 - ctrl_up.wtJaw.get())
        
def export_attr_weight_values():
    # delete_rig 時に保存したい
    pass


def import_attr_weight_values():
    pass


def delete_rig(ctrl_master, ctrls_sdk_all):
    for dm in cmds.ls(type=("decomposeMatrix", "multiplyDivide")):
        try:
            cmds.addAttr(dm + ".MUE_Module_Mouth", query=True)
            cm.O(dm).delete()
        except:
            pass
    for ctrl_sdk in ctrls_sdk_all:
        ctrl_sdk.offset.delete()

    ctrl_master.offset.delete()
