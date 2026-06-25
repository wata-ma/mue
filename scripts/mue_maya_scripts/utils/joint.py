from __future__ import annotations
import re

import cymel.main as cm

from maya import cmds
from typing import List, Union
from utilities import elements
import node
import dagNode
import transform
import shape
import attribute
import translation
import matrix
import wmBifrost
import controller
import rotation

def swap_rotate_and_jointOrient(joint):
    r = cmds.getAttr(joint + ".rotate")[0]
    jo = cmds.getAttr(joint + ".jointOrient")[0]

    cmds.setAttr(joint + ".rotate", *jo)
    cmds.setAttr(joint + ".jointOrient", *r)


def duplicate_joint_chain(joint_chain, replaceChar, toChar):
    # duplicateHierarchy
    rig_joint_chain = []
    for hook_joint in joint_chain:
        rig_joint = hook_joint.name().replace(replaceChar, toChar)

        transform.duplicate_transform(hook_joint, rig_joint)
        rig_joint_chain.append(cm.O(rig_joint))
        
    rig_joint_chain_top = rig_joint_chain[0]
    for i, rig_joint in enumerate(rig_joint_chain[2:]):
        cmds.parent(rig_joint, rig_joint_chain[i + 1])
    cmds.parent(rig_joint_chain[1], rig_joint_chain_top)
    return rig_joint_chain

def parent_joint_scale_child_joints(s: str, d: str):
    # driven_joint_multiply_child_constraint_scale_value
    """s, d はコントローラのドリブンジョイント
    s.scale * d_constraint.scale = d.scale
    space node がいくつでも、ローカルの値を参照しているので
    結果は変わらない
    Args:
        s (str): nodeType=joint
            d の親
        d (str): nodeType=joint
            s の子
            TODO 子は複数の場合もある
    """
    
    name = "SCALE_CHILD_JOINTS_" + d
    cmds.createNode("multiplyDivide", name=name)

    connected_x_attr = cmds.listConnections(d + ".scaleX", destination=True, exactType=True, plugs=True)[0]
    connected_y_attr = cmds.listConnections(d + ".scaleY", destination=True, exactType=True, plugs=True)[0]
    connected_z_attr = cmds.listConnections(d + ".scaleZ", destination=True, exactType=True, plugs=True)[0]
    cmds.disconnectAttr(connected_x_attr, d + ".scaleX")
    cmds.disconnectAttr(connected_y_attr, d + ".scaleY")
    cmds.disconnectAttr(connected_z_attr, d + ".scaleZ")
    attribute.connect_attr_xyz(name + ".output", d + ".scale")
    cmds.connectAttr(connected_x_attr.replace("X", ""), name + ".input2")
    cmds.connectAttr(s + ".scale", name + ".input1")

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

def get_joint_orient(joint) -> tuple:
    return cmds.getAttr(joint + ".jointOrient")[0]


def reset_joint_orient(joint):
    cmds.setAttr(joint + ".jointOrientX", 0)
    cmds.setAttr(joint + ".jointOrientY", 0)
    cmds.setAttr(joint + ".jointOrientZ", 0)
    

def set_joint_orient(node, drivenJointOrientList):
    cmds.setAttr(node + ".jointOrientX", drivenJointOrientList[0])
    cmds.setAttr(node + ".jointOrientY", drivenJointOrientList[1])
    cmds.setAttr(node + ".jointOrientZ", drivenJointOrientList[2])


def apply_ik_handle_to_limb_ik_joint_chain(
    upperIkJoint: str,
    endIkJoint: str,
    ikHandleName: str,
    ikEffectorName: str,
    parent: str = None
    ):
    ik_handle_list = cmds.ikHandle(name=ikHandleName,
                                 startJoint=upperIkJoint,
                                 endEffector=endIkJoint,
                                 solver="ikRPsolver",
                                 sticky="sticky")
    ik_effector  = ik_handle_list[1]
    cmds.rename(ik_effector, ikEffectorName)
    cmds.setAttr(ikHandleName + ".visibility", 0)
    if parent == None:
        return        
    cmds.parent(ikHandleName, parent)
    cmds.makeIdentity(ikHandleName)



