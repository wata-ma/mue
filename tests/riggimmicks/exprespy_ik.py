import math
from enum import Enum

import maya.api.OpenMaya as om2


class PrimaryAxis(Enum):
    POSITIVE_X = 0    
    NEGATIVE_X = 1


def get_vec_root_to_eff_for_rotate_plane(primary_axis: PrimaryAxis, root_pos_vec: om2.MVector, eff_pos_vec: om2.MVector):
    if primary_axis == PrimaryAxis.POSITIVE_X:
        return (eff_pos_vec - root_pos_vec).normal()
    elif primary_axis == PrimaryAxis.NEGATIVE_X:
        return -(eff_pos_vec - root_pos_vec).normal()


def get_vec_y(primary_axis: PrimaryAxis, vec_top_to_eff: om2.MVector, vec_top_to_pv: om2.MVector):
    if primary_axis == PrimaryAxis.POSITIVE_X:
        return (vec_top_to_eff ^ vec_top_to_pv).normal()
    elif primary_axis == PrimaryAxis.NEGATIVE_X:
        return (vec_top_to_pv ^ vec_top_to_eff).normal()


class SecondaryAxis(Enum):
    POSITIVE_Y = 0    
    NEGATIVE_Y = 1
    POSITIVE_Z = 2
    NEGATIVE_Z = 3


def get_vec_secondary_axis(secondary_axis: SecondaryAxis):
    if secondary_axis == SecondaryAxis.POSITIVE_Y:
        return om2.MVector(0, 1, 0)
    elif secondary_axis == SecondaryAxis.NEGATIVE_Y:
        return om2.MVector(0, -1, 0)
    elif secondary_axis == SecondaryAxis.POSITIVE_Z:
        return om2.MVector(0, 0, 1)
    elif secondary_axis == SecondaryAxis.NEGATIVE_Z:
        return om2.MVector(0, 0, -1)


def get_matrix_rotate_plane(secondary_axis: SecondaryAxis, vec_top_to_eff: om2.MVector, vec_y: om2.MVector, vec_z: om2.MVector):
    if secondary_axis == SecondaryAxis.POSITIVE_Y:
        return om2.MMatrix(
            [
                vec_top_to_eff.x, vec_top_to_eff.y, vec_top_to_eff.z, 0,
                vec_y.x,          vec_y.y,          vec_y.z,          0,    
                vec_z.x,          vec_z.y,          vec_z.z,          0,
                0,                0,                0,                1
                ])
    elif secondary_axis == SecondaryAxis.NEGATIVE_Y:
        return om2.MMatrix(
            [
                vec_top_to_eff.x, vec_top_to_eff.y, vec_top_to_eff.z, 0,
                -vec_y.x,          -vec_y.y,        -vec_y.z,         0,
                vec_z.x,          vec_z.y,          vec_z.z,          0,
                0,                0,                0,                1
                ])
    elif secondary_axis == SecondaryAxis.POSITIVE_Z:
        return om2.MMatrix(
            [
                vec_top_to_eff.x, vec_top_to_eff.y, vec_top_to_eff.z, 0,
                -vec_z.x,         -vec_z.y,         -vec_z.z,         0,
                vec_y.x,          vec_y.y,          vec_y.z,          0,
                0,                0,                0,                1
                ])
    elif secondary_axis == SecondaryAxis.NEGATIVE_Z:
        return om2.MMatrix(
            [
                vec_top_to_eff.x, vec_top_to_eff.y, vec_top_to_eff.z, 0,
                vec_z.x,          vec_z.y,           vec_z.z,         0,
                vec_y.x,          vec_y.y,          vec_y.z,          0,
                0,                0,                0,                1
                ])


# --------------------------------------------
# Input
# --------------------------------------------
primary_axis = PrimaryAxis.NEGATIVE_X
secondary_axis = SecondaryAxis.NEGATIVE_Z
len_up = 5
len_rw = 5

root_mat = root_ctrl_r.matrix
root_offset_mat = root_ctrl_r_offset.matrix

eff_mat = eff_ctrl_r.matrix
eff_offset_mat = eff_ctrl_r_offset.matrix

pv_mat = pv_ctrl_r.matrix
pv_offset_mat = pv_ctrl_r_offset.matrix

root_joint_orient = joint2_r.jointOrient
mid_joint_orient = joint3_r.jointOrient
# --------------------------------------------
# Compute vectors
# --------------------------------------------
root_matrix_sum = root_mat * root_offset_mat
eff_matrix_sum = eff_mat * eff_offset_mat
pv_matrix_sum = pv_mat * pv_offset_mat

root_pos_vec = om2.MTransformationMatrix(root_matrix_sum).translation(om2.MSpace.kTransform)
eff_pos_vec = om2.MTransformationMatrix(eff_matrix_sum).translation(om2.MSpace.kTransform)
pv_pos_vec = om2.MTransformationMatrix(pv_matrix_sum).translation(om2.MSpace.kTransform)
# --------------------------------------------
# Compute rotate plane
# --------------------------------------------
vec_top_to_eff = get_vec_root_to_eff_for_rotate_plane(primary_axis, root_pos_vec, eff_pos_vec)
vec_top_to_pv = (pv_pos_vec - root_pos_vec).normal()   
### angle
vec_y = get_vec_y(primary_axis, vec_top_to_eff, vec_top_to_pv)
vec_z = (vec_top_to_eff ^ vec_y).normal()

mat_rot_plane = get_matrix_rotate_plane(secondary_axis, vec_top_to_eff, vec_y, vec_z)

### これをcompute ik で計算したquat と合体させる。
quat_rot_plane = om2.MTransformationMatrix(mat_rot_plane).rotation(asQuaternion=True)

# --------------------------------------------
# Compute ik
# --------------------------------------------
vec_top_to_eff = eff_pos_vec - root_pos_vec
len_top_to_eff = vec_top_to_eff.length()
if (len_top_to_eff < len_up + len_rw):
    angle_root = math.acos((len_top_to_eff * len_up/(len_up+len_rw))/ len_up)
    angle_end = math.acos((len_top_to_eff * len_rw/(len_up+len_rw))/ len_rw)
    angle_mid = (angle_root + angle_end) * -1
else:
    angle_root = 0
    angle_mid = 0

quat_ik = om2.MQuaternion(angle_root, vec_y)
# --------------------------------------------
# Rotate plane とik を合体させる。
# --------------------------------------------
jo5 = om2.MEulerRotation(root_joint_orient.x, root_joint_orient.y, root_joint_orient.z).asQuaternion()
jo5_inv = jo5.inverse()
quat_root = quat_rot_plane *  quat_ik * jo5.inverse()
euler_root = quat_root.asEulerRotation()

jo6 = om2.MEulerRotation(mid_joint_orient.x, mid_joint_orient.y, mid_joint_orient.z).asQuaternion()
jo6_inv = jo6.inverse()
quat_mid = om2.MQuaternion(angle_mid, get_vec_secondary_axis(secondary_axis)) * jo6.inverse()
euler_mid = quat_mid.asEulerRotation()
# --------------------------------------------
# Output
# --------------------------------------------
joint2_r.rotate = euler_root
joint3_r.rotate = euler_mid