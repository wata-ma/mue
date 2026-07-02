import maya.cmds as cmds
import cymel.main as cm

import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.rigmodules.control_shape as mue_ctrl_shape_module


def main(target):
    ctrls_root = mue_ctrl.create_controls_root()
    ctrl_root = ctrls_root[0]
    ctrl_global = ctrls_root[1]
    ctrl_local = ctrls_root[2]
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_local, "local")
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_global, "global")
    mue_ctrl_shape_module.apply_control_shapes_to_control(ctrl_root, "root")

    mm = cm.O(cmds.createNode("multMatrix"))
    root_rot_mat = cm.E(target.r.get()).asM()
    mm.matrixIn[0].set(root_rot_mat)
    ctrl_local.worldMatrix.connectTo(mm.matrixIn[1])
    
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.otx.connectTo(target.tx)
    dm.oty.connectTo(target.ty)
    dm.otz.connectTo(target.tz)

    dm.orx.connectTo(target.rx)
    dm.ory.connectTo(target.ry)
    dm.orz.connectTo(target.rz)

    # scale
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl_root.s.connectTo(md.input1)

    ctrl_global.s.connectTo(md.input2)
    md1 = cm.O(cmds.createNode("multiplyDivide"))
    md.output.connectTo(md1.input1)
    ctrl_local.s.connectTo(md1.input2)

    md1.ox.connectTo(target.sx)
    md1.oy.connectTo(target.sy)
    md1.oz.connectTo(target.sz)