import math

from maya import cmds
import cymel.main as cm

import mue_maya_scripts.riggimmicks.control as mue_ctrl
from mue_maya_scripts.utils import rotation


def build(joints, seg0_jnt_num, seg1_jnt_num, ctrl_parent, settings_grp_name):
    """
    settings_grp はctrl_parent と同じ位置でなければならない。
    
    コントロールの配置:
        
        =========================================

        jnt_num = 4
        seg0_jnt_num = 2
        seg1_jnt_num = 2
        のとき、
                        joint_chain    controls
                            o             *
        seg0_end            o             *
        seg1_end            o             *
        seg2_end            o             *

        =========================================

        jnt_num = 9
        seg0_jnt_num = 3
        seg1_jnt_num = 4
        のとき、
                        joint_chain    controls
                            jnt0           *
                            jnt1
        seg0_end            jnt2           *
                            jnt3
                            jnt4
        seg1_end            jnt5           *
                            jnt6
                            jnt7
        seg2_end            jnt8           *
    
        =========================================
    
    """
    seg0_joints = joints[1:seg0_jnt_num]
    seg1_joints = joints[seg0_jnt_num:seg0_jnt_num + seg1_jnt_num -1]
    seg2_joints = joints[seg0_jnt_num + seg1_jnt_num -1:]

    # TODO:(feat) create controls
    target_seg0_end = seg0_joints[-1]
    target_seg1_end = seg1_joints[-1]
    target_seg2_end = seg2_joints[-1]

    ctrl_root = mue_ctrl.Control.createNode(joints[0].name() + "_ctrl", joints[0], ctrl_parent)
    ctrl_mid_up = mue_ctrl.Control.createNode(target_seg0_end.name() + "_ctrl", target_seg0_end, ctrl_parent)
    ctrl_mid_lw = mue_ctrl.Control.createNode(target_seg1_end.name() + "_ctrl", target_seg1_end, ctrl_parent)
    ctrl_end = mue_ctrl.Control.createNode(target_seg2_end.name() + "_ctrl", target_seg2_end, ctrl_parent)

    cmds.addAttr(ctrl_root, longName="rootTwist", attributeType="float", keyable=True)
    cmds.addAttr(ctrl_end, longName="endTwist", attributeType="float", keyable=True)
    root_twist_attr = cm.O(ctrl_root.name() + ".rootTwist")
    end_twist_attr = cm.O(ctrl_end.name() + ".endTwist")
    points = [cm.O(cmds.createNode("transform", name=joint.name() + "_point")) for joint in joints]

    settings_grp = cm.O(cmds.createNode("transform", name=settings_grp_name))
    cmds.matchTransform(settings_grp, ctrl_parent)
    cmds.parent(points, settings_grp)


    # root
    spline_node = cm.O(cmds.createNode("wm_catmullRomSplineInterpolation"))
    spline_node.t.set(0)
    ctrls = (ctrl_root, ctrl_mid_up, ctrl_mid_lw, ctrl_end)
    for j, ctrl in enumerate(ctrls):
        dm = cm.O(cmds.createNode("decomposeMatrix"))
        ctrl.matrixSum.connectTo(dm.inputMatrix)
        dm.outputTranslate.connectTo(spline_node.pTranslate[j])
        

    spline_bend_rot = decompose_spline_rotation_to_bend(spline_node, joints[0])    
    spline_node.outputTranslate.connectTo(points[0].t)
    spline_bend_rot.connectTo(points[0].r)

    # seg0 joints



    seg0_points = points[1:seg0_jnt_num]
    connect_controls_to_points(ctrls, seg0_joints, seg0_points, 0)

    # seg1 joints


    seg1_points = points[seg0_jnt_num:seg0_jnt_num + seg1_jnt_num -1]

    connect_controls_to_points(ctrls, seg1_joints, seg1_points, 1)

    # seg2 joints

    seg2_points = points[seg0_jnt_num + seg1_jnt_num -1:]
    connect_controls_to_points(ctrls, seg2_joints, seg2_points, 2)

    ############################################
    # connect points to joints
    ############################################
    # quat twist from root and end
    twist_quat_ls = []
    for root_twist_mult, end_twist_mult in zip(get_twist_multipliers(joints)[0], get_twist_multipliers(joints)[1]):
        twist_quat_from_root = build_twist_quat(root_twist_attr, root_twist_mult)
        twist_quat_from_end = build_twist_quat(end_twist_attr, end_twist_mult)
        twist_quat = cm.O(cmds.createNode("quatProd"))
        twist_quat_from_root.connectTo(twist_quat.input1Quat)
        twist_quat_from_end.connectTo(twist_quat.input2Quat)
        twist_quat_ls.append(twist_quat)

    # constrain rotation
    for twist, point, bone in zip(twist_quat_ls, points, joints):
        point_quat_in_bone = localize_quat(point, bone)
        result_quat = cm.O(cmds.createNode("quatProd"))
        twist.outputQuat.connectTo(result_quat.input1Quat)
        point_quat_in_bone.connectTo(result_quat.input2Quat)
        result_euler = cm.O(cmds.createNode("quatToEuler"))
        result_quat.outputQuat.connectTo(result_euler.inputQuat)
        result_euler.outputRotateX.connectTo(bone.rotateX)
        result_euler.outputRotateY.connectTo(bone.rotateY)
        result_euler.outputRotateZ.connectTo(bone.rotateZ)

    # constrain position
    for point, bone in zip(points, joints):
        point_pos_in_bone = localize_pos(point, bone)

        point_pos_in_bone.outputTranslateX.connectTo(bone.translateX)
        point_pos_in_bone.outputTranslateY.connectTo(bone.translateY)
        point_pos_in_bone.outputTranslateZ.connectTo(bone.translateZ)


