from __future__ import annotations
import re

from maya import cmds

from mue_maya_scripts.dependencies import cymel as cm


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


def set_label_to_joints(joints: list, left_suffix="L_", right_suffix="R_"):
    # 正規表現をループ外で組み立ててコンパイルする
    left_esc = re.escape(left_suffix)
    right_esc = re.escape(right_suffix)
    pattern = re.compile(rf"(?:{left_esc}|{right_esc})")

    for joint in joints:
        # Maya のフルパスが来る可能性に備え、ベース名のみを扱う
        base_name = joint.split("|")[-1]

        m = pattern.search(base_name)
        if m:
            start, end = m.span()
            # マッチ部分を取り除いた名前を otherType に使う
            other_type = base_name[:start] + base_name[end:]
            # 必要なら先頭末尾のアンダースコアなどを整形する
            other_type = other_type.strip("_")
    
            # 属性設定（.type を先に 18 にして otherType を設定）
            cmds.setAttr(joint + ".type", 18)
            cmds.setAttr(joint + ".otherType", other_type, type="string")


def reset_joint_orient(joint):
    cmds.setAttr(joint + ".jointOrientX", 0)
    cmds.setAttr(joint + ".jointOrientY", 0)
    cmds.setAttr(joint + ".jointOrientZ", 0)
    

def set_joint_orient(node: str, drivenJointOrientList):
    cmds.setAttr(node + ".jointOrientX", drivenJointOrientList[0])
    cmds.setAttr(node + ".jointOrientY", drivenJointOrientList[1])
    cmds.setAttr(node + ".jointOrientZ", drivenJointOrientList[2])