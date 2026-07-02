from maya import cmds
import maya.api.OpenMaya as om

import cymel.main as cm
import mue_maya_scripts.utils.transform as mue_transform


def duplicate(joint_chain, suffix):
    # duplicateHierarchy
    rig_joint_chain = []
    for hook_joint in joint_chain:
        rig_joint = hook_joint.name() + "_" + suffix

        mue_transform.duplicate_transform(hook_joint, rig_joint)
        rig_joint_chain.append(cm.O(rig_joint))
        
    rig_joint_chain_top = rig_joint_chain[0]
    for i, rig_joint in enumerate(rig_joint_chain[2:]):
        cmds.parent(rig_joint, rig_joint_chain[i + 1])
    cmds.parent(rig_joint_chain[1], rig_joint_chain_top)
    return rig_joint_chain


def get_world_position(node):
    pos = cmds.xform(node, q=True, ws=True, t=True)
    return om.MVector(pos)


def calculate_pole_vector_position(root_jnt, mid_jnt, end_jnt, scale=1.0):
    """
    root-mid-end の3ジョイントから
    Pole Vector の推奨位置を返す

    Returns:
        om.MVector(world space)
    """

    root_pos = get_world_position(root_jnt)
    mid_pos = get_world_position(mid_jnt)
    end_pos = get_world_position(end_jnt)

    # root→end
    root_to_end = end_pos - root_pos

    # root→mid
    root_to_mid = mid_pos - root_pos

    # straight check
    if root_to_end.length() < 0.0001:
        raise RuntimeError("Root and End joints are coincident.")

    root_to_end_normal = root_to_end.normal()

    # root→mid を root→end へ射影
    projected = root_to_end_normal * (root_to_mid * root_to_end_normal)

    # pole direction
    pole_direction = root_to_mid - projected

    # 完全に一直線の場合
    if pole_direction.length() < 0.0001:
        pole_direction = om.MVector(0, 0, 1)

    pole_direction.normalize()

    # チェーン長
    distance = (
        (mid_pos - root_pos).length()
        + (end_pos - mid_pos).length()
    ) * scale

    pv_position = mid_pos + pole_direction * distance

    return pv_position