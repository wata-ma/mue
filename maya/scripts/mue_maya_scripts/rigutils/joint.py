from __future__ import annotations

import maya.cmds as cmds

from ..dependencies import cymel as cm

from . import naming
from ..constants import XYZ


def mirror_primary_axis(
    root,
    primary_axis: XYZ = XYZ.X,
    parent=None
):
    """Primary Axisを維持してJoint階層をミラーする。

    スケールされていない初期姿勢で実行する。
    parent=Noneの場合、ミラー先のRootはWorld直下に作成する。
    """
    from . import transform

    roots = cmds.ls(str(root), long=True, type="joint") or []

    if len(roots) != 1:
        raise ValueError("Select a unique root joint.")

    root = roots[0]
    jobs = []

    def collect(source):
        name = source.rsplit("|", 1)[-1]
        target_name = naming.swap_side(name)

        if target_name == name:
            raise ValueError(f"No side token: {name}")

        if cmds.objExists(target_name):
            raise ValueError(f"Already exists: {target_name}")

        matrix = transform.mirror_matrix(
            cm.O(source).worldMatrix.get(),
            behavior=False,
            primary_axis=primary_axis
        )

        jobs.append((source, target_name, matrix))

        children = cmds.listRelatives(
            source,
            children=True,
            type="joint",
            fullPath=True
        ) or []

        for child in children:
            collect(child)

    collect(root)

    target_names = [name for _, name, _ in jobs]

    if len(set(target_names)) != len(target_names):
        raise ValueError("Duplicate mirrored joint names.")

    mirrored = {}

    cmds.undoInfo(openChunk=True)

    try:
        for source, name, matrix in jobs:
            if source == root:
                target_parent = parent
            else:
                source_parent = source.rsplit("|", 1)[0]
                target_parent = mirrored[source_parent]

            target = cmds.createNode(
                "joint",
                name=name,
                skipSelect=True
            )

            if target_parent is not None:
                target = cmds.parent(
                    target,
                    str(target_parent)
                )[0]

            cmds.setAttr(
                target + ".rotateOrder",
                cmds.getAttr(source + ".rotateOrder")
            )

            cmds.setAttr(
                target + ".segmentScaleCompensate",
                cmds.getAttr(source + ".segmentScaleCompensate")
            )

            target = cm.O(target)

            target.setT(matrix.asT(), ws=True)
            target.setQ(matrix.asQ(), ws=True)

            cmds.makeIdentity(
                target.name(),
                apply=True,
                translate=False,
                rotate=True,
                scale=False
            )

            set_label(target.name())

            mirrored[source] = target

    finally:
        cmds.undoInfo(closeChunk=True)

    return list(mirrored.values())


def mirror_joint(left_jnt_ls: list, negAxis_, search="L_", replace="R_"):
    # 足1，腕2推奨
    cmds.mirrorJoint(left_jnt_ls[0], searchReplace=[search, replace], mirrorYZ=True)
    for left_jnt in left_jnt_ls:
        right_jnt = left_jnt.replace(search, replace)
        if negAxis_ == 2:
            # mirror メソッドに外部から negAxisに渡すと反映されない
            # こんな感じで直接指定しなきゃならん
            mirrored_mat = cm.Matrix(cmds.getAttr(left_jnt + ".worldMatrix")).mirror(negAxis=2)
        if negAxis_ == 1:
            mirrored_mat = cm.Matrix(cmds.getAttr(left_jnt + ".worldMatrix")).mirror(negAxis=1)
        if negAxis_ == 0:
            mirrored_mat = cm.Matrix(cmds.getAttr(left_jnt + ".worldMatrix")).mirror(negAxis=0)
        
        rot = mirrored_mat.asEulerRotation().asDegrees()
        
        try:
            right_children = cmds.listRelatives(right_jnt, children=True)
            for r_c in right_children:
                cmds.parent(r_c, world=True)
        except:
            pass
        #reset_joint_orient(right_jnt)
        cmds.xform(right_jnt, rotation=rot, worldSpace=True)
        
        try:
            for r_c in right_children:
                cmds.parent(r_c, right_jnt)
        except:
            pass
        
        cmds.makeIdentity(right_jnt, apply=True)


def set_label(joint: str):
    # Maya のフルパスが来る可能性に備え、ベース名のみを扱う
    base_name = joint.split("|")[-1]
    side = naming.find_side_token(base_name)
    if side:
        other_type = naming.remove_side_token(base_name)
        cmds.setAttr(joint + ".type", 18)
        cmds.setAttr(joint + ".otherType", other_type, type="string")


def set_label_to_joints(joints: list[str]):
    for joint in joints:
        set_label(joint)


def reset_joint_orient(joint):
    cmds.setAttr(joint + ".jointOrientX", 0)
    cmds.setAttr(joint + ".jointOrientY", 0)
    cmds.setAttr(joint + ".jointOrientZ", 0)
    

def set_joint_orient(node: str, drivenJointOrientList):
    cmds.setAttr(node + ".jointOrientX", drivenJointOrientList[0])
    cmds.setAttr(node + ".jointOrientY", drivenJointOrientList[1])
    cmds.setAttr(node + ".jointOrientZ", drivenJointOrientList[2])