def constrain_limb_ik_joint_chain(
    limb_ik_ctrls,
    pole_vector_ctrl,
    limb_ik_joints,
    ik_handle,
    constrain_pole_vector_name,
    ik_up_joint_parent
    ):

    _constrainLimbIkUpJoint(limb_ik_ctrls[0], limb_ik_joints[0], ik_up_joint_parent)
    _constrainLimbIkLowJoint(limb_ik_ctrls[1], limb_ik_joints[0], limb_ik_joints[1])
    _constrainLimbEndJoint(limb_ik_ctrls[2], limb_ik_joints[2], limb_ik_joints[1])
    cmds.poleVectorConstraint(pole_vector_ctrl, ik_handle, name=constrain_pole_vector_name)


def _constrainLimbIkUpJoint(ik_up_ctrl, ik_up_joint, ik_up_joint_parent):
    wmBifrost.constrainJoint(ik_up_ctrl,
                             ik_up_joint,
                             ik_up_joint_parent,
                             fromTranslateWorldMatrix=True,
                             rotate=False,
                             scale=False)
    cmds.connectAttr(ik_up_ctrl + ".scaleY", ik_up_joint + ".scaleY")
    cmds.connectAttr(ik_up_ctrl + ".scaleZ", ik_up_joint + ".scaleZ")
    cmds.connectAttr(ik_up_joint + ".scaleX", ik_up_ctrl + ".scaleX")
    attribute.connect_attr_xyz(ik_up_joint + ".rotate", ik_up_ctrl + ".rotate")
    

def _constrainLimbIkLowJoint(ik_low_ctrl, ik_up_joint, ik_low_joint):
    md = "outputScale_" + ik_low_joint
    cmds.createNode("multiplyDivide", name = md)
    cmds.setAttr(md + ".input1X", 1)
    cmds.connectAttr(ik_up_joint + ".sy", md + ".input1.input1Y")
    cmds.connectAttr(ik_up_joint + ".sz", md + ".input1.input1Z")
    cmds.connectAttr(ik_low_ctrl + ".sy", md + ".input2.input2Y")
    cmds.connectAttr(ik_low_ctrl + ".sz", md + ".input2.input2Z")
    cmds.connectAttr(md + ".outputY", ik_low_joint + ".scaleY")
    cmds.connectAttr(md + ".outputZ", ik_low_joint + ".scaleZ")
    cmds.connectAttr(ik_low_joint + ".rotateY", ik_low_ctrl + ".rotateY")

def _constrainLimbEndJoint(ik_end_ctrl, ik_end_joint, ik_low_joint):
    wmBifrost.constrainJoint(ik_end_ctrl, ik_end_joint, ik_low_joint, fromTranslateWorldMatrix=False, translate=False)


import maya.api.OpenMaya as om




def outputPositionsOnNurbsCurve(jointChain, nurbsCurve):
    """
    Args:
        jointChain (list): 最上位のジョイント以外のtranslateY, Zがすべて0
        nurbsCurve (str): shape

    Returns:
        list: [pointOnCurve.position,...]
    """


    translateXSets = []
    for i, joint in enumerate(jointChain, start=1):
        txList = []
        for joint in jointChain[:i]:
            if joint == jointChain[0]:
                txList.append(0)
            else:
                txList.append(cmds.getAttr(joint + ".translateX"))
        translateXSets.append(txList)

    pointOnCurveList = []
    # ジョイントの数だけ作成
    for i, joint in enumerate(jointChain, start=1):
        outputPositionOnCurve = "output_" + joint + "_positionOnCurve"
        node.create("pointOnCurveInfo", outputPositionOnCurve)
        cmds.connectAttr(nurbsCurve + ".local", outputPositionOnCurve + ".inputCurve")
        pointOnCurveList.append(outputPositionOnCurve)
    for txSet, pointOnCurve in zip(translateXSets, pointOnCurveList):
        if txSet == translateXSets[-1]:
            # nurbsCurveのcurve.maxとtranslateXSets[-1]がぴったりだとうまく出力されない
            cmds.setAttr(pointOnCurve + ".parameter", sum(txSet) - 1e-5)
        else:    
            cmds.setAttr(pointOnCurve + ".parameter", sum(txSet))

    return [pointOnCurve + ".position" for pointOnCurve in pointOnCurveList]

import importlib
from maya import cmds
import controller
import translation
from WMRig.rigGimmick import constrain
from WMRig.OBU_rigUtil import OBU_controller
from WMRig.rigGimmick.ik.splineIk import splineIk
from WMRig import naming_conventions
importlib.reload(OBU_controller)
importlib.reload(controller)
importlib.reload(naming_conventions)


