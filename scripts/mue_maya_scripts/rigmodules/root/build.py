import maya.cmds as cmds
import cymel.main as cm

import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.control_shape as ctrl_shape


def main(inf_grp: cm.nt.Transform, naming):
    ctrls_root = mue_ctrl.create_controls_root()
    ctrl_root = ctrls_root[0]
    ctrl_global = ctrls_root[1]
    ctrl_local = ctrls_root[2]
    ctrl_shape.apply_to_control(ctrl_root, "octagon", naming, scale=(17, 17, 17), world_axis=True)
    ctrl_shape.apply_to_control(ctrl_global, "octagon", naming, scale=(170, 170, 170), world_axis=True)
    ctrl_shape.apply_to_control(ctrl_local, "octagon", naming, scale=((170 + 17)/2, (170 + 17)/2, (170 + 17)/2), world_axis=True)
    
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