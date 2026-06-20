import math

from maya import cmds
import cymel.main as cm

import mue_maya_scripts.riggimmicks.control as mue_ctrl
from mue_maya_scripts.utils import rotation


def build(
        target_root,
        ctrl_root,
        ctrl_mid_up,
        ctrl_mid_lw,
        ctrl_end,
        
        seg0_joints,
        seg1_joints,
        seg2_joints,
        
        ctrl_parent,
        
        settings_grp_name):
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
    cmds.addAttr(ctrl_root, longName="rootTwist", attributeType="float", keyable=True)
    cmds.addAttr(ctrl_end, longName="endTwist", attributeType="float", keyable=True)
    root_twist_attr = cm.O(ctrl_root.name() + ".rootTwist")
    end_twist_attr = cm.O(ctrl_end.name() + ".endTwist")

    settings_grp = cm.O(cmds.createNode("transform", name=settings_grp_name))
    cmds.matchTransform(settings_grp, ctrl_parent)


    # root
    spline_node = cm.O(cmds.createNode("wm_catmullRomSplineInterpolation"))
    spline_node.t.set(0)
    point_root = cm.O(cmds.createNode("transform", name=target_root.name() + "_point"))
    cmds.parent(point_root, settings_grp)
    ctrls = (ctrl_root, ctrl_mid_up, ctrl_mid_lw, ctrl_end)
    for j, ctrl in enumerate(ctrls):
        dm = cm.O(cmds.createNode("decomposeMatrix"))
        ctrl.matrixSum.connectTo(dm.inputMatrix)
        dm.outputTranslate.connectTo(spline_node.pTranslate[j])
        

    spline_bend_rot = decompose_spline_rotation_to_bend(spline_node, target_root)    
    spline_node.outputTranslate.connectTo(point_root.t)
    spline_bend_rot.connectTo(point_root.r)

    # seg0 joints


    seg0_points = [cm.O(cmds.createNode("transform", name=joint.name() + "_point")) for joint in seg0_joints]
    cmds.parent(seg0_points, settings_grp)
    connect_controls_to_points(ctrls, seg0_joints, seg0_points, 0)

    # seg1 joints


    seg1_points = [cm.O(cmds.createNode("transform", name=joint.name() + "_point")) for joint in seg1_joints]
    cmds.parent(seg1_points, settings_grp)

    connect_controls_to_points(ctrls, seg1_joints, seg1_points, 1)

    # seg2 joints

    seg2_points = [cm.O(cmds.createNode("transform", name=joint.name() + "_point")) for joint in seg2_joints]
    cmds.parent(seg2_points, settings_grp)
    connect_controls_to_points(ctrls, seg2_joints, seg2_points, 2)

    ############################################
    # connect points to joints
    ############################################
    # quat twist from root and end
    joints = [target_root] + seg0_joints + seg1_joints + seg2_joints
    twist_quat_ls = []
    for root_twist_mult, end_twist_mult in zip(get_twist_multipliers(joints)[0], get_twist_multipliers(joints)[1]):
        twist_quat_from_root = build_twist_quat(root_twist_attr, root_twist_mult)
        twist_quat_from_end = build_twist_quat(end_twist_attr, end_twist_mult)
        twist_quat = cm.O(cmds.createNode("quatProd"))
        twist_quat_from_root.connectTo(twist_quat.input1Quat)
        twist_quat_from_end.connectTo(twist_quat.input2Quat)
        twist_quat_ls.append(twist_quat)

    # constrain rotation
    points = [point_root] + seg0_points + seg1_points + seg2_points

    connect_to_targets(points, joints, twist_quat_ls)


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


def _inv_mat_for_localize(targets):
    result = [targets[:i] for i in range(len(targets) + 1)][:len(targets)]
    inv_mat_ls_localize = []
    for targets_ in result:
        if not targets:
            continue
        inv_mat_ls = []
        for target in targets_:
            inv_mat_ls.append(target.inverseMatrix)
        inv_mat_ls_localize.append(inv_mat_ls)
    return inv_mat_ls_localize