# SDK
"""
sdk_name_ls = [jnt.replace("_rig", "_sdk") for jnt in jnt_ls]
sdk_parent = "L_hand_setup_grp"
OBU_controller.build_controller_chain(sdk_name_ls, jnt_ls, sdk_parent)
for i, (ctrl, jnt) in enumerate(zip(sdk_name_ls, jnt_ls)):
    constrain.constrain_T(ctrl, jnt)
    if i == 0:
        driven_parent=None
    else:
        driven_parent=jnt_ls[i - 1]
    constrain.constrain_SR(ctrl, jnt, driven_parent)

"""
def apply_stretchy_spline_ik(joint_chain,
                             root_ctrl,
                             end_ctrl,
                             setup_grp: str,
                             root_curve_inf_name,
                             end_curve_inf_name):
    root_joint = joint_chain[0]
    end_joint = joint_chain[-1]
    
    
    curve_name = root_joint.name().replace("_ik", "_ikCurve")
    ik_handle_name = root_joint.name().replace("_ik", "_ikHandle")
    effector_name = root_joint.name().replace("_ik", "_ikEffector")
    skin_cluster_name = root_joint.name().replace("_ik", "_skinCluster")
 
    create_curve(curve_name, joint_chain)
    apply_spline_ik(curve_name, root_joint, end_joint, ik_handle_name, effector_name)
    create_curve_influences(root_joint, end_joint, root_curve_inf_name, end_curve_inf_name)
    constrain_influences(root_ctrl, end_ctrl, root_curve_inf_name, end_curve_inf_name)
    bind_curve(curve_name, root_curve_inf_name, end_curve_inf_name, skin_cluster_name)
    #prevent_curve_from_double_transform(curve_name)
    setup_twist(ik_handle_name, end_ctrl)
    curve_shape = cmds.listRelatives(curve_name, shapes=True, children=True)[0]
    stretch_joint_chain(curve_shape, joint_chain)
    
    cmds.parent([curve_name, ik_handle_name, root_curve_inf_name + "_space", end_curve_inf_name + "_space"], setup_grp)


def create_curve(curve_name, joint_chain, parent=None):
    pts = []
    for j in joint_chain:
        t = cmds.xform(j, q=True, ws=True, t=True)
        pts.append((t[0], t[1], t[2]))
    nPts = len(pts)
    target_degree = 3
    degree = min(target_degree, max(1, nPts - 1))
    cmds.curve(ep=pts, d=degree, name=curve_name)
    if parent:
        cmds.parent(curve_name, parent)

def apply_spline_ik(
    curve,
    root_ik_joint,
    end_ik_joint,
    ik_handle_name,
    effector_name,
    parent=None):
    ik_handle_ls = cmds.ikHandle(
        solver="ikSplineSolver",
        startJoint=root_ik_joint,
        endEffector=end_ik_joint,
        createCurve=False,
        simplifyCurve=False,
        rootOnCurve=False,
        parentCurve=False,
        curve=curve,
        name=ik_handle_name)
    cmds.rename(ik_handle_ls[1], effector_name)
    if parent:
        cmds.parent(ik_handle_name, parent)



def create_curve_influences(root_joint, end_joint, root_curve_inf_name, end_curve_inf_name, parent=None):
    # create inf
    cmds.createNode("joint", name=root_curve_inf_name)
    transform.matchTo(root_joint, root_curve_inf_name)
    if parent:
        cmds.parent(root_curve_inf_name, parent)
    transform.apply_space_node(root_curve_inf_name, "joint", root_curve_inf_name + "_space")
    cmds.createNode("joint", name=end_curve_inf_name)
    transform.matchTo(end_joint, end_curve_inf_name)
    if parent:
        cmds.parent(end_curve_inf_name, parent)
    transform.apply_space_node(end_curve_inf_name, "joint", end_curve_inf_name + "_space")
   
def constrain_influences(root_ctrl, end_ctrl, root_curve_inf, end_curve_inf):
    attribute.connect_attr_xyz(root_ctrl + ".rotate", root_curve_inf + ".rotate")
    attribute.connect_attr_xyz(root_ctrl + ".translate", root_curve_inf + ".translate")
    attribute.connect_attr_xyz(end_ctrl + ".rotate", end_curve_inf + ".rotate")
    attribute.connect_attr_xyz(end_ctrl + ".translate", end_curve_inf + ".translate")

