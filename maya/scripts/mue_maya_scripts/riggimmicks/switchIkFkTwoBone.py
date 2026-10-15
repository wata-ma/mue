from maya import cmds

from mue_maya_scripts.dependencies import cymel as cm


def build(ctrls_ik, ctrls_fk, targets_ik, targets_fk, targets):
    attr_name = "fk"
    limb_ctrls = ctrls_fk + ctrls_ik
    switch_attr = add_switch_attr(limb_ctrls, ctrls_fk[0], attr_name)
    switch_ik_fk_rig(switch_attr, targets_ik, targets_fk, targets)
    switch_ik_fk_vis(switch_attr, ctrls_fk, ctrls_ik)


def add_switch_attr(limb_ctrls: list, ctrl_fk_root, attr_name):
    ctrl_fk_root.addAttr(longName=attr_name, type="bool", keyable=True)
    for ctrl in limb_ctrls[1:]:
        cmds.addAttr(ctrl, longName=attr_name, proxy=ctrl_fk_root + f".{attr_name}")
    return cm.Plug(ctrl_fk_root.name() + "." + attr_name)


def switch_ik_fk_rig(selector_attr: cm.Plug, limb_ik_joints, limb_fk_joints, limb_rig_joints):
    for ik_jnt, fk_jnt, rig_jnt in zip(limb_ik_joints, limb_fk_joints, limb_rig_joints):
        choice_node = cm.O(cmds.createNode("mue_choiceTransform"))
        selector_attr.connectTo(choice_node.selector)

        ik_jnt.t.connectTo(choice_node.translate[0])
        fk_jnt.t.connectTo(choice_node.translate[1])
        choice_node.outTranslateX.connectTo(rig_jnt.tx)
        choice_node.outTranslateY.connectTo(rig_jnt.ty)
        choice_node.outTranslateZ.connectTo(rig_jnt.tz)

        ik_jnt.r.connectTo(choice_node.rotate[0])
        fk_jnt.r.connectTo(choice_node.rotate[1])
        choice_node.outRotateX.connectTo(rig_jnt.rx)
        choice_node.outRotateY.connectTo(rig_jnt.ry)
        choice_node.outRotateZ.connectTo(rig_jnt.rz)

        ik_jnt.s.connectTo(choice_node.scale[0])
        fk_jnt.s.connectTo(choice_node.scale[1])
        choice_node.outScaleX.connectTo(rig_jnt.sx)
        choice_node.outScaleY.connectTo(rig_jnt.sy)
        choice_node.outScaleZ.connectTo(rig_jnt.sz)


def switch_ik_fk_vis(selector_attr: cm.Plug, fk_ctrl_ls: list, ik_ctrl_ls: list):
    # off(0) = fk
    # on(1) = ik
    for fk_ctrl in fk_ctrl_ls:
        selector_attr.connectTo(fk_ctrl.visibility)
    rv = cm.O(cmds.createNode("reverse"))
    selector_attr.connectTo(rv.inputX)
    for ik_ctrl in ik_ctrl_ls:
        rv.outputX.connectTo(ik_ctrl.visibility)