def connect_to_targets(points, targets, twist_quat_ls):
    # ctrl root to target root
    point_root = points[0]
    target_root = targets[0]
    twist_quat_root = twist_quat_ls[0]
    # pos -----------------------------------------------------------
    mm = cm.O(cmds.createNode("multMatrix"))
    offset_mat = get_offset_matrix(point_root, target_root)
    mm.matrixIn[0].set(offset_mat)
    point_root.matrix.connectTo(mm.matrixIn[1])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)

    dm.outputTranslateX.connectTo(target_root.translateX)
    dm.outputTranslateY.connectTo(target_root.translateY)
    dm.outputTranslateZ.connectTo(target_root.translateZ)

    # rot -----------------------------------------------------------
    offset_mat = get_offset_matrix(point_root, target_root)
    mm_rot = cm.O(cmds.createNode("multMatrix"))
    mm_rot.matrixIn[0].set(offset_mat)
    point_root.matrix.connectTo(mm_rot.matrixIn[1])

    mm_jo_inv_mat = cm.O(cmds.createNode("multMatrix"))
    mm_rot.matrixSum.connectTo(mm_jo_inv_mat.matrixIn[0])
    mm_jo_inv_mat.matrixIn[2].set(cm.E(target_root.jointOrient.get()).asM().inverse())
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm_jo_inv_mat.matrixSum.connectTo(dm.inputMatrix)

    result_quat = cm.O(cmds.createNode("quatProd"))
    twist_quat_root.outputQuat.connectTo(result_quat.input1Quat)
    dm.outputQuat.connectTo(result_quat.input2Quat)
    result_euler = cm.O(cmds.createNode("quatToEuler"))
    result_quat.outputQuat.connectTo(result_euler.inputQuat)
    result_euler.outputRotateX.connectTo(target_root.rotateX)
    result_euler.outputRotateY.connectTo(target_root.rotateY)
    result_euler.outputRotateZ.connectTo(target_root.rotateZ)
    # root 以下
    inv_mat_ls_localize = _inv_mat_for_localize(targets)
    for point, target, twist, inv_mat in zip(points[1:], targets[1:], twist_quat_ls[1:], inv_mat_ls_localize[1:]):
        # pos -----------------------------------------------------------
        mm = cm.O(cmds.createNode("multMatrix"))
        offset_mat = get_offset_matrix(point, target)
        mm.matrixIn[0].set(offset_mat)
        point.matrix.connectTo(mm.matrixIn[1])
        for i, inv_mat_ in enumerate(inv_mat):
            inv_mat_.connectTo(mm.matrixIn[i + 2])
        dm = cm.O(cmds.createNode("decomposeMatrix"))
        mm.matrixSum.connectTo(dm.inputMatrix)

        dm.outputTranslateX.connectTo(target.translateX)
        dm.outputTranslateY.connectTo(target.translateY)
        dm.outputTranslateZ.connectTo(target.translateZ)

        # rot -----------------------------------------------------------
        offset_mat = get_offset_matrix(point, target)
        mm_rot = cm.O(cmds.createNode("multMatrix"))
        mm_rot.matrixIn[0].set(offset_mat)
        point.matrix.connectTo(mm_rot.matrixIn[1])
        for i, inv_mat_ in enumerate(inv_mat):
            inv_mat_.connectTo(mm_rot.matrixIn[i + 2])
        mm_jo_inv_mat = cm.O(cmds.createNode("multMatrix"))
        mm_rot.matrixSum.connectTo(mm_jo_inv_mat.matrixIn[0])
        mm_jo_inv_mat.matrixIn[2].set(cm.E(target.jointOrient.get()).asM().inverse())
        dm = cm.O(cmds.createNode("decomposeMatrix"))
        mm_jo_inv_mat.matrixSum.connectTo(dm.inputMatrix)

        result_quat = cm.O(cmds.createNode("quatProd"))
        twist.outputQuat.connectTo(result_quat.input1Quat)
        dm.outputQuat.connectTo(result_quat.input2Quat)
        result_euler = cm.O(cmds.createNode("quatToEuler"))
        result_quat.outputQuat.connectTo(result_euler.inputQuat)
        result_euler.outputRotateX.connectTo(target.rotateX)
        result_euler.outputRotateY.connectTo(target.rotateY)
        result_euler.outputRotateZ.connectTo(target.rotateZ)

def calc_pos_rot(ctrls, t):
    catmull_rom_spline = cm.O(cmds.createNode("wm_catmullRomSplineInterpolation"))
    catmull_rom_spline.t.set(t)
    for i, ctrl in enumerate(ctrls):
        ctrl.translate.connectTo(catmull_rom_spline.pTranslate[i])
    return catmull_rom_spline