def bind_curve(curve, root_inf, end_inf, skin_cluster_name):
    root_offset = root_inf + "_space"
    end_offset = end_inf + "_space" 
    skin_cluster = skin_cluster_name
    cmds.skinCluster([root_inf, end_inf], curve, name=skin_cluster, toSelectedBones=True)
    
    cvs = cmds.ls(curve + ".cv[*]", fl=True)
    
    def smooth_curve_skin_weights(cvs, skin_cluster, root_curve_inf, end_curve_inf):
        count = len(cvs)
        for i, cv in enumerate(cvs):
            wA = 1.0 - float(i)/(count-1)
            wB = float(i)/(count-1)
            cmds.skinPercent(skin_cluster, cv, transformValue=[(root_curve_inf, wA), (end_curve_inf, wB)])
    smooth_curve_skin_weights(cvs, skin_cluster_name, root_inf, end_inf)    
    
    cmds.disconnectAttr(root_inf + ".worldMatrix", skin_cluster + ".matrix[0]")
    cmds.disconnectAttr(end_inf + ".worldMatrix", skin_cluster + ".matrix[1]")

    mm_root = cmds.createNode("multMatrix")
    cmds.connectAttr(root_inf + ".matrix", mm_root + ".matrixIn[0]")
    cmds.connectAttr(root_offset + ".matrix", mm_root + ".matrixIn[1]")
    cmds.connectAttr(curve + ".inverseMatrix", mm_root + ".matrixIn[2]")
    cmds.connectAttr(mm_root + ".matrixSum", skin_cluster + ".matrix[0]")

    mm_end = cmds.createNode("multMatrix")
    cmds.connectAttr(end_inf + ".matrix", mm_end + ".matrixIn[0]")
    cmds.connectAttr(end_offset + ".matrix", mm_end + ".matrixIn[1]")
    cmds.connectAttr(curve + ".inverseMatrix", mm_end + ".matrixIn[2]")
    cmds.connectAttr(mm_end + ".matrixSum", skin_cluster + ".matrix[1]")

def smoothstep(x):
    return x * x * (3 - 2 * x)

def smooth_curve_skin_weights_3inf_smooth(
        cvs, skin_cluster, root_inf, mid_inf, end_inf):

    positions = []
    for cv in cvs:
        pos = cmds.pointPosition(cv, world=True)
        positions.append(om.MVector(pos))

    distances = [0.0]
    total_length = 0.0

    for i in range(1, len(positions)):
        d = (positions[i] - positions[i-1]).length()
        total_length += d
        distances.append(total_length)

    for i, cv in enumerate(cvs):

        t = distances[i] / total_length if total_length > 0 else 0.0

        if t <= 0.5:
            u = t / 0.5
            u = smoothstep(u)  # ←ここが違う
            w_root = 1.0 - u
            w_mid = u
            w_end = 0.0

        else:
            u = (t - 0.5) / 0.5
            u = smoothstep(u)  # ←ここが違う
            w_root = 0.0
            w_mid = 1.0 - u
            w_end = u

        cmds.skinPercent(
            skin_cluster,
            cv,
            transformValue=[
                (root_inf, w_root),
                (mid_inf, w_mid),
                (end_inf, w_end)
            ]
        )

def setup_twist(ik_handle, end_ctrl):
    # twist settings
    cmds.setAttr(ik_handle + ".rootTwistMode", 1)
    cmds.setAttr(ik_handle + ".rootOnCurve", 1)
    
    dr = cmds.createNode("decomposeRotate")
    cmds.connectAttr(end_ctrl + ".rotate", dr + ".rotate")
    cmds.connectAttr(dr + ".outRoll", ik_handle + ".twist")
    