def connect_controls_to_points(ctrls, seg_joints, seg_points, seg_num = 0):
    tx_ls = []
    for jnt, p in zip(seg_joints, seg_points):
        tx_ls.append(jnt.tx.get())
    seg_len = sum(tx_ls)

    bone_len_accumulation_ls = []
    # TODO bone_len_accumulation_ls = list(itertools.accumulate(tx_ls))
    for i, num in enumerate(tx_ls):
        bone_len_accumulation_ls.append(num + sum(tx_ls[:i]))

    for i, (p, bone_len_accumulation, driven_joint) in enumerate(zip(seg_points, bone_len_accumulation_ls, seg_joints)):
        t = seg_num + (bone_len_accumulation / seg_len)
        if math.isclose(t, 3):
            t = 2.999
        spline_node = cm.O(cmds.createNode("wm_catmullRomSplineInterpolation"))
        #up_vector = get_up_vector((0, 1, 0), driven_joint)
        #spline_node.upVector.set(up_vector)
        for j, ctrl in enumerate(ctrls):
            dm = cm.O(cmds.createNode("decomposeMatrix"))
            ctrl.matrixSum.connectTo(dm.inputMatrix)
            dm.outputTranslate.connectTo(spline_node.pTranslate[j])
        spline_node.t.set(t)
        
        
        spline_node.outputTranslate.connectTo(p.t)
        
        spline_bend_rot = decompose_spline_rotation_to_bend(spline_node, driven_joint)
        spline_bend_rot.connectTo(p.r)
        #spline_node.outputRotate.connectTo(p.r)



# spline のツイスト抜くからup vec 関係ない。抜かなかったら必要
# up vector(0, 1, 0)とかでよくない？ -> だめ <- これどういう意味？
def get_up_vector(up_axis, driven_joint):
    up_vector = cm.O(cmds.createNode("math_RotateVectorByRotation"))
    driven_joint_ = cm.O(driven_joint)
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    dm.inputMatrix.set(driven_joint_.worldMatrix.get())
    up_vector.input1.set(up_axis)
    # degrees で入力したいからcmds を使った
    cmds.setAttr(up_vector + ".input2", *cmds.getAttr(dm.name() + ".outputRotate")[0])
    res =  up_vector.output.get()
    cmds.delete(up_vector)
    cmds.delete(dm)
    return res


