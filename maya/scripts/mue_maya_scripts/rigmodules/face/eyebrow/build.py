from maya import cmds

from mue_maya_scripts.dependencies import cymel as cm

from .. import settings as face_settings
from ... import utils as rig_module_utils
from .... import control, control_shape
from ....validator import influence_skeleton as inf_sk_validator
from ....rigutils import naming,hierarchy, rig_skeleton, attribute, matrix
from ....rigutils.sdk import main as sdk
from ....rigutils.sdk import settings as sdk_settings
from ....riggimmicks import pick_walk


def main(infs, parent_control):
    """
    Args:
        infs (_type_): Inner → Outer
        parent_inf (_type_): _description_
    """
    inf_root = rig_skeleton.validate_root_built(infs[0])
    inf_sk_validator.validate_ssc(infs, inf_root)
    inf_sk_validator.validate(infs, inf_root)
    targets = rig_skeleton.prepare_rig_joints(infs)

    if naming.is_left(targets[0].name()):
        module_name = "left_eyebrow"
    elif naming.is_right(targets[0].name()):
        module_name = "right_eyebrow"
    else:
        module_name = "eyebrow"
    setup_grp_name = f"{module_name}_setup_grp"
            
    setup_grp = cm.O(cmds.createNode("transform", name=setup_grp_name))
    root_rig = hierarchy.find_top_parent(targets[0])
    cmds.parent(setup_grp, root_rig)

    # -------------------------------------------------------------------------
    # Main Control
    # -------------------------------------------------------------------------
    target_end_in = targets[0]
    target_end_out = targets[-1]

    pos_in = target_end_in.worldMatrix.get().asT()
    pos_out = target_end_out.worldMatrix.get().asT()

    main_ctrl_pos = (pos_in + pos_out) * 0.5

    main_ctrl = control.Control.createNode(
        name=module_name + "_main_ctrl",
        world_matrix=cm.M.makeT(main_ctrl_pos),
        parent=parent_control,
    )

    main_ctrl.addAttr(
        longName="up",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    main_ctrl.addAttr(
        longName="down",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    main_ctrl.addAttr(
        longName="inUp",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    main_ctrl.addAttr(
        longName="outUp",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    main_ctrl.addAttr(
        longName="editSDK", attributeType="bool", keyable=False, defaultValue=0)
    cmds.setAttr(main_ctrl.editSDK.name(), e=True, channelBox=True)
    main_ctrl.editSDK.connectTo(setup_grp.visibility)

    vec_target_end_out = cm.Vector(target_end_out.worldMatrix.get().asT())
    vec_target_end_in = cm.Vector(target_end_in.worldMatrix.get().asT())
    len_out_to_in = (vec_target_end_out - vec_target_end_in).length()
    control_shape.apply_to_control(
        main_ctrl,
        "square_z",
        scale=(len_out_to_in * 0.5, len_out_to_in * 0.25, 1),
        world_axis=True
    )
    shape_size = (0.25, 0.25, 0.25)
    rev = cm.O(cmds.createNode("reverse"))
    driver_type = sdk_settings.DriverType.ADD_ATTR_DOUBLE
    controls = []
    ctrl_shape = "cube"
    shape_sources = control_shape.get_or_create_shape_sources(main_ctrl)
    for target in targets:
        ctrl_ = control.Control.createNode(
            target.name() + "_ctrl",
            target.worldMatrix.get(),
            parent=parent_control
        )
        controls.append(ctrl_.name())
        control_shape.apply_to_control(ctrl_, ctrl_shape, scale=shape_size)
        control_shape.connect_shape_scale(ctrl_, target, shape_sources)
        sdk_ctrl = control.Control.createNode(
            name=target.name() + "_sdk_ctrl",
            world_matrix=target.worldMatrix.get(),
            parent=setup_grp
        )
        control_shape.apply_to_control(
            sdk_ctrl,
            "octagon_z",
            scale=shape_size,
            world_axis=True,
            sdk=True
        )

        constrain_ctrl_dst_with_main_ctrl(ctrl_, sdk_ctrl, main_ctrl)
        ctrl_constrain_target(main_ctrl, ctrl_, sdk_ctrl, target, parent_control)
        sdk.initialize_sdk(main_ctrl.up, sdk_ctrl, driver_type, driven_attr_is_translate=True)
        sdk.initialize_sdk(main_ctrl.down, sdk_ctrl, driver_type, driven_attr_is_translate=True)
        sdk.initialize_sdk(main_ctrl.inUp, sdk_ctrl, driver_type, driven_attr_is_translate=True)
        sdk.initialize_sdk(main_ctrl.outUp, sdk_ctrl, driver_type, driven_attr_is_translate=True)

        sdk.initialize_sdk(main_ctrl.up, sdk_ctrl, driver_type, driven_attr_is_rotate=True)
        sdk.initialize_sdk(main_ctrl.down, sdk_ctrl, driver_type, driven_attr_is_rotate=True)
        sdk.initialize_sdk(main_ctrl.inUp, sdk_ctrl, driver_type, driven_attr_is_rotate=True)
        sdk.initialize_sdk(main_ctrl.outUp, sdk_ctrl, driver_type, driven_attr_is_rotate=True)

        sdk.initialize_sdk(main_ctrl.up, sdk_ctrl, driver_type, driven_attr_is_scale=True)
        sdk.initialize_sdk(main_ctrl.down, sdk_ctrl, driver_type, driven_attr_is_scale=True)
        sdk.initialize_sdk(main_ctrl.inUp, sdk_ctrl, driver_type, driven_attr_is_scale=True)
        sdk.initialize_sdk(main_ctrl.outUp, sdk_ctrl, driver_type, driven_attr_is_scale=True)
        rev.outputX.connectTo(ctrl_.visibility)

    main_ctrl.editSDK.connectTo(rev.inputX)

    pick_walk.set_pick_walk(controls, main_ctrl)
    # -------------------------------------------------------------------------
    # Finalize
    # -------------------------------------------------------------------------
    for target, inf in zip(targets, infs):
        attribute.connect_transform_SRT(target, inf)

    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)
    rig_module_utils.lock_and_hide_setup_visibility_attr(setup_grp)
    settings = face_settings.Settings()
    parent_module_target = hierarchy.find_parent_with_attr(targets[0].name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    settings.set_data(
        targets[0],
        rig_module="eyebrow",
        module_name=module_name,
        controls=controls,
        parent_control=parent_control,
        target=[target.name() for target in targets],
        parent_target=cmds.listRelatives(targets[0].name(), parent=True)[0],
        end_control=main_ctrl,
        control_shape_name=ctrl_shape
    )
    print(targets[0].rigModule.get())
    child_targets = hierarchy.find_children_with_attr(
        targets[0].name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, main_ctrl.name())


def constrain_ctrl_dst_with_main_ctrl(
    ctrl,
    sdk_ctrl,
    main_ctrl
):
    dst = ctrl.dst
    offset_mat = offset_mat = (
        dst.worldMatrix.get()
        * main_ctrl.worldMatrix.get().inverse()
    )
    # POS
    mm = cm.O(cmds.createNode("multMatrix"))
    mm.matrixIn[0].set(offset_mat)
    cm_pos = cm.O(cmds.createNode("composeMatrix"))
    sdk_ctrl.t.connectTo(cm_pos.inputTranslate)
    cm_pos.plug("outputMatrix").connectTo(mm.matrixIn[1])

    main_ctrl.matrixSum.connectTo(mm.matrixIn[2])

    ctrl.offset.plug("inverseMatrix").connectTo(mm.matrixIn[3])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    
    dm.ot.connectTo(dst.t)
    # ROT
    mm = cm.O(cmds.createNode("multMatrix"))
    mm.matrixIn[0].set(offset_mat)
    sdk_ctrl.matrix.connectTo(mm.matrixIn[1])
    main_ctrl.plug("matrixSum").connectTo(mm.matrixIn[2])
    ctrl.offset.plug("inverseMatrix").connectTo(mm.matrixIn[3])
    cm_scale = cm.O(cmds.createNode("composeMatrix"))
    main_ctrl.s.connectTo(cm_scale.inputScale)
    im_scale = cm.O(cmds.createNode("inverseMatrix"))
    cm_scale.outputMatrix.connectTo(im_scale.inputMatrix)
    im_scale.outputMatrix.connectTo(mm.matrixIn[4])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.outputRotate.connectTo(dst.r)

    

def ctrl_constrain_target(main_ctrl, ctrl, ctrl_sdk, target, ctrl_parent):
    # T
    mm_pos = cm.O(cmds.createNode("multMatrix", name=ctrl + "_posConstraint_mm"))

    ctrl.matrixSum.connectTo(mm_pos.matrixIn[0])

    dm_pos = cm.O(cmds.createNode("decomposeMatrix", name=ctrl + "_posConstraint_dm"))
    mm_pos.matrixSum.connectTo(dm_pos.inputMatrix)
    # anim node が接続されているから、force=True にしないとエラーになる。
    cmds.connectAttr(dm_pos.outputTranslateX.name(), target.translateX.name(), force=True)
    cmds.connectAttr(dm_pos.outputTranslateY.name(), target.translateY.name(), force=True)
    cmds.connectAttr(dm_pos.outputTranslateZ.name(), target.translateZ.name(), force=True)
    # R
    mm_rot = cm.O(cmds.createNode("multMatrix", name=ctrl + "_rotConstraint_mm"))
    ctrl.matrixSum.connectTo(mm_rot.matrixIn[0])


    compose_s_mat = cm.O(cmds.createNode("composeMatrix", name=ctrl_parent + "_preventShear_cm"))
    ctrl_parent.scale.connectTo(compose_s_mat.inputScale)
    compose_s_mat.outputMatrix.connectTo(mm_rot.matrixIn[2])

    jo = target.jointOrient.get()
    inv_jo_mat = cm.E(jo).asM().inverse()
    mm_rot.matrixIn[3].set(inv_jo_mat)

    dm_rot = cm.O(cmds.createNode("decomposeMatrix", name=ctrl + "_rotConstraint_dm"))
    mm_rot.matrixSum.connectTo(dm_rot.inputMatrix)
    cmds.connectAttr(dm_rot.outputRotateX.name(), target.rotateX.name(), force=True)
    cmds.connectAttr(dm_rot.outputRotateY.name(), target.rotateY.name(), force=True)
    cmds.connectAttr(dm_rot.outputRotateZ.name(), target.rotateZ.name(), force=True)
    
    # S
    # 4つのコントローラのlocal scale を掛けるだけ
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl.scale.connectTo(md.input1)
    ctrl_sdk.scale.connectTo(md.input2)

    md1 = cm.O(cmds.createNode("multiplyDivide"))
    md.output.connectTo(md1.input1)
    main_ctrl.scale.connectTo(md1.input2)

    md2 = cm.O(cmds.createNode("multiplyDivide"))
    md1.output.connectTo(md2.input1)
    ctrl_parent.scale.connectTo(md2.input2)

    md2.ox.connectTo(target.sx)
    md2.oy.connectTo(target.sy)
    md2.oz.connectTo(target.sz)