def stretch_joint_chain(curve_shape, joint_chain):
    dag_path = om.MDagPath.getAPathTo(om.MSelectionList().add(curve_shape).getDependNode(0))
    curve = om.MFnNurbsCurve(dag_path)
    point_on_curve_info_ls = []
    for joint in joint_chain:
        point = om.MPoint(cmds.xform(joint, query=True, translation=True, worldSpace=True))
        param = curve.getParamAtPoint(point)
        poci = joint + "_pointOnCurveInfo"
        cmds.createNode("pointOnCurveInfo", name=poci)
        cmds.connectAttr(curve_shape + ".local", poci + ".inputCurve")
        cmds.setAttr(poci + ".parameter", param)
        point_on_curve_info_ls.append(poci)
    result = []
    for i, elem in enumerate(point_on_curve_info_ls):
        try:
            result.append([elem, point_on_curve_info_ls[i+1]])
        except:
            pass
    distance_between_ls = [cmds.createNode("distanceBetween", name=joint + "_distanceOnCurve") for joint in joint_chain[0:-1]]

    for pointOnCurveSet, distanceBetween in zip(result, distance_between_ls):
        cmds.connectAttr(pointOnCurveSet[0] + ".result.position", distanceBetween + ".point1")
        cmds.connectAttr(pointOnCurveSet[1] + ".result.position", distanceBetween + ".point2")
        
    outputScaleXNodes = []
    for distanceBetween, joint in zip(distance_between_ls, joint_chain[0:-1]):
        scaleX = joint.name() + "_outputScaleX"
        cmds.createNode("multiplyDivide", name=scaleX)
        cmds.connectAttr(distanceBetween + ".distance", scaleX + ".input1X")
        cmds.setAttr(scaleX + ".input2X", cmds.getAttr(distanceBetween + ".distance"))
        cmds.setAttr(scaleX + ".operation", 2)
        cmds.connectAttr(scaleX + ".outputX", joint + ".scaleX")
        outputScaleXNodes.append(scaleX)


from maya import cmds
import cymel.main as cm