def decompose_spline_rotation_to_bend(spline_node, driven_joint):
    current_q = cm.O(cmds.createNode("eulerToQuat"))
    spline_node.outputRotate.connectTo(current_q.inputRotate)
    
    # root spline node.rotate と
    default_q = cm.O(cmds.createNode("eulerToQuat"))
    # default rot は、bone.rotate.worldSpace の値
    driven_joint_ = cm.O(driven_joint)
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    driven_joint_.worldMatrix.connectTo(dm.inputMatrix)
    
    default_q.inputRotate.set(dm.outputRotate.get())
    cmds.delete(dm)
    inv_default_q = cm.O(cmds.createNode("quatInvert"))
    default_q.outputQuat.connectTo(inv_default_q.inputQuat)
    
    q_offset_default = cm.O(cmds.createNode("quatProd"))
    current_q.outputQuat.connectTo(q_offset_default.input1Quat)
    inv_default_q.outputQuat.connectTo(q_offset_default.input2Quat)
    
    e_offset_default = cm.O(cmds.createNode("quatToEuler"))
    q_offset_default.outputQuat.connectTo(e_offset_default.inputQuat)
    e_bend_offset_default = rotation.decompose_rotation_to_bend(e_offset_default.outputRotate)
    q_bend_offset_default = cm.O(cmds.createNode("eulerToQuat"))
    e_bend_offset_default.connectTo(q_bend_offset_default.inputRotate)
    
    q_bend = cm.O(cmds.createNode("quatProd"))
    q_bend_offset_default.outputQuat.connectTo(q_bend.input1Quat)
    default_q.outputQuat.connectTo(q_bend.input2Quat)
    e_bend = cm.O(cmds.createNode("quatToEuler"))
    q_bend.outputQuat.connectTo(e_bend.inputQuat)
    return e_bend.outputRotate


def get_twist_multipliers(joint_chain):
    # joint の長さをtranslateX から取得している
    bone_tx_ls = [bone.tx.get() for bone in joint_chain[1:]]
    root_twist_multiplier_ls = (sum(bone_tx_ls[i:])/sum(bone_tx_ls) for i in range(len(bone_tx_ls) + 1))
    end_twist_multiplier_ls = (1 - i for i in root_twist_multiplier_ls)
    return root_twist_multiplier_ls, end_twist_multiplier_ls


def build_twist_quat(twist_attr, twist_multiplier):
    twist_value = cm.O(cmds.createNode("math_Multiply"))
    twist_attr.connectTo(twist_value.input1)
    twist_value.input2.set(twist_multiplier)
    
    q_twist = cm.O(cmds.createNode("axisAngleToQuat"))
    twist_value.output.connectTo(q_twist.inputAngle)
    q_twist.inputAxisX.set(1)
    return q_twist.outputQuat


# constrain bone
def get_offset_matrix(p, jnt):
    jnt_world_mat = jnt.worldMatrix.get()
    p_world_inv_mat = p.worldInverseMatrix.get()
    return jnt_world_mat * p_world_inv_mat


def localize_quat(point, bone):
    offset_mat = get_offset_matrix(point, bone)
    mm = cm.O(cmds.createNode("multMatrix"))
    mm.matrixIn[0].set(offset_mat)
    point.worldMatrix.connectTo(mm.matrixIn[1])
    bone.parentInverseMatrix.connectTo(mm.matrixIn[2])
    mm.matrixIn[3].set(cm.E(bone.jointOrient.get()).asM().inverse())
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    return dm.outputQuat


def localize_pos(point, bone):
    mm = cm.O(cmds.createNode("multMatrix"))
    offset_mat = get_offset_matrix(point, bone)
    mm.matrixIn[0].set(offset_mat)
    point.worldMatrix.connectTo(mm.matrixIn[1])
    bone.parentInverseMatrix.connectTo(mm.matrixIn[2])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    return dm


def calc_pos_rot(ctrls, t):
    catmull_rom_spline = cm.O(cmds.createNode("wm_catmullRomSplineInterpolation"))
    catmull_rom_spline.t.set(t)
    for i, ctrl in enumerate(ctrls):
        ctrl.translate.connectTo(catmull_rom_spline.pTranslate[i])
    return catmull_rom_spline