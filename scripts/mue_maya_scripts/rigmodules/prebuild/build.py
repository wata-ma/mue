import maya.cmds as cmds

import cymel.main as cm

from ...rigutils import attribute
import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.control_shape as mue_ctrl_shape


def build_rig_skeleton(inf_root: cm.nt.Joint):
    # rig grp
    #grp = cm.O(cmds.createNode("transform", name="rig"))
    sk_inf_dup = cmds.duplicate(inf_root, renameChildren=True)
    # _rig にすると左右接尾辞とかぶる。
    sk_rig = [cmds.rename(dup_jnt, dup_jnt + "_mue") for dup_jnt in sk_inf_dup]
    #cmds.parent(sk_rig[0], grp)
    sk_inf = cmds.ls(inf_root, dagObjects=True)
    for rig, inf in zip(sk_rig, sk_inf):
        attribute.connect_attr_xyz(rig + ".translate", inf + ".translate")
        attribute.connect_attr_xyz(rig + ".rotate", inf + ".rotate")
        attribute.connect_attr_xyz(rig + ".scale", inf + ".scale")
    return sk_rig
    

def build_root_rig(inf_grp, sk_rig_root, naming):
    ctrls_root = mue_ctrl.create_controls_root()
    ctrl_root = ctrls_root[0]
    ctrl_global = ctrls_root[1]
    ctrl_local = ctrls_root[2]
    cmds.parent(sk_rig_root, ctrl_local)
    mue_ctrl_shape.apply_to_control(ctrl_root, "octagon", naming, (17, 17, 17), True)
    mue_ctrl_shape.apply_to_control(ctrl_global, "octagon", naming, (170, 170, 170), True)
    mue_ctrl_shape.apply_to_control(ctrl_local, "octagon", naming, ((170 + 17)/2, (170 + 17)/2, (170 + 17)/2), True)
    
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