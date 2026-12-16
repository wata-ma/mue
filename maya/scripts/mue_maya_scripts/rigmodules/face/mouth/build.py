import math

import maya.cmds as cmds
import maya.api.OpenMaya as om

from ....dependencies import cymel as cm

from .. import settings as face_settings
from ... import utils as rig_module_utils
from .... import control
from .... import control_shape
from ....validator import influence_skeleton as inf_sk_validator
from ....rigutils import hierarchy, rig_skeleton, naming, attribute, matrix
from ....rigutils.sdk import main as sdk
from ....rigutils.sdk import settings as sdk_settings
from ....riggimmicks import pick_walk


RIG_MODULE = "mouth"
MODULE_NAME = "mouth"

def main(
    up_inf_top,
    up_infs_left,
    low_inf_top,
    low_infs_left,
    inf_jaw,
    parent_control
):
    infs_root = rig_skeleton.validate_root_built(up_inf_top)
    up_infs_right = [cm.O(naming.swap_side(inf.name())) for inf in up_infs_left]
    low_infs_right = [cm.O(naming.swap_side(inf.name())) for inf in low_infs_left]
    mouth_infs = (
    [inf_jaw, up_inf_top, low_inf_top]
    + up_infs_left + low_infs_left
    + up_infs_right + low_infs_right
    )
    inf_sk_validator.validate_ssc(
        mouth_infs,
        infs_root
    )
    inf_sk_validator.validate(mouth_infs, infs_root)
    target_up_top = rig_skeleton.prepare_rig_joint(up_inf_top)
    targets_up_l = rig_skeleton.prepare_rig_joints(up_infs_left)
    target_low_top = rig_skeleton.prepare_rig_joint(low_inf_top)
    targets_low_l = rig_skeleton.prepare_rig_joints(low_infs_left)
    targets_up_r = rig_skeleton.prepare_rig_joints(up_infs_right)
    targets_low_r = rig_skeleton.prepare_rig_joints(low_infs_right)
    target_jaw = rig_skeleton.prepare_rig_joint(inf_jaw)

    setup_grp = cm.O(cmds.createNode("transform", name="mouth_settings_grp"))
    cmds.matchTransform(setup_grp, parent_control)
    root_rig = hierarchy.find_top_parent(parent_control)
    cmds.parent(setup_grp, root_rig)
    #-----------------------------------------------------------
    # create controls
    #-----------------------------------------------------------
    #----------------------
    # Root
    #----------------------

    pos_left = calc_main_side_ctrl_pos(
        targets_up_l[-1], targets_low_l[-1], side="Left"
    )
    pos_right = calc_main_side_ctrl_pos(
        targets_up_r[-1], targets_low_r[-1], side="Right"
    )
    pos_root = calc_root_ctrl_pos(pos_left, pos_right)

    ctrl_mouth_root = control.Control.createNode(
        name=RIG_MODULE + "_root_ctrl",
        world_matrix=cm.M.makeT(pos_root),
        parent=parent_control,
    )

    yz = (pos_left - pos_right).length()
    ctrl_root_scale = (yz, yz, 1)

    control_shape.apply_to_control(
        ctrl_mouth_root,
        "square_z",
        scale=ctrl_root_scale,
        position=(0, 0, yz),
        world_space=True,
        add_ctrl_position=True
    )
    ctrl_mouth_root.addAttr(
        longName="a", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    ctrl_mouth_root.addAttr(
        longName="i", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    ctrl_mouth_root.addAttr(
        longName="u", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    ctrl_mouth_root.addAttr(
        longName="e", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    ctrl_mouth_root.addAttr(
        longName="o", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)

    ctrl_mouth_root.addAttr(longName="editSDK", attributeType="bool", keyable=False, defaultValue=0)
    cmds.setAttr(ctrl_mouth_root.editSDK.name(), e=True, channelBox=True)
    ctrl_mouth_root.editSDK.connectTo(setup_grp.visibility)
    ctrl_mouth_root.addAttr(
        longName="tweakVisibility", attributeType="bool", keyable=False, defaultValue=1)
    cmds.setAttr(ctrl_mouth_root.tweakVisibility.name(), e=True, channelBox=True)
    

    ctrl_root_mat_scale_inv_ = ctrl_root_mat_scale_inv(ctrl_mouth_root)
    #----------------------
    # jaw
    #----------------------
    ctrl_jaw = control.Control.createNode(
        name=target_jaw.name() + "_ctrl",
        world_matrix=target_jaw.worldMatrix.get(),
        parent=parent_control
    )

    ctrl_jaw_scale = (0.25, 0.25, 0.25)
    ctrl_jaw_offset = (0, -10, 10)
    control_shape.apply_to_control(
        ctrl_jaw,
        "cube",
        scale=ctrl_jaw_scale,
        position=ctrl_jaw_offset,
        world_space=True
    )
    ctrl_jaw.addAttr(ln="fixLip", type="bool", keyable=True, defaultValue=0)
   
    # -------------------------------------------------------------------------
    # Main Corner L, R
    # -------------------------------------------------------------------------
    main_ctrl_shape_scale = (0.25, 0.25, 0.25)

    # Corner はUp, Low共通で使うため先に作成する
    ctrl_main_corner_l = control.Control.createNode(
        name=RIG_MODULE + "_l_main_ctrl",
        world_matrix=cm.M.makeT(pos_left),
        parent=parent_control,
    )
    control_shape.apply_to_control(
        ctrl_main_corner_l,
        "neg_x_arrow_z",
        scale=main_ctrl_shape_scale,
        position=(0.5, 0, 0.5),
        world_space=True,
        add_ctrl_position=True
    )

    ctrl_main_corner_r = control.Control.createNode(
        name=RIG_MODULE + "_r_main_ctrl",
        world_matrix=cm.M.makeT(pos_right),
        parent=parent_control,
    )
    control_shape.apply_to_control(
        ctrl_main_corner_r,
        "pos_x_arrow_z",
        scale=main_ctrl_shape_scale,
        position=(-0.5, 0, 0.5),
        world_space=True,
        add_ctrl_position=True
    )

    #----------------------
    # main top up, low
    #----------------------
    ctrl_main_up_top = control.Control.createNode(
        name=target_up_top.name() + "_main_ctrl",
        world_matrix=target_up_top.worldMatrix.get(),
        parent=parent_control
    )
    control_shape.apply_to_control(
        ctrl_main_up_top,
        "neg_y_arrow_z",
        position=(0, 0.5, 0.5),
        scale=main_ctrl_shape_scale,
        world_space=True,
        add_ctrl_position=True
    )

    ctrl_main_low_top = control.Control.createNode(
        target_low_top.name() + "_main_ctrl",
        world_matrix=target_low_top.worldMatrix.get(),
        parent=parent_control
    )
    control_shape.apply_to_control(
        ctrl_main_low_top,
        "pos_y_arrow_z",
        position=(0, -0.5, 0.5),
        scale=main_ctrl_shape_scale,
        world_space=True,
        add_ctrl_position=True
    )

    pick_walk.set_pick_walk(
        nodes=[ctrl_jaw,ctrl_main_corner_l,ctrl_main_corner_r,ctrl_main_up_top,ctrl_main_low_top],
        parent=parent_control
    )
    #----------------------
    # tweak up, low, l, r
    #----------------------

    ctrl_up_top = create_control_tweak_top(
        target_up_top,
        parent_control,
        wt_jaw_def_value=0
    )
    ctrl_low_top = create_control_tweak_top(
        target_low_top,
        parent_control,
        wt_jaw_def_value=1
    )

    # (len(targets_up)+2) 端の分の +2
    # range(1, len(ctrls_up_l)+1) 最初が 0 になるから +1
    jaw_weights_up = [i/(len(targets_up_l)+2) for i in range(1, len(targets_up_l)+1)]
    jaw_weights_low = [1 - wt for wt in jaw_weights_up]

    corner_weights_up = [i/(len(targets_up_l)+1) for i in range(1, len(targets_up_l)+1)]
    corner_weights_low = [1 - wt for wt in corner_weights_up]
    corner_weights_low.reverse()

    ctrls_up_l = create_controls_tweak_side(
        targets_up_l,
        parent_control,
        wt_jaw_def_values=jaw_weights_up,
        wt_corner_def_values=corner_weights_up
    )

    ctrls_low_l = create_controls_tweak_side(
        targets_low_l,
        parent_control,
        wt_jaw_def_values=jaw_weights_low,
        wt_corner_def_values=corner_weights_low
    )

    ctrls_up_r = create_controls_tweak_side(
        targets_up_r,
        parent_control,
        wt_jaw_def_values=jaw_weights_up,
        wt_corner_def_values=corner_weights_up
    )

    ctrls_low_r = create_controls_tweak_side(
        targets_low_r,
        parent_control,
        wt_jaw_def_values=jaw_weights_low,
        wt_corner_def_values=corner_weights_low
    )
    all_tweak_controls = [ctrl_up_top] + ctrls_up_l + ctrls_up_r + [ctrl_low_top] + ctrls_low_l + ctrls_low_r
    pick_walk.set_pick_walk(all_tweak_controls)

    tweak_ctrl_size = (0.1, 0.1, 0.1)
    tweak_ctrl_shape = "cube"
    for ctrl in [ctrl_up_top] + ctrls_up_l + ctrls_up_r:
        control_shape.apply_to_control(
            ctrl,
            tweak_ctrl_shape,
            scale=tweak_ctrl_size,
            position=(0, 0.5, 0.5)
        )
    for ctrl in [ctrl_low_top] + ctrls_low_l + ctrls_low_r:
        control_shape.apply_to_control(
            ctrl,
            tweak_ctrl_shape,
            scale=tweak_ctrl_size,
            position=(0, -0.5, 0.5)
        )
    #######################
    # sdk        
    #######################
    targets_all = \
        [target_up_top] + targets_up_l + targets_up_r + \
        [target_low_top] + targets_low_l + targets_low_r

    ctrl_sdk_up_top = control.Control.createNode(
        name=target_up_top.name() + "_sdk_ctrl",
        world_matrix=target_up_top.worldMatrix.get(),
        parent=setup_grp,
    )

    ctrls_sdk_up_l = [
        control.Control.createNode(
            name=target.name() + "_sdk_ctrl",
            world_matrix=target.worldMatrix.get(),
            parent=setup_grp,
        )
        for target in targets_up_l
    ]

    ctrls_sdk_up_r = [
        control.Control.createNode(
            name=target.name() + "_sdk_ctrl",
            world_matrix=target.worldMatrix.get(),
            parent=setup_grp,
        )
        for target in targets_up_r
    ]

    ctrl_sdk_low_top = control.Control.createNode(
        name=target_low_top.name() + "_sdk_ctrl",
        world_matrix=target_low_top.worldMatrix.get(),
        parent=setup_grp,
    )

    ctrls_sdk_low_l = [
        control.Control.createNode(
            name=target.name() + "_sdk_ctrl",
            world_matrix=target.worldMatrix.get(),
            parent=setup_grp,
        )
        for target in targets_low_l
    ]

    ctrls_sdk_low_r = [
        control.Control.createNode(
            name=target.name() + "_sdk_ctrl",
            world_matrix=target.worldMatrix.get(),
            parent=setup_grp,
        )
        for target in targets_low_r
    ]

    ctrls_sdk_up = \
            [ctrl_sdk_up_top] + ctrls_sdk_up_l + ctrls_sdk_up_r
    
    for ctrl in ctrls_sdk_up:
        control_shape.apply_to_control(
            ctrl,
            "octagon_z",
            scale=tweak_ctrl_size,
            position=(0, 0.5, 0.5),
            world_space=True,
            add_ctrl_position=True,
            sdk=True
        )


    ctrls_sdk_low = \
            [ctrl_sdk_low_top] + ctrls_sdk_low_l + ctrls_sdk_low_r

    for ctrl in ctrls_sdk_low:
        control_shape.apply_to_control(
            ctrl,
            "octagon_z",
            scale=tweak_ctrl_size,
            position=(0, -0.5, 0.5),
            world_space=True,
            add_ctrl_position=True,
            sdk=True
        )

    driver_type = sdk_settings.DriverType.ADD_ATTR_DOUBLE
    for ctrl_sdk in ctrls_sdk_up + ctrls_sdk_low:
        for attr in ("a", "i", "u", "e", "o"):
            sdk.initialize_sdk(
                ctrl_mouth_root.plug(attr),
                ctrl_sdk.dst,
                driver_type,
                driven_attr_is_translate=True,
                driven_attr_is_rotate=True,
                driven_attr_is_scale=True,
            )
    
    
    main_controls = [
        ctrl_jaw,
        ctrl_main_corner_r,
        ctrl_main_corner_l,
        ctrl_main_up_top,
        ctrl_main_low_top,
    ]
    rev = cm.O(cmds.createNode("reverse"))
    ctrl_mouth_root.editSDK.connectTo(rev.inputX)
    for ctrl_ in main_controls:
        rev.outputX.connectTo(ctrl_.visibility)

    tweak_vis_md = cm.O(cmds.createNode(
        "multiplyDivide", name=RIG_MODULE + "_tweak_visibility_md"
    ))
    tweak_vis_md.operation.set(1)
    rev.outputX.connectTo(tweak_vis_md.input1X)
    ctrl_mouth_root.tweakVisibility.connectTo(tweak_vis_md.input2X)
    for ctrl_ in all_tweak_controls:
        tweak_vis_md.outputX.connectTo(ctrl_.visibility)

    ############################################################
    ### build rig
    ############################################################
    # build controls
    dm_rot_up_top = build_ctrl_tweak_top(
        ctrl_up_top,
        ctrl_sdk_up_top,
        ctrl_jaw,
        ctrl_main_up_top,
        ctrl_mouth_root
    )

    dm_rot_up_low = build_ctrl_tweak_top(
        ctrl_low_top,
        ctrl_sdk_low_top,
        ctrl_jaw,
        ctrl_main_low_top,
        ctrl_mouth_root
    )
    
    dm_rot_up_l_ls = build_ctrls_tweak_side(
        ctrls_up_l,
        ctrls_sdk_up_l,
        ctrl_jaw,
        ctrl_main_up_top,
        ctrl_main_corner_l,
        ctrl_mouth_root
    )
    
    dm_rot_low_l_ls = build_ctrls_tweak_side(
        ctrls_low_l,
        ctrls_sdk_low_l,
        ctrl_jaw,
        ctrl_main_low_top,
        ctrl_main_corner_l,
        ctrl_mouth_root
    )

    dm_rot_up_r_ls = build_ctrls_tweak_side(
        ctrls_up_r,
        ctrls_sdk_up_r,
        ctrl_jaw,
        ctrl_main_up_top,
        ctrl_main_corner_r,
        ctrl_mouth_root
    )

    dm_rot_low_r_ls = build_ctrls_tweak_side(
        ctrls_low_r,
        ctrls_sdk_low_r,
        ctrl_jaw,
        ctrl_main_low_top,
        ctrl_main_corner_r,
        ctrl_mouth_root
    )

    # constrain top

    constrain_top_R(
        ctrl_up_top,
        target_up_top,
        parent_control,
        dm_rot_up_top
    )

    constrain_top_R(
        ctrl_low_top,
        target_low_top,
        parent_control,
        dm_rot_up_low
    )

    constrain_target_T(
        ctrl_up_top,

        target_up_top)

    constrain_target_T(
        ctrl_low_top,

        target_low_top)

    # constrain
    constrain_targets_R(
        ctrls_up_l,

        targets_up_l,
        dm_rot_up_l_ls,
        parent_control
    )

    constrain_targets_R(
        ctrls_low_l,

        targets_low_l,
        dm_rot_low_l_ls,
        parent_control
    )

    constrain_targets_R(
        ctrls_up_r,

        targets_up_r,
        dm_rot_up_r_ls,
        parent_control
    )

    constrain_targets_R(
        ctrls_low_r,

        targets_low_r,
        dm_rot_low_r_ls,
        parent_control
    )

    constrain_targets_T(ctrls_up_l, targets_up_l)
    constrain_targets_T(ctrls_low_l, targets_low_l)
    constrain_targets_T(ctrls_up_r, targets_up_r)
    constrain_targets_T(ctrls_low_r, targets_low_r)

    # constrain jaw
    constrain_jaw_S(ctrl_jaw, target_jaw, parent_control)
    constrain_jaw_R(ctrl_jaw, target_jaw)
    constrain_target_T(ctrl_jaw, target_jaw)
    
    all_tweak_jaw_ctrls_ = \
        [ctrl_jaw] + \
        [ctrl_up_top] + \
        [ctrl_low_top] + \
        ctrls_up_l + \
        ctrls_low_l + \
        ctrls_up_r + \
        ctrls_low_r
    all_tweak_jaw_ctrls = [ctrl.name() for ctrl in all_tweak_jaw_ctrls_]
    targets_all = \
        [target_jaw] + \
        [target_up_top] + \
        [target_low_top] + \
        targets_up_l + \
        targets_low_l + \
        targets_up_r + \
        targets_low_r

    # -------------------------------------------------------------------------
    # Finalize
    # -------------------------------------------------------------------------
    for target, inf in zip(targets_all, mouth_infs):
        attribute.connect_transform_SRT(target, inf)

    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)
    rig_module_utils.lock_and_hide_setup_visibility_attr(setup_grp)
    settings = face_settings.Settings()
    parent_module_target = hierarchy.find_parent_with_attr(target_jaw.name(), "rigModule")
    parent_control = settings.get_parent_control(cm.O(parent_module_target))
    settings.set_data(
        target_jaw,
        rig_module=RIG_MODULE,
        module_name=MODULE_NAME,
        controls=all_tweak_jaw_ctrls,
        parent_control=parent_control,
        target=[target.name() for target in targets_all],
        parent_target=cmds.listRelatives(inf_jaw, parent=True)[0],
        end_control=ctrl_jaw,
        control_shape_name=tweak_ctrl_shape
    )
    
    child_targets = hierarchy.find_children_with_attr(
        target_jaw.name(), "rigModule")
    if not child_targets:
        return
    rig_module_utils.update_child_rig_parent_controls(child_targets, ctrl_jaw.name())


def constrain_jaw_S(ctrl, target, target_parent):
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl.scale.connectTo(md.input1)
    target_parent.s.connectTo(md.input2)
    md.ox.connectTo(target.sx)    
    md.oy.connectTo(target.sy)
    md.oz.connectTo(target.sz)



def ctrl_root_mat_scale_inv(ctrl_root):
    compose_scale_mat_name = ctrl_root.name() + "_composeScaleMatrix_cm"
    compose_scale_mat = cm.O(cmds.createNode("composeMatrix", name=compose_scale_mat_name))
    ctrl_root.scale.connectTo(compose_scale_mat.inputScale)

    inv_scale_mat_name = ctrl_root.name() + "_inverseScaleMatrix_im"
    inv_scale_mat = cm.O(cmds.createNode("inverseMatrix", name=inv_scale_mat_name))
    compose_scale_mat.outputMatrix.connectTo(inv_scale_mat.inputMatrix)
    return inv_scale_mat


def create_control_tweak_top(
    target_top,
    ctrl_parent,
    wt_jaw_def_value
):
    ctrl = control.Control.createNode(
        name=target_top.name() + "_ctrl",
        world_matrix=target_top.worldMatrix.get(),
        parent=ctrl_parent,
    )
    ctrl.addAttr(
        ln="wtJaw",
        type="double",
        keyable=False,
        defaultValue=wt_jaw_def_value,
        category=control.NO_RESET_CATEGORY,
        minValue=0,
        maxValue=1
    )
    ctrl.wtJaw.setChannelBox(True)
    return ctrl


def create_controls_tweak_side(
    targets_side,
    ctrl_parent,
    wt_jaw_def_values: list,
    wt_corner_def_values: list,
):
    """
    targets_side は_l, _r どちらか。
    TODO: どちらか一方のみを含むことが名前から分かりにくい。
    """
    ctrls = []

    for target, wt_jaw_def_value, wt_corner_def_value in zip(
        targets_side, wt_jaw_def_values, wt_corner_def_values
    ):
        ctrl = control.Control.createNode(
            name=target.name() + "_ctrl",
            world_matrix=target.worldMatrix.get(),
            parent=ctrl_parent,
        )
        ctrls.append(ctrl)

        ctrl.addAttr(
            ln="wtJaw",
            type="double",
            keyable=False,
            defaultValue=wt_jaw_def_value,
            category=control.NO_RESET_CATEGORY,
            minValue=0,
            maxValue=1
        )
        ctrl.wtJaw.setChannelBox(True)
        ctrl.addAttr(
            ln="wtCorner",
            type="double",
            keyable=False,
            defaultValue=wt_corner_def_value,
            category=control.NO_RESET_CATEGORY,
            minValue=0,
            maxValue=1
        )
        ctrl.wtCorner.setChannelBox(True)

    return ctrls


def _lerp_matrix_top_and_corner(ctrl_tweak, ctrl_main_top, ctrl_main_corner):
    mm_main_top_name = ctrl_tweak.name() + "_mainTop_mm"
    mm_main_top = _get_matrix(ctrl_tweak, ctrl_main_top, mm_main_top_name)

    mm_main_corner_name = ctrl_tweak.name() + "_mainCorner_mm"
    mm_main_corner = _get_matrix(ctrl_tweak, ctrl_main_corner, mm_main_corner_name)

    lerp_mat_top_corner = cm.O(cmds.createNode("math_LerpMatrix", name=ctrl_tweak.name() + "_lerpMatTopCorner_lm"))
    mm_main_top.matrixSum.connectTo(lerp_mat_top_corner.input1)
    mm_main_corner.matrixSum.connectTo(lerp_mat_top_corner.input2)
    ctrl_tweak.wtCorner.connectTo(lerp_mat_top_corner.alpha)
    return lerp_mat_top_corner


def _lerp_matrix_identity_and_jaw(ctrl_tweak, ctrl_jaw):
    # TODO: fixLip=True 時のjaw_ctrl をスケールした際の挙動
    mm_jaw_name = ctrl_tweak.name() + "_jaw_mm"
    mm_jaw = _get_matrix(ctrl_tweak, ctrl_jaw, mm_jaw_name)
    lerp_mat_jaw = cm.O(cmds.createNode("math_LerpMatrix", name=ctrl_tweak.name() + "_lerpMatJaw_lm"))
    mm_jaw.matrixSum.connectTo(lerp_mat_jaw.input2)

    weight_jaw_fix_lip = cm.O(cmds.createNode("mue_if"))
    ctrl_jaw.fixLip.connectTo(weight_jaw_fix_lip.condition)
    weight_jaw_fix_lip.inputA.set(0.5)
    ctrl_tweak.wtJaw.connectTo(weight_jaw_fix_lip.inputB)
    weight_jaw_fix_lip.output.connectTo(lerp_mat_jaw.alpha)
    return lerp_mat_jaw


def _lerp_matrix_identity_and_jaw_Rot(ctrl_tweak, ctrl_jaw):
    mm_jaw_name = ctrl_tweak.name() + "_jaw_R_mm"
    mm_jaw = _get_matrix_R(ctrl_tweak, ctrl_jaw, mm_jaw_name)
    lerp_mat_jaw = cm.O(cmds.createNode("math_LerpMatrix", name=ctrl_tweak.name() + "_lerpMatJaw_R_lm"))
    mm_jaw.matrixSum.connectTo(lerp_mat_jaw.input2)

    weight_jaw_fix_lip = cm.O(cmds.createNode("mue_if"))
    ctrl_jaw.fixLip.connectTo(weight_jaw_fix_lip.condition)
    weight_jaw_fix_lip.inputA.set(0.5)
    ctrl_tweak.wtJaw.connectTo(weight_jaw_fix_lip.inputB)
    weight_jaw_fix_lip.output.connectTo(lerp_mat_jaw.alpha)
    return lerp_mat_jaw



def build_ctrl_tweak_top(
    ctrl_tweak_top,
    ctrl_sdk_top,
    ctrl_jaw,
    ctrl_main_top,
    ctrl_mouth_root,
):
    sdk_matrix = _get_sdk_local_matrix(ctrl_sdk_top)

    mm_root_tweak = cm.O(
        cmds.createNode("multMatrix")
    )

    mm_root_tweak.matrixIn[0].set(
        matrix.offset_matrix(
            ctrl_tweak_top.dst,
            ctrl_mouth_root,
        )
    )

    ctrl_mouth_root.matrixSum.connectTo(
        mm_root_tweak.matrixIn[1]
    )
    ctrl_tweak_top.offset.inverseMatrix.connectTo(
        mm_root_tweak.matrixIn[2]
    )
    mm_main_top = _get_matrix(
        ctrl_tweak_top,
        ctrl_main_top,
        ctrl_tweak_top.name() + "_mainTop_mm",
    )
    # -----------------------------------------------------------------
    # Translation
    # -----------------------------------------------------------------
    lerp_mat_jaw = _lerp_matrix_identity_and_jaw(
        ctrl_tweak_top,
        ctrl_jaw,
    )

    mm_result = cm.O(
        cmds.createNode(
            "multMatrix",
            name=ctrl_tweak_top.name() + "_result_mm",
        )
    )

    sdk_matrix.connectTo(mm_result.matrixIn[0])
    lerp_mat_jaw.output.connectTo(mm_result.matrixIn[1])
    mm_main_top.matrixSum.connectTo(mm_result.matrixIn[2])
    mm_root_tweak.matrixSum.connectTo(mm_result.matrixIn[3])

    dm_result = cm.O(
        cmds.createNode(
            "decomposeMatrix",
            name=ctrl_tweak_top.name() + "_result_dm",
        )
    )

    mm_result.matrixSum.connectTo(dm_result.inputMatrix)

    dm_result.otx.connectTo(ctrl_tweak_top.dst.tx)
    dm_result.oty.connectTo(ctrl_tweak_top.dst.ty)
    dm_result.otz.connectTo(ctrl_tweak_top.dst.tz)

    # -----------------------------------------------------------------
    # Rotation / Scale
    # -----------------------------------------------------------------
    lerp_mat_jaw = _lerp_matrix_identity_and_jaw_Rot(
        ctrl_tweak_top,
        ctrl_jaw,
    )

    # SDKを含まない補間結果
    mm_base = cm.O(
        cmds.createNode(
            "multMatrix",
            name=ctrl_tweak_top.name() + "_baseRS_mm",
        )
    )

    lerp_mat_jaw.output.connectTo(mm_base.matrixIn[0])
    mm_main_top.matrixSum.connectTo(mm_base.matrixIn[1])
    mm_root_tweak.matrixSum.connectTo(mm_base.matrixIn[2])

    # SDKと補間結果を合成
    result_matrix = _compose_sdk_rs_matrix(
        ctrl_tweak_top,
        sdk_matrix,
        mm_base.matrixSum,
    )

    dm_result = cm.O(
        cmds.createNode(
            "decomposeMatrix",
            name=ctrl_tweak_top.name() + "_result_R_dm",
        )
    )

    result_matrix.connectTo(dm_result.inputMatrix)

    dm_result.orx.connectTo(ctrl_tweak_top.dst.rx)
    dm_result.ory.connectTo(ctrl_tweak_top.dst.ry)
    dm_result.orz.connectTo(ctrl_tweak_top.dst.rz)

    return dm_result


def build_ctrls_tweak_side(
    ctrls_side,
    ctrls_sdk_side,
    ctrl_jaw,
    ctrl_main_top,
    ctrl_main_corner,
    ctrl_mouth_root,
):
    dm_ls = []

    for ctrl_tweak, ctrl_sdk in zip(
        ctrls_side,
        ctrls_sdk_side,
    ):
        sdk_matrix = _get_sdk_local_matrix(ctrl_sdk)

        mm_root_tweak = cm.O(
            cmds.createNode("multMatrix")
        )

        mm_root_tweak.matrixIn[0].set(
            matrix.offset_matrix(
                ctrl_tweak.dst,
                ctrl_mouth_root,
            )
        )

        ctrl_mouth_root.matrixSum.connectTo(
            mm_root_tweak.matrixIn[1]
        )
        ctrl_tweak.offset.inverseMatrix.connectTo(
            mm_root_tweak.matrixIn[2]
        )

        lerp_mat_top_corner = _lerp_matrix_top_and_corner(
            ctrl_tweak,
            ctrl_main_top,
            ctrl_main_corner,
        )

        # -------------------------------------------------------------
        # Translation
        # -------------------------------------------------------------
        lerp_mat_jaw = _lerp_matrix_identity_and_jaw(
            ctrl_tweak,
            ctrl_jaw,
        )

        mm_result = cm.O(
            cmds.createNode(
                "multMatrix",
                name=ctrl_tweak.name() + "_result_mm",
            )
        )

        sdk_matrix.connectTo(mm_result.matrixIn[0])
        lerp_mat_jaw.output.connectTo(mm_result.matrixIn[1])
        lerp_mat_top_corner.output.connectTo(mm_result.matrixIn[2])
        mm_root_tweak.matrixSum.connectTo(mm_result.matrixIn[3])

        dm_result = cm.O(
            cmds.createNode(
                "decomposeMatrix",
                name=ctrl_tweak.name() + "_result_dm",
            )
        )

        mm_result.matrixSum.connectTo(dm_result.inputMatrix)

        dm_result.otx.connectTo(ctrl_tweak.dst.tx)
        dm_result.oty.connectTo(ctrl_tweak.dst.ty)
        dm_result.otz.connectTo(ctrl_tweak.dst.tz)

        # -------------------------------------------------------------
        # Rotation / Scale
        # -------------------------------------------------------------
        lerp_mat_jaw = _lerp_matrix_identity_and_jaw_Rot(
            ctrl_tweak,
            ctrl_jaw,
        )

        # SDKを含まない補間結果
        mm_base = cm.O(
            cmds.createNode(
                "multMatrix",
                name=ctrl_tweak.name() + "_baseRS_mm",
            )
        )

        lerp_mat_jaw.output.connectTo(
            mm_base.matrixIn[0]
        )

        lerp_mat_top_corner.output.connectTo(
            mm_base.matrixIn[1]
        )

        mm_root_tweak.matrixSum.connectTo(
            mm_base.matrixIn[2]
        )

        # SDKと補間結果を合成
        result_matrix = _compose_sdk_rs_matrix(
            ctrl_tweak,
            sdk_matrix,
            mm_base.matrixSum,
        )

        dm_result = cm.O(
            cmds.createNode(
                "decomposeMatrix",
                name=ctrl_tweak.name() + "_result_R_dm",
            )
        )

        result_matrix.connectTo(dm_result.inputMatrix)

        dm_result.orx.connectTo(ctrl_tweak.dst.rx)
        dm_result.ory.connectTo(ctrl_tweak.dst.ry)
        dm_result.orz.connectTo(ctrl_tweak.dst.rz)

        dm_ls.append(dm_result)

    return dm_ls
        

def _get_relative_matrix(child, parent):
    return om.MMatrix(child.worldMatrix.get()) * om.MMatrix(parent.worldInverseMatrix.get())


def _get_matrix(tweak_ctrl, main_ctrl, mm_name):
    # tweak and top
    offset_mat = _get_relative_matrix(tweak_ctrl.dst, main_ctrl)
    mm_main = cm.O(cmds.createNode("multMatrix", name=mm_name))
    mm_main.matrixIn[0].set(offset_mat)
    main_ctrl.matrixSum.connectTo(mm_main.matrixIn[1])
    tweak_ctrl.offset.inverseMatrix.connectTo(mm_main.matrixIn[2])
    return mm_main


def _get_matrix_R(tweak_ctrl, main_ctrl, mm_name):
    # tweak and top
    offset_mat = _get_relative_matrix(tweak_ctrl.dst, main_ctrl)
    mm_main = cm.O(cmds.createNode("multMatrix", name=mm_name))
    mm_main.matrixIn[0].set(offset_mat)

    # TODO: 何回も同じpickMatrix を作っている
    pm = cm.O(cmds.createNode("pickMatrix", name=mm_name))
    main_ctrl.matrixSum.connectTo(pm.inputMatrix)
    pm.useScale.set(0)

    pm.outputMatrix.connectTo(mm_main.matrixIn[1])
    tweak_ctrl.offset.inverseMatrix.connectTo(mm_main.matrixIn[2])
    return mm_main


def constrain_jaw_R(ctrl, target):
    mm = cm.O(cmds.createNode("multMatrix", name=ctrl.name() + "_constrainR_mm"))
    ctrl.matrixSum.connectTo(mm.matrixIn[0])


    target_jo_inv = cm.E(target.jointOrient.get()).asM().inverse()
    mm.matrixIn[2].set(target_jo_inv)
    dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainR_dm"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target.rx)
    dm.ory.connectTo(target.ry)
    dm.orz.connectTo(target.rz)


def constrain_top_R(ctrl, target, parent_target, dm_rot):
    cm_scale = cm.O(cmds.createNode("composeMatrix"))
    dm_rot.outputScale.connectTo(cm_scale.inputScale)
    mm = cm.O(cmds.createNode("multMatrix"))
    cm_scale.outputMatrix.connectTo(mm.matrixIn[0])
    ctrl.matrixSum.connectTo(mm.matrixIn[1])


    target_jo_inv = cm.E(target.jointOrient.get()).asM().inverse()
    mm.matrixIn[2].set(target_jo_inv)
    dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainR_dm"))
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.orx.connectTo(target.rx)
    dm.ory.connectTo(target.ry)
    dm.orz.connectTo(target.rz)
    
    md_parent = cm.O(cmds.createNode("multiplyDivide", name=ctrl.name() + "_multiplyScaleParent_md"))
    dm.outputScale.connectTo(md_parent.input1)
    parent_target.s.connectTo(md_parent.input2)

    md_parent.ox.connectTo(target.sx)
    md_parent.oy.connectTo(target.sy)
    md_parent.oz.connectTo(target.sz)


def constrain_targets_R(controls, targets, dm_rot_ls, parent_target):
    for ctrl, target, dm_rot in zip(controls, targets, dm_rot_ls):
        cm_scale = cm.O(cmds.createNode("composeMatrix"))
        dm_rot.outputScale.connectTo(cm_scale.inputScale)
        mm = cm.O(cmds.createNode("multMatrix", name=ctrl.name() + "_constrainR_mm"))
        cm_scale.outputMatrix.connectTo(mm.matrixIn[0])
        ctrl.matrixSum.connectTo(mm.matrixIn[1])


        target_jo_inv = cm.E(target.jointOrient.get()).asM().inverse()
        mm.matrixIn[2].set(target_jo_inv)
        dm = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainR_dm"))
        mm.matrixSum.connectTo(dm.inputMatrix)

        dm.orx.connectTo(target.rx)
        dm.ory.connectTo(target.ry)
        dm.orz.connectTo(target.rz)

        md = cm.O(cmds.createNode("multiplyDivide"))
        dm.os.connectTo(md.input1)
        
        parent_target.s.connectTo(md.input2)

        md.ox.connectTo(target.sx)
        md.oy.connectTo(target.sy)
        md.oz.connectTo(target.sz)


def constrain_target_T(ctrl, target):



    dm_t = cm.O(cmds.createNode("decomposeMatrix", name=ctrl.name() + "_constrainT_dm"))
    ctrl.matrixSum.connectTo(dm_t.inputMatrix)
    dm_t.otx.connectTo(target.tx)
    dm_t.oty.connectTo(target.ty)
    dm_t.otz.connectTo(target.tz)
    cmds.addAttr(dm_t, ln='MUE_Module_Mouth', at='message', hidden=True)


def constrain_targets_T(controls, targets):
    for ctrl, target in zip(controls, targets):
        constrain_target_T(ctrl, target)


def copy_weight_values_from_l_to_r(ctrls_tweak_l, naming):
    for ctrl_l in ctrls_tweak_l:
        ctrl_r = cm.O(naming.replace_left_to_right(ctrl_l.target.name()))
        ctrl_r.wtJaw.set(ctrl_l.wtJaw.get())
        ctrl_r.wtCorner.set(ctrl_l.wtCorner.get())


def set_weight_jaw_complement_value_to_low(ctrls_tweak_up):
    for ctrl_up in ctrls_tweak_up:
        ctrl_low = cm.O(ctrl_up.name().replace("_up", "_low"))
        ctrl_low.wtJaw.set(1 - ctrl_up.wtJaw.get())


def calc_root_ctrl_pos(pos_main_l, pos_main_r):
    mx = (pos_main_l[0] + pos_main_r[0]) * 0.5
    my = (pos_main_l[1] + pos_main_r[1]) * 0.5
    mz = (pos_main_l[2] + pos_main_r[2]) * 0.5
    return cm.Vector(mx, my, mz)


def calc_main_side_ctrl_pos(up, low, side = "Left" or "Right"):
    up_pos = cmds.xform(up, q=True, ws=True, t=True)
    low_pos = cmds.xform(low, q=True, ws=True, t=True)
    vx = low_pos[0] - up_pos[0]
    vy = low_pos[1] - up_pos[1]
    length = math.sqrt(vx * vx + vy * vy)
    if math.isclose(length, 0):
        return cm.Vector(up_pos)
    mx = (up_pos[0] + low_pos[0]) * 0.5
    my = (up_pos[1] + low_pos[1]) * 0.5
    nx = -vy / length
    ny =  vx / length
    h = length * math.sqrt(3) * 0.5
    c1 = (
        mx + nx * h,
        my + ny * h,
        up_pos[2]
    )
    c2 = (
        mx - nx * h,
        my - ny * h,
        up_pos[2]
    )
    if side == "Left":
        return cm.Vector(c1)
    elif side == "Right":
        return cm.Vector(c2)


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


def _compose_sdk_rs_matrix(
    ctrl,
    sdk_matrix,
    base_matrix,
):
    """SDKの回転に対する非均一スケールの影響を防ぐ。"""

    # Base Scale
    pm_scale = cm.O(
        cmds.createNode(
            "pickMatrix",
            name=ctrl.name() + "_baseScale_pm",
        )
    )
    base_matrix.connectTo(pm_scale.inputMatrix)

    pm_scale.useTranslate.set(False)
    pm_scale.useRotate.set(False)
    pm_scale.useScale.set(True)
    pm_scale.useShear.set(False)

    # Base Rotation
    pm_rot = cm.O(
        cmds.createNode(
            "pickMatrix",
            name=ctrl.name() + "_baseRotate_pm",
        )
    )
    base_matrix.connectTo(pm_rot.inputMatrix)

    pm_rot.useTranslate.set(False)
    pm_rot.useRotate.set(True)
    pm_rot.useScale.set(False)
    pm_rot.useShear.set(False)

    # SDK Scale / Rotation
    pm_sdk = cm.O(
        cmds.createNode(
            "pickMatrix",
            name=ctrl.name() + "_sdkRS_pm",
        )
    )
    sdk_matrix.connectTo(pm_sdk.inputMatrix)

    pm_sdk.useTranslate.set(False)
    pm_sdk.useRotate.set(True)
    pm_sdk.useScale.set(True)
    pm_sdk.useShear.set(False)

    # S_base * S_sdk * R_sdk * R_base
    mm = cm.O(
        cmds.createNode(
            "multMatrix",
            name=ctrl.name() + "_resultRS_mm",
        )
    )

    pm_scale.outputMatrix.connectTo(mm.matrixIn[0])
    pm_sdk.outputMatrix.connectTo(mm.matrixIn[1])
    pm_rot.outputMatrix.connectTo(mm.matrixIn[2])

    return mm.matrixSum
