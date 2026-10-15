from maya import cmds

from mue_maya_scripts.dependencies import cymel as cm
import mue_maya_scripts.rigutils.transform as mue_transform
from ..constants import XYZ, PrimaryAxis, SecondaryAxis, Tolerance

def duplicate(joint_chain, suffix):
    # duplicateHierarchy
    rig_joint_chain = []
    for hook_joint in joint_chain:
        rig_joint = hook_joint.name() + suffix

        mue_transform.duplicate(hook_joint, rig_joint)
        rig_joint_chain.append(cm.O(rig_joint))
        
    rig_joint_chain_top = rig_joint_chain[0]
    for i, rig_joint in enumerate(rig_joint_chain[2:]):
        cmds.parent(rig_joint, rig_joint_chain[i + 1])
    cmds.parent(rig_joint_chain[1], rig_joint_chain_top)
    return rig_joint_chain


def get_world_position(node):
    pos = cmds.xform(node, q=True, ws=True, t=True)
    return cm.Vector(pos)


def calculate_pole_vector_position(
    root,
    mid,
    end,
    primary_axis: PrimaryAxis,
    secondary_axis: SecondaryAxis,
    scale=1.0
):
    """
    root-mid-end の3ジョイントから
    Pole Vector の推奨位置を返す

    Returns:
        om.MVector(world space)
    """

    root_pos = get_world_position(root)
    mid_pos = get_world_position(mid)
    end_pos = get_world_position(end)

    # root→end
    root_to_end = end_pos - root_pos

    # root→mid
    root_to_mid = mid_pos - root_pos

    if root_to_end.length() < Tolerance.POSITION:
        raise RuntimeError("Root and End joints are coincident.")

    root_to_end_normal = root_to_end.normal()

    # root→mid を root→end へ射影
    projected = root_to_end_normal * (root_to_mid * root_to_end_normal)

    # pole direction
    pole_direction = root_to_mid - projected

    # チェーン長
    distance = (
        (mid_pos - root_pos).length()
        + (end_pos - mid_pos).length()
    ) * scale

    # 完全に一直線の場合    
    if pole_direction.length() < Tolerance.POSITION:
        primary = mue_transform.get_world_axis(mid, XYZ.X)

        if primary_axis == PrimaryAxis.NEGATIVE_X:
            primary *= -1.0

        if secondary_axis in (
            SecondaryAxis.POSITIVE_Y,
            SecondaryAxis.NEGATIVE_Y,
        ):
            secondary = mue_transform.get_world_axis(mid, XYZ.Y)
        else:
            secondary = mue_transform.get_world_axis(mid, XYZ.Z)

        if secondary_axis in (
            SecondaryAxis.NEGATIVE_Y,
            SecondaryAxis.NEGATIVE_Z,
        ):
            secondary *= -1.0

        pole_direction = secondary ^ primary
        pole_direction.normalize()

        return mid_pos + pole_direction * distance
        

    pole_direction.normalize()

    pv_position = mid_pos + pole_direction * distance

    return pv_position

def visualize_pole_vector(
    root_jnt,
    mid_jnt,
    pv_ctrl):
    line = cmds.curve(d=1, p=((0, 0, 0), (1, 0, 0)), k=(0,1))
    line_shape = cm.O(cmds.listRelatives(line, children=True, shapes=True)[0])
    line_shape_tip = cm.O(line_shape.name() + f".controlPoints[{1}]")

    cmds.parent(line_shape, pv_ctrl, shape=True, relative=True)
    cmds.delete(line)
    cmds.setAttr(line_shape + ".template", 1)
    cm_ = cm.O(cmds.createNode("composeMatrix"))
    mm = cm.O(cmds.createNode("multMatrix"))
    dm = cm.O(cmds.createNode("decomposeMatrix"))

    mid_jnt.translate.connectTo(cm_.inputTranslate)
    cm_.outputMatrix.connectTo(mm.matrixIn[0])
    root_jnt.matrix.connectTo(mm.matrixIn[1])
    pv_ctrl.offset.inverseMatrix.connectTo(mm.matrixIn[2])
    pv_ctrl.dst.inverseMatrix.connectTo(mm.matrixIn[3])
    pv_ctrl.inverseMatrix.connectTo(mm.matrixIn[4])
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.outputTranslateX.connectTo(line_shape_tip.xValue)
    dm.outputTranslateY.connectTo(line_shape_tip.yValue)
    dm.outputTranslateZ.connectTo(line_shape_tip.zValue)