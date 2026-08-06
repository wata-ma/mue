import maya.cmds as cmds

import cymel.main as cm

from ...rigutils import attribute, transform

import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.control_shape as ctrl_shape


def build_rig_skeleton(inf_root: str, suffix = "_mue", infs_ignored=[], connect_to_inf=False):
    sk_infs = [sk_inf for sk_inf in cmds.ls(inf_root, dag=True) if not sk_inf in infs_ignored]
    sk_rigs = []
    for i, sk_inf in enumerate(sk_infs):

        sk_rig = transform.duplicate(sk_inf, sk_inf + suffix)
        sk_rigs.append(sk_rig)
        if i == 0:
            try:
                cmds.parent(sk_rig, world=True)
            except:
                pass
        else:
            sk_inf_parent = cmds.listRelatives(sk_inf, parent=True)[0] or []
            cmds.parent(sk_rig, sk_inf_parent + "_mue")

    # _rig にすると左右接尾辞とかぶる。
    if not connect_to_inf:
        return sk_rigs
    for rig, inf in zip(sk_rigs, sk_infs):
        attribute.connect_attr_xyz(rig + ".translate", inf + ".translate")
        attribute.connect_attr_xyz(rig + ".rotate", inf + ".rotate")
        attribute.connect_attr_xyz(rig + ".scale", inf + ".scale")
    return sk_rigs


def build_root_rig(inf_grp, sk_rig_root, naming):
    ctrls_root = mue_ctrl.create_controls_root()
    ctrl_root = ctrls_root[0]
    ctrl_global = ctrls_root[1]
    ctrl_local = ctrls_root[2]
    cmds.parent(sk_rig_root, ctrl_local)
    ctrl_shape.apply_to_control(ctrl_root, "octagon", naming, (17, 17, 17), True)
    ctrl_shape.apply_to_control(ctrl_global, "octagon", naming, (170, 170, 170), True)
    ctrl_shape.apply_to_control(ctrl_local, "octagon", naming, ((170 + 17)/2, (170 + 17)/2, (170 + 17)/2), True)
    
    mm = cm.O(cmds.createNode("multMatrix"))
    root_rot_mat = (cm.M(inf_grp.worldMatrix.get()).asE()).asM()
    mm.matrixIn[0].set(root_rot_mat)
    ctrl_local.worldMatrix.connectTo(mm.matrixIn[1])
    
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.otx.connectTo(inf_grp.tx)
    dm.oty.connectTo(inf_grp.ty)
    dm.otz.connectTo(inf_grp.tz)

    dm.orx.connectTo(inf_grp.rx)
    dm.ory.connectTo(inf_grp.ry)
    dm.orz.connectTo(inf_grp.rz)

    # scale
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl_root.s.connectTo(md.input1)

    ctrl_global.s.connectTo(md.input2)
    md1 = cm.O(cmds.createNode("multiplyDivide"))
    md.output.connectTo(md1.input1)
    ctrl_local.s.connectTo(md1.input2)

    md1.ox.connectTo(inf_grp.sx)
    md1.oy.connectTo(inf_grp.sy)
    md1.oz.connectTo(inf_grp.sz)