import constraint
import joint
import controller
def stretchy_spline_ik_and_fk(
    driven_jnt_chain,
    ctrl_parent,
    setup_grp,
    driven_parent,
    fk_shape="cube",
    ik_shape="cuboid"):
    
    ik_joint_chain = joint.duplicate_joint_chain(driven_jnt_chain, "_rig", "_ik")
    root_ik_jnt = ik_joint_chain[0]
    end_ik_jnt = ik_joint_chain[-1]
    cmds.parent(root_ik_jnt, setup_grp)
    
    # create controller
    controller_chain = controller.build_controller_chain("_fk_ctrl", driven_jnt_chain, ctrl_parent, fk_shape, False, True)
    root_ik_ctrl = controller.Controller.createNode(root_ik_jnt.name().replace("_ik", "_ik_ctrl"), root_ik_jnt, ctrl_parent, False)
    root_ik_ctrl.apply_shapes(ik_shape)

    end_ik_ctrl = controller.Controller.createNode(end_ik_jnt.name().replace("_ik", "_ik_ctrl"), end_ik_jnt, ctrl_parent, False)
    end_ik_ctrl.apply_shapes(ik_shape)

    ####################################################################
    # apply spline ik
    ####################################################################
    root_inf_curve = root_ik_jnt.name().replace("_ik", "_crvInf")
    end_inf_curve = end_ik_jnt.name().replace("_ik", "_crvInf")

    joint.apply_stretchy_spline_ik(ik_joint_chain, root_ik_ctrl, end_ik_ctrl, setup_grp, root_inf_curve, end_inf_curve)
    
    ####################################################################
    # ik jnt rot to fk ctrl input rot
    ####################################################################    
    for ik, ctrl in zip(ik_joint_chain, controller_chain):
        ik.rotateX.connectTo(ctrl.cm_inputNode.rotateX)
        ik.rotateY.connectTo(ctrl.cm_inputNode.rotateY)
        ik.rotateZ.connectTo(ctrl.cm_inputNode.rotateZ)
        
    ####################################################################
    # apply fk(R, T)
    ####################################################################
    # root
    constraint.constrain_R(controller_chain[0], driven_jnt_chain[0], driven_parent)
    constraint.constrain_T(controller_chain[0], driven_jnt_chain[0])
    
    # jnt chain under root
        # constrain R
    for ctrl, rig in zip(controller_chain[1:], driven_jnt_chain[1:]):
        constraint.constrain_R(ctrl, rig, ctrl.cm_parentController)
        # constrain T
    for i, (ctrl, rig) in enumerate(zip(controller_chain[1:], driven_jnt_chain[1:]), start=1):
        ctrl_mm = cm.O(cmds.createNode("multMatrix"))
        ctrl.matrix.connectTo(ctrl_mm.matrixIn[0])
        ctrl.cm_inputNode.matrix.connectTo(ctrl_mm.matrixIn[1])
        ctrl.cm_offsetNode.matrix.connectTo(ctrl_mm.matrixIn[2])
        
        parent_driven = driven_jnt_chain[i -1]
        parent_driven_s_mat = cm.O(cmds.createNode("composeMatrix"))
        parent_driven.sy.connectTo(parent_driven_s_mat.inputScaleY)
        parent_driven.sz.connectTo(parent_driven_s_mat.inputScaleZ)
        
        inv_mat = cm.O(cmds.createNode("inverseMatrix"))
        parent_driven_s_mat.outputMatrix.connectTo(inv_mat.inputMatrix)
        
        mm = cm.O(cmds.createNode("math_MultiplyMatrix"))
        ctrl_mm.matrixSum.connectTo(mm.input1)
        inv_mat.outputMatrix.connectTo(mm.input2)
        
        dm = cm.O(cmds.createNode("decomposeMatrix"))
        mm.output.connectTo(dm.inputMatrix)
        dm.outputTranslateX.connectTo(rig.tx)
        dm.outputTranslateY.connectTo(rig.ty)
        dm.outputTranslateZ.connectTo(rig.tz)

        

    root_fk_ctrl = controller_chain[0]
    root_ik_jnt = ik_joint_chain[0]

    ####################################################################
    # scale constraint and inheritance
    ####################################################################
    def ctrl_ancestors_sx(all_ctrl):
        fk_sx_multiplied_by_parent_fk_sx = []
        for i, fk_ctrl in enumerate(all_ctrl[:-1]):
            
            mult = cm.O(cmds.createNode("math_Multiply", name="mult_ctrl_ans"))
            if i == 0:
                fk_ctrl.sx.connectTo(mult.input1)
                all_ctrl[i + 1].sx.connectTo(mult.input2)
            else:
                try:
                    fk_sx_multiplied_by_parent_fk_sx[-1].output.connectTo(mult.input1)
                    all_ctrl[i + 1].sx.connectTo(mult.input2)
                except:
                    pass
            fk_sx_multiplied_by_parent_fk_sx.append(mult)
        return fk_sx_multiplied_by_parent_fk_sx    



    def sx_multiplied_by_ik_jnt_and_ctrl_ancestors(ik_jnt, mult_ans, rig_jnt, ctrl_parent_scale):
        # use root ik jnt chain
        mult = cm.O(cmds.createNode("math_Multiply"))
        ik_jnt.sx.connectTo(mult.input1)
        mult_ans.output.connectTo(mult.input2)
        mult.output.connectTo(rig_jnt.sx)
        mult.output.connectTo(ctrl_parent_scale.sx)
        return mult


    ik_jnt_chain = [cm.O(rig_jnt.name().replace("_rig", "_ik")) for rig_jnt in driven_jnt_chain]
    fk_ctrl_chain = [cm.O(rig_jnt.name().replace("_rig", "_fk_ctrl")) for rig_jnt in driven_jnt_chain]
    all_ctrl = [ctrl_parent] + fk_ctrl_chain
    mult_ans_ls = ctrl_ancestors_sx(all_ctrl)
    # root sx
    for ik, mult_ans, driven, fk in zip(ik_jnt_chain[:-1], mult_ans_ls, driven_jnt_chain[:-1], fk_ctrl_chain[1:]):
        sx_multiplied_by_ik_jnt_and_ctrl_ancestors(ik, mult_ans, driven, fk.cm_parentScaleNode)
    
    # match end ik to end ik
    mm = cm.O(cmds.createNode("math_MultiplyMatrix"))
    fk_ctrl_chain[-1].worldMatrix.connectTo(mm.input1)
    end_ik_ctrl.cm_offsetNode.parentInverseMatrix.connectTo(mm.input2)
    
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.output.connectTo(dm.inputMatrix)
    dm.outputTranslateX.connectTo(end_ik_ctrl.cm_offsetNode.tx)
    dm.outputTranslateY.connectTo(end_ik_ctrl.cm_offsetNode.ty)
    dm.outputTranslateZ.connectTo(end_ik_ctrl.cm_offsetNode.tz)
    
    for xyz in ["x", "y", "z"]:
        
        neg_node = cm.O(cmds.createNode("math_Negate"))
        cmds.connectAttr(end_ik_ctrl + f".t{xyz}", neg_node + ".input")
        cmds.connectAttr(neg_node + ".output", end_ik_ctrl.cm_inputNode + f".t{xyz}")
    
    
    def inherits_scale_yz(ctrl, driven, driven_parent):
        md = cm.O(cmds.createNode("multiplyDivide"))
        ctrl.sy.connectTo(md.input1Y)
        ctrl.sz.connectTo(md.input1Z)
        driven_parent.sy.connectTo(md.input2Y)
        driven_parent.sz.connectTo(md.input2Z)
        md.outputY.connectTo(driven.sy)
        md.outputZ.connectTo(driven.sz)
    inherits_scale_yz(fk_ctrl_chain[0], driven_jnt_chain[0], driven_parent)
    for i, (fk, driven) in enumerate(zip(fk_ctrl_chain[1:], driven_jnt_chain[1:]), start=1):
        inherits_scale_yz(fk, driven, driven_jnt_chain[i - 1])
    
    
    constrain_ctrl_input_node_T(root_ik_ctrl, controller_chain[0])
    inv_scale_node = [root_fk_ctrl.cm_offsetNode, root_ik_ctrl.cm_offsetNode, end_ik_ctrl.cm_offsetNode]
    for jnt in inv_scale_node:
        driven_parent.scale.connectTo(jnt.inverseScale)
    #root_ik_ctrl.cm_offsetNode.segmentScaleCompensate.set(0)
    #end_ik_ctrl.cm_offsetNode.segmentScaleCompensate.set(0)
    
