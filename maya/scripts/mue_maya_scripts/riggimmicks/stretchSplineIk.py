from maya import cmds
from maya.api import OpenMaya as om2

import mue_maya_scripts.rigutils.attribute as mue_attribute
import mue_maya_scripts.rigutils.transform as mue_transform


def build(
        joint_chain,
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
    mue_transform.matchTo(root_joint, root_curve_inf_name)
    if parent:
        cmds.parent(root_curve_inf_name, parent)
    mue_transform.apply_space_node(root_curve_inf_name, "joint", root_curve_inf_name + "_space")
    cmds.createNode("joint", name=end_curve_inf_name)
    mue_transform.matchTo(end_joint, end_curve_inf_name)
    if parent:
        cmds.parent(end_curve_inf_name, parent)
    mue_transform.apply_space_node(end_curve_inf_name, "joint", end_curve_inf_name + "_space")
   
def constrain_influences(root_ctrl, end_ctrl, root_curve_inf, end_curve_inf):
    mue_attribute.connect_attr_xyz(root_ctrl + ".rotate", root_curve_inf + ".rotate")
    mue_attribute.connect_attr_xyz(root_ctrl + ".translate", root_curve_inf + ".translate")
    mue_attribute.connect_attr_xyz(end_ctrl + ".rotate", end_curve_inf + ".rotate")
    mue_attribute.connect_attr_xyz(end_ctrl + ".translate", end_curve_inf + ".translate")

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
        positions.append(om2.MVector(pos))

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
    dag_path = om2.MDagPath.getAPathTo(om2.MSelectionList().add(curve_shape).getDependNode(0))
    curve = om2.MFnNurbsCurve(dag_path)
    point_on_curve_info_ls = []
    for joint in joint_chain:
        point = om2.MPoint(cmds.xform(joint, query=True, translation=True, worldSpace=True))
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
