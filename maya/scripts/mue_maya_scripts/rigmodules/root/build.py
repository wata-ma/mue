import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from . import settings as root_settings
from ... import control as mue_ctrl
from ... import control_shape as ctrl_shape
from ...validator import influence_skeleton as influence_skeleton_validator
from ...validator import root as root_validator
from ...rigutils import rig_skeleton, attribute
from ...riggimmicks import pick_walk


def main(inf_root):
    root_validator.validate(inf_root)
    influence_skeleton_validator.validate([inf_root], inf_root)
    root_rig = rig_skeleton.get_or_create_rig_joint(inf_root, inf_root=inf_root)

    ctrls_root = mue_ctrl.create_controls_root()
    pick_walk.set_pick_walk_chain(ctrls_root)
    ctrl_root = ctrls_root[0]
    ctrl_global = ctrls_root[1]
    ctrl_local = ctrls_root[2]
    scene_axis_is_y = cmds.upAxis(q=True, axis=True) == "y"
    if scene_axis_is_y:
        shape = "octagon_y"
    else:
        shape = "octagon_z"
    ctrl_shape.apply_to_control(
        ctrl_root, shape, scale=(17, 17, 17))
    ctrl_shape.apply_to_control(
        ctrl_global, shape, scale=(170, 170, 170))
    ctrl_shape.apply_to_control(
        ctrl_local, shape, scale=((170 + 17)/2, (170 + 17)/2, (170 + 17)/2))
    
    mm = cm.O(cmds.createNode("multMatrix"))
    root_rot_mat = (cm.M(root_rig.worldMatrix.get()).asE()).asM()
    mm.matrixIn[0].set(root_rot_mat)
    ctrl_local.worldMatrix.connectTo(mm.matrixIn[1])
    
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.otx.connectTo(root_rig.tx)
    dm.oty.connectTo(root_rig.ty)
    dm.otz.connectTo(root_rig.tz)

    dm.orx.connectTo(root_rig.rx)
    dm.ory.connectTo(root_rig.ry)
    dm.orz.connectTo(root_rig.rz)

    # scale
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl_root.s.connectTo(md.input1)

    ctrl_global.s.connectTo(md.input2)
    md1 = cm.O(cmds.createNode("multiplyDivide"))
    md.output.connectTo(md1.input1)
    ctrl_local.s.connectTo(md1.input2)

    md1.ox.connectTo(root_rig.sx)
    md1.oy.connectTo(root_rig.sy)
    md1.oz.connectTo(root_rig.sz)

    ctrl_root.addAttr("uniformScale", type="double", keyable=True, defaultValue=1.0)
    ctrl_root.uniformScale.connectTo(ctrl_root.sx)
    ctrl_root.uniformScale.connectTo(ctrl_root.sy)
    ctrl_root.uniformScale.connectTo(ctrl_root.sz)
    ctrl_root.s.lock(True)
    ctrl_root.sx.setKeyable(False)
    ctrl_root.sy.setKeyable(False)
    ctrl_root.sz.setKeyable(False)

    ctrl_global.addAttr("uniformScale", type="double", keyable=True, defaultValue=1.0)
    ctrl_global.uniformScale.connectTo(ctrl_global.sx)
    ctrl_global.uniformScale.connectTo(ctrl_global.sy)
    ctrl_global.uniformScale.connectTo(ctrl_global.sz)
    ctrl_global.s.lock(True)
    ctrl_global.sx.setKeyable(False)
    ctrl_global.sy.setKeyable(False)
    ctrl_global.sz.setKeyable(False)

    ctrl_local.addAttr("uniformScale", type="double", keyable=True, defaultValue=1.0)
    ctrl_local.uniformScale.connectTo(ctrl_local.sx)
    ctrl_local.uniformScale.connectTo(ctrl_local.sy)
    ctrl_local.uniformScale.connectTo(ctrl_local.sz)
    ctrl_local.s.lock(True)
    ctrl_local.sx.setKeyable(False)
    ctrl_local.sy.setKeyable(False)
    ctrl_local.sz.setKeyable(False)

    control_rig = cmds.createNode("transform", name="control_rig")
    cmds.addAttr(
        control_rig,
        longName="controlRigRoot",
        attributeType="message",
        hidden=True,
    )
    cmds.parent(ctrl_root, control_rig)
    rig_root_parent = cmds.listRelatives(root_rig, parent=True) or []
    if rig_root_parent:
        if not rig_root_parent[0] == control_rig:
            cmds.parent(root_rig, control_rig)
    if not rig_root_parent:
        cmds.parent(root_rig, control_rig)
    attribute.connect_transform_SRT(root_rig, inf_root)
    settings = root_settings.Settings()
    settings.set_data(
        module_target=root_rig,
        rig_module="root",
        module_name="root",
        control = [ctrl_root.name(), ctrl_global.name(), ctrl_local.name()],
        target = root_rig.name(),
        end_control=ctrl_local.name(),
        control_shape_name=shape)
