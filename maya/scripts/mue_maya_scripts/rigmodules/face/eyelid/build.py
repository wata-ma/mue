import maya.cmds as cmds

from ....dependencies import cymel as cm

from .. import settings as face_settings
from ... import utils as rig_module_utils
from .... import control
from .... import control_shape
from ....validator import influence_skeleton as inf_sk_validator
from ....rigutils import  transform, hierarchy, rig_skeleton, naming, attribute, matrix
from ....rigutils.sdk import main as sdk_main
from ....rigutils.sdk import settings as sdk_settings
from ....riggimmicks import pick_walk

RIG_MODULE = "eyelid"

def main(
    infs,
    parent_control
):
    inf_root = rig_skeleton.validate_root_built(infs[0])
    inf_sk_validator.validate_ssc(infs, inf_root)
    inf_sk_validator.validate(infs, inf_root)
    targets = rig_skeleton.prepare_rig_joints(infs)
    if naming.is_left(targets[0].name()):
        module_name = "left_" + RIG_MODULE
    elif naming.is_right(targets[0].name()):
        module_name = "right_" + RIG_MODULE
    else:
        module_name = RIG_MODULE
    setup_grp_name = f"{module_name}_setup_grp"  
    setup_grp = cm.O(cmds.createNode("transform", name=setup_grp_name))
    root_rig = hierarchy.find_top_parent(targets[0])
    cmds.parent(setup_grp, root_rig)

    # -------------------------------------------------------------------------
    # Main Control
    # -------------------------------------------------------------------------
    pos = get_center_position(infs)

    main_ctrl = control.Control.createNode(
        name=module_name + "_main_ctrl",
        world_matrix=cm.M.makeT(pos),
        parent=parent_control,
    )

    radius = transform.get_distance(main_ctrl, targets[0])

    control_shape.apply_to_control(
        main_ctrl,
        "eyelid_z",
        world_space=True,
        scale=(radius * 3.0, radius * 3.0, 1),
        position=(0.0, 0.0, radius * 1.5)
    )
    main_ctrl.addAttr(
        longName="blink", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    main_ctrl.addAttr(
        longName="wide", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    main_ctrl.addAttr(
        longName="squint", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    main_ctrl.addAttr(
        longName="editSDK", attributeType="bool", keyable=False, defaultValue=0)
    cmds.setAttr(main_ctrl.editSDK.name(), e=True, channelBox=True)
    main_ctrl.editSDK.connectTo(setup_grp.visibility)
    main_ctrl.addAttr(
        longName="tweakVisibility", attributeType="bool", keyable=False, defaultValue=1)
    cmds.setAttr(main_ctrl.tweakVisibility.name(), e=True, channelBox=True)

    # -------------------------------------------------------------------------
    # Tweak Controls
    # -------------------------------------------------------------------------
    rev = cm.O(cmds.createNode("reverse"))
    tweak_vis_md = cm.O(cmds.createNode(
        "multiplyDivide", name=module_name + "_tweak_visibility_md"
    ))
    tweak_vis_md.operation.set(1)
    rev.outputX.connectTo(tweak_vis_md.input1X)
    main_ctrl.tweakVisibility.connectTo(tweak_vis_md.input2X)
    shape_size = (0.25, 0.25, 0.25)
    all_tweak_controls = []
    tweak_ctrl_shape = "cube"
    driver_type = sdk_settings.DriverType.ADD_ATTR_DOUBLE
    shape_sources = control_shape.get_or_create_shape_sources(main_ctrl)
    for target in targets:
        world_matrix = target.worldMatrix.get()

        ctrl_ = control.Control.createNode(
            name=target.name() + "_ctrl",
            world_matrix=world_matrix,
            parent=parent_control,
        )
        control_shape.apply_to_control(
            ctrl_, tweak_ctrl_shape, scale=shape_size
        )
        control_shape.connect_shape_scale(ctrl_, target, shape_sources)
        all_tweak_controls.append(ctrl_.name())

        sdk_ctrl = control.Control.createNode(
            name=target.name() + "_sdk_ctrl",
            world_matrix=world_matrix,
            parent=setup_grp,
        )
        control_shape.apply_to_control(
            sdk_ctrl,
            "octagon_z",
            scale=shape_size,
            world_space=True,
            sdk=True
        )

        sdk_dm = constrain_ctrl_dst_with_main_ctrl(
            ctrl_,
            sdk_ctrl,
            main_ctrl,
        )

        shape_scale = ctrl_constrain_target(
            main_ctrl,
            ctrl_,
            sdk_dm,
            target,
            parent_control,
        )

        reconnect_shape_scale(ctrl_, shape_scale)

        for attr in ("blink", "wide", "squint"):
            sdk_main.initialize_sdk(
                main_ctrl.plug(attr),
                sdk_ctrl.dst,
                driver_type,
                driven_attr_is_translate=True,
                driven_attr_is_rotate=True,
                driven_attr_is_scale=True,
            )

        tweak_vis_md.outputX.connectTo(ctrl_.visibility)
    pick_walk.set_pick_walk(all_tweak_controls, main_ctrl)
    main_ctrl.editSDK.connectTo(rev.inputX)

    # -------------------------------------------------------------------------
    # Finalize
    # -------------------------------------------------------------------------
    for target, inf in zip(targets, infs):
        attribute.connect_transform_SRT(target, inf)

    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)
    rig_module_utils.lock_and_hide_setup_visibility_attr(setup_grp)
    settings = face_settings.Settings()
    module_target = targets[0]
    settings.set_data(
        module_target,
        rig_module=RIG_MODULE,
        module_name=module_name,
        controls=all_tweak_controls,
        parent_control=parent_control.name(),
        target=[target.name() for target in targets],
        parent_target=cmds.listRelatives(targets[0].name(), parent=True)[0],
        end_control=main_ctrl,
        control_shape_name=tweak_ctrl_shape
    )

    child_targets = hierarchy.find_children_with_attr(
        module_target.name(),
        "rigModule"
    )
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, main_ctrl.name())



def get_center_position(nodes):
    positions = [
        cm.O(node).getTranslation(ws=True)
        for node in nodes
    ]

    min_x = min(pos.x for pos in positions)
    max_x = max(pos.x for pos in positions)

    min_y = min(pos.y for pos in positions)
    max_y = max(pos.y for pos in positions)

    min_z = min(pos.z for pos in positions)
    max_z = max(pos.z for pos in positions)

    return cm.Vector(
        (min_x + max_x) * 0.5,
        (min_y + max_y) * 0.5,
        (min_z + max_z) * 0.5,
    )


def constrain_ctrl_dst_with_main_ctrl(
    ctrl,
    sdk_ctrl,
    main_ctrl,
):
    dst = ctrl.dst

    offset_mat = (
        dst.worldMatrix.get()
        * main_ctrl.worldMatrix.get().inverse()
    )

    # -----------------------------------------------------------------
    # SDK Local Matrix
    # -----------------------------------------------------------------
    sdk_matrix = _get_sdk_local_matrix(sdk_ctrl)

    sdk_dm = cm.O(
        cmds.createNode(
            "decomposeMatrix",
            name=sdk_ctrl.name() + "_sdkLocal_dm",
        )
    )
    sdk_matrix.connectTo(sdk_dm.inputMatrix)

    # -----------------------------------------------------------------
    # Translation
    # -----------------------------------------------------------------
    cm_pos = cm.O(
        cmds.createNode(
            "composeMatrix",
            name=sdk_ctrl.name() + "_sdkPos_cm",
        )
    )
    sdk_dm.outputTranslate.connectTo(
        cm_pos.inputTranslate
    )

    mm_pos = cm.O(
        cmds.createNode(
            "multMatrix",
            name=ctrl.name() + "_dstPos_mm",
        )
    )

    # SDKをTweak Ctrlのローカル空間で適用
    cm_pos.outputMatrix.connectTo(mm_pos.matrixIn[0])
    mm_pos.matrixIn[1].set(offset_mat)

    main_ctrl.matrixSum.connectTo(mm_pos.matrixIn[2])
    ctrl.offset.inverseMatrix.connectTo(mm_pos.matrixIn[3])

    dm_pos = cm.O(
        cmds.createNode(
            "decomposeMatrix",
            name=ctrl.name() + "_dstPos_dm",
        )
    )

    mm_pos.matrixSum.connectTo(dm_pos.inputMatrix)
    dm_pos.outputTranslate.connectTo(dst.t)

    # -----------------------------------------------------------------
    # SDK Rotation
    # -----------------------------------------------------------------
    cm_sdk_rot = cm.O(
        cmds.createNode(
            "composeMatrix",
            name=sdk_ctrl.name() + "_sdkRot_cm",
        )
    )

    sdk_dm.outputRotate.connectTo(
        cm_sdk_rot.inputRotate
    )

    # -----------------------------------------------------------------
    # Main Control Rotation
    # -----------------------------------------------------------------
    pm_main_rot = cm.O(
        cmds.createNode(
            "pickMatrix",
            name=ctrl.name() + "_mainRot_pm",
        )
    )

    main_ctrl.matrixSum.connectTo(
        pm_main_rot.inputMatrix
    )

    pm_main_rot.useTranslate.set(False)
    pm_main_rot.useRotate.set(True)
    pm_main_rot.useScale.set(False)
    pm_main_rot.useShear.set(False)

    # -----------------------------------------------------------------
    # Rotation
    # -----------------------------------------------------------------
    mm_rot = cm.O(
        cmds.createNode(
            "multMatrix",
            name=ctrl.name() + "_dstRot_mm",
        )
    )

    # SDKをTweak Ctrlのローカル空間で適用
    cm_sdk_rot.outputMatrix.connectTo(mm_rot.matrixIn[0])
    mm_rot.matrixIn[1].set(offset_mat)

    pm_main_rot.outputMatrix.connectTo(mm_rot.matrixIn[2])
    ctrl.offset.inverseMatrix.connectTo(mm_rot.matrixIn[3])

    dm_rot = cm.O(
        cmds.createNode(
            "decomposeMatrix",
            name=ctrl.name() + "_dstRot_dm",
        )
    )

    mm_rot.matrixSum.connectTo(dm_rot.inputMatrix)
    dm_rot.outputRotate.connectTo(dst.r)

    return sdk_dm


def ctrl_constrain_target(
    main_ctrl,
    ctrl,
    sdk_dm,
    target,
    ctrl_parent,
):
    # -----------------------------------------------------------------
    # Translation
    # -----------------------------------------------------------------
    mm_pos = cm.O(
        cmds.createNode(
            "multMatrix",
            name=ctrl.name() + "_posConstraint_mm",
        )
    )

    ctrl.matrixSum.connectTo(mm_pos.matrixIn[0])

    dm_pos = cm.O(
        cmds.createNode(
            "decomposeMatrix",
            name=ctrl.name() + "_posConstraint_dm",
        )
    )

    mm_pos.matrixSum.connectTo(dm_pos.inputMatrix)

    for axis in ("X", "Y", "Z"):
        cmds.connectAttr(
            dm_pos.plug("outputTranslate" + axis).name(),
            target.plug("translate" + axis).name(),
            force=True,
        )

    # -----------------------------------------------------------------
    # Rotation
    # -----------------------------------------------------------------
    mm_rot = cm.O(
        cmds.createNode(
            "multMatrix",
            name=ctrl.name() + "_rotConstraint_mm",
        )
    )

    ctrl.matrixSum.connectTo(mm_rot.matrixIn[0])

    compose_s_mat = cm.O(
        cmds.createNode(
            "composeMatrix",
            name=ctrl_parent.name() + "_preventShear_cm",
        )
    )

    ctrl_parent.scale.connectTo(
        compose_s_mat.inputScale
    )

    compose_s_mat.outputMatrix.connectTo(
        mm_rot.matrixIn[2]
    )

    jo = target.jointOrient.get()
    inv_jo_mat = cm.E(jo).asM().inverse()

    mm_rot.matrixIn[3].set(inv_jo_mat)

    dm_rot = cm.O(
        cmds.createNode(
            "decomposeMatrix",
            name=ctrl.name() + "_rotConstraint_dm",
        )
    )

    mm_rot.matrixSum.connectTo(dm_rot.inputMatrix)

    for axis in ("X", "Y", "Z"):
        cmds.connectAttr(
            dm_rot.plug("outputRotate" + axis).name(),
            target.plug("rotate" + axis).name(),
            force=True,
        )

    # -----------------------------------------------------------------
    # Scale
    # -----------------------------------------------------------------
    md = cm.O(
        cmds.createNode(
            "multiplyDivide",
            name=ctrl.name() + "_sdkScale_md",
        )
    )

    ctrl.scale.connectTo(md.input1)
    sdk_dm.outputScale.connectTo(md.input2)

    md1 = cm.O(
        cmds.createNode(
            "multiplyDivide",
            name=ctrl.name() + "_mainScale_md",
        )
    )

    md.output.connectTo(md1.input1)
    main_ctrl.scale.connectTo(md1.input2)

    md2 = cm.O(
        cmds.createNode(
            "multiplyDivide",
            name=ctrl.name() + "_parentScale_md",
        )
    )

    md1.output.connectTo(md2.input1)
    ctrl_parent.scale.connectTo(md2.input2)

    md2.ox.connectTo(target.sx)
    md2.oy.connectTo(target.sy)
    md2.oz.connectTo(target.sz)

    return md1.output


def reconnect_shape_scale(ctrl, scale_source):
    """Parent CtrlのScaleを除いたScaleをShapeに適用する。"""
    shape = cmds.listRelatives(
        str(ctrl),
        shapes=True,
        noIntermediate=True,
        type="nurbsCurve",
    )[0]

    tg = cmds.listConnections(
        shape + ".create",
        source=True,
        destination=False,
        type="transformGeometry",
    )[0]

    cm_scale = cmds.listConnections(
        tg + ".transform",
        source=True,
        destination=False,
        type="composeMatrix",
    )[0]

    md = cmds.listConnections(
        cm_scale + ".inputScale",
        source=True,
        destination=False,
        type="multiplyDivide",
    )[0]

    cmds.connectAttr(
        scale_source.name(),
        md + ".input1",
        force=True,
    )


def _get_sdk_local_matrix(ctrl_sdk):
    """SDK結果と手動編集結果をOffset空間で合成する。"""
    mm = cm.O(
        cmds.createNode(
            "multMatrix",
            name=ctrl_sdk.name() + "_sdkLocal_mm",
        )
    )

    ctrl_sdk.matrix.connectTo(mm.matrixIn[0])
    ctrl_sdk.dst.matrix.connectTo(mm.matrixIn[1])

    return mm.matrixSum