def constrain_ctrl_input_node_T(ctrl: controller.Controller, driven_ctrl: controller.Controller):
    
    mm = cm.O(cmds.createNode("multMatrix", name=ctrl + "_matrix_constrain_T_" + driven_ctrl.cm_inputNode + "_mm"))
    ctrl.cm_matrixInParentSpaceNode.matrixSum.connectTo(mm.matrixIn[0])
    driven_ctrl.cm_offsetNode.inverseMatrix.connectTo(mm.matrixIn[1])
        
    
    dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl + "_matrix_constrain_SR" + driven_ctrl.cm_inputNode + "_dm"))
    mm.matrixSum.connectTo(dm.inputMatrix)

    
    dm.outputTranslateX.connectTo(driven_ctrl.cm_inputNode.translateX)
    dm.outputTranslateY.connectTo(driven_ctrl.cm_inputNode.translateY)
    dm.outputTranslateZ.connectTo(driven_ctrl.cm_inputNode.translateZ)


def build_stretchy_one_bone_ik(driven_bone, parent_ctrl, parent_driven, ik_handle, setup, ik_ctrl_shape="cuboid"):
    # TODO constrain root jnt translate
    from maya import cmds
    import cymel.main as cm


    
    import controller
    import importlib
    importlib.reload(controller)

    # create controller
    import cymel.main as cm
    import controller
    import matrix

    root_jnt = driven_bone[0]
    end_jnt = driven_bone[1]
    
    ik_bone = duplicate_joint_chain(driven_bone, "_rig", "_ik")
    cmds.parent(ik_bone[0], setup)
    # create controller
    root_ik_ctrl = controller.Controller.createNode(root_jnt.name().replace("_rig", "_ik_ctrl"), root_jnt, parent_ctrl, True)
    root_ik_ctrl.apply_parent_scale_node(parent_driven)
    root_ik_ctrl.apply_shapes(ik_ctrl_shape)
    

    end_ik_ctrl = controller.Controller.createNode(end_jnt.name().replace("_rig", "_ik_ctrl"), end_jnt, parent_ctrl, False)
    end_ik_ctrl.apply_parent_scale_node(parent_driven)
    end_ik_ctrl.apply_shapes(ik_ctrl_shape)

    ####################################################################
    # apply ik
    ####################################################################
    mm = cm.O(cmds.createNode("multMatrix"))
    end_ik_ctrl.matrix.connectTo(mm.matrixIn[0])
    mm.matrixIn[1].set(end_ik_ctrl.cm_offsetNode.matrix.get())
    
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.outputTranslateX.connectTo(ik_handle.translateX)
    dm.outputTranslateY.connectTo(ik_handle.translateY)
    dm.outputTranslateZ.connectTo(ik_handle.translateZ)
    dm.outputRotateX.connectTo(ik_handle.rotateX)
    dm.outputRotateY.connectTo(ik_handle.rotateY)
    dm.outputRotateZ.connectTo(ik_handle.rotateZ)
    ####################################################################
    # to end ik ctrl offset node
    ####################################################################    
    offset_mat = cm.Matrix(matrix.offset_matrix(end_ik_ctrl.cm_offsetNode.name(), root_ik_ctrl.name()))
    mm = cm.O(cmds.createNode("multMatrix"))
    mm.matrixIn[0].set(offset_mat)
    root_ik_ctrl.cm_offsetNode.matrix.connectTo(mm.matrixIn[1])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.outputTranslateX.connectTo(end_ik_ctrl.cm_offsetNode.translateX)
    dm.outputTranslateY.connectTo(end_ik_ctrl.cm_offsetNode.translateY)
    dm.outputTranslateZ.connectTo(end_ik_ctrl.cm_offsetNode.translateZ)
    ####################################################################
    # to end ik ctrl input node
    ####################################################################
    mm = cm.O(cmds.createNode("multMatrix"))
    end_jnt.matrix.connectTo(mm.matrixIn[0])
    root_jnt.matrix.connectTo(mm.matrixIn[1])
    end_ik_ctrl.cm_offsetNode.inverseMatrix.connectTo(mm.matrixIn[2])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.outputTranslateX.connectTo(end_ik_ctrl.cm_inputNode.translateX)
    dm.outputTranslateY.connectTo(end_ik_ctrl.cm_inputNode.translateY)
    dm.outputTranslateZ.connectTo(end_ik_ctrl.cm_inputNode.translateZ)

    ####################################################################
    # negate
    ####################################################################
    neg = cm.O(cmds.createNode("joint", name=end_ik_ctrl.name() + "_negate"))
    cmds.matchTransform(neg, end_ik_ctrl)
    cmds.parent(neg, end_ik_ctrl.cm_inputNode)
    cmds.parent(end_ik_ctrl, neg)
    for xyz, XYZ in zip(["x", "y", "z"], ["X", "Y", "Z"]):
        
        neg_node = cm.O(cmds.createNode("math_Negate"))
        cmds.connectAttr(end_ik_ctrl + f".t{xyz}", neg_node + ".input")
        cmds.connectAttr(neg_node + ".output", neg + f".t{xyz}")

    ####################################################################
    # scale x
    ####################################################################
    parent_ctrl_scale_mat = cm.O(cmds.createNode("composeMatrix"))
    parent_ctrl.s.connectTo(parent_ctrl_scale_mat.inputScale)

    # root pos vec
    mm_root = cm.O(cmds.createNode("multMatrix"))
    root_ik_ctrl.matrix.connectTo(mm_root.matrixIn[0])
    root_ik_ctrl.cm_offsetNode.matrix.connectTo(mm_root.matrixIn[1])
    parent_ctrl_scale_mat.outputMatrix.connectTo(mm_root.matrixIn[2])
    root_pos_vec = cm.O(cmds.createNode("decomposeMatrix"))
    mm_root.matrixSum.connectTo(root_pos_vec.inputMatrix)
    # end pos vec
    mm_end = cm.O(cmds.createNode("multMatrix"))
    end_ik_ctrl.matrix.connectTo(mm_end.matrixIn[0])
    end_ik_ctrl.cm_offsetNode.matrix.connectTo(mm_end.matrixIn[1])
    parent_ctrl_scale_mat.outputMatrix.connectTo(mm_end.matrixIn[2])
    end_pos_vec = cm.O(cmds.createNode("decomposeMatrix"))
    mm_end.matrixSum.connectTo(end_pos_vec.inputMatrix)

    # vec root to end
    vec_root_to_end = cm.O(cmds.createNode("math_SubtractVector"))
    end_pos_vec.outputTranslate.connectTo(vec_root_to_end.input1)
    root_pos_vec.outputTranslate.connectTo(vec_root_to_end.input2)
    len_root_to_end = cm.O(cmds.createNode("math_VectorLength"))
    vec_root_to_end.output.connectTo(len_root_to_end.input)

    # scale multiplyer
    div = cm.O(cmds.createNode("math_Divide"))
    len_root_to_end.output.connectTo(div.input1)
    div.input2.set(len_root_to_end.output.get())

    # multiplied by ctrl and parent jnt
    mult = cm.O(cmds.createNode("math_Multiply"))
    div.output.connectTo(mult.input1)
    root_ik_ctrl.sx.connectTo(mult.input2)

    md = cm.O(cmds.createNode("multiplyDivide"))
    mult.output.connectTo(md.input1X)
    root_ik_ctrl.sy.connectTo(md.input1Y)
    root_ik_ctrl.sz.connectTo(md.input1Z)
    parent_driven.s.connectTo(md.input2)
    md.outputX.connectTo(root_jnt.sx)
    md.outputY.connectTo(root_jnt.sy)
    md.outputZ.connectTo(root_jnt.sz)



