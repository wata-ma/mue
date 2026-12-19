"""Two-stage IK with Auto Deform for arm, legfoot and legrevfoot."""
from maya import cmds

from ..dependencies import cymel as cm
from . import auto_deform, switchStretchyLockIkTwoBone


def build(
    base_ik,
    base_root_rotate,
    target_root,
    fk_target_root,
    ik_target_root,
    ik_target_mid,
    ctrl_ik_root,
    ctrl_ik_mid,
    ctrl_ik_eff,
    ctrl_ik_pv,
    switch_attr,
    parent,
    driver_axis,
):
    """Build the SDK driver and corrected IK after the IK/FK switch.

    Base IK must already have Stretch / PV Lock and root/mid rotation
    connections. All IK position inputs and the SDK offset must be in
    the same parent coordinate system. Call once per limb.

    Returns:
        SDK control (the caller sets its shape and visibility).
    """
    driver = _create_auto_deform_driver(
        target_root=target_root,
        fk_target_root=fk_target_root,
        base_root_rotate=base_root_rotate,
        switch_attr=switch_attr,
        parent=parent,
    )
    sdk_ctrl, offset_attr = auto_deform.build_with_offset(
        target=target_root,
        driver_axis=driver_axis,
        driver_node=driver,
        base_ik_translate=base_ik.translateRoot.source(),
    )
    _create_corrected_ik(
        base_ik=base_ik,
        offset_attr=offset_attr,
        target_root=ik_target_root,
        target_mid=ik_target_mid,
        ctrl_ik_root=ctrl_ik_root,
        ctrl_ik_mid=ctrl_ik_mid,
        ctrl_ik_eff=ctrl_ik_eff,
        ctrl_ik_pv=ctrl_ik_pv,
    )
    return sdk_ctrl


def _create_auto_deform_driver(
    target_root,
    fk_target_root,
    base_root_rotate,
    switch_attr,
    parent,
):
    """
    Auto DeformのSDKドライバーを作成する。
    IK:
        補正前のIK Solverの回転。
    FK:
        FK Root Jointの回転。
    最終的なRoot Jointの回転を使用すると、
    IK Solverとの間でサイクルが発生するため、
    補正前の回転を独立したノードに保持する。
    """
    choice = cm.O(
        cmds.createNode(
            "mue_choiceTransform",
            name=(
                target_root.name()
                + "_baseRotateChoice"
            ),
        )
    )
    switch_attr.connectTo(
        choice.selector
    )
    base_root_rotate.connectTo(
        choice.rotate[0]
    )
    fk_target_root.r.connectTo(
        choice.rotate[1]
    )
    driver = cm.O(
        cmds.createNode(
            "transform",
            name=(
                target_root.name()
                + "_autoDeformDriver"
            ),
            parent=parent.name(),
        )
    )
    choice.outRotate.connectTo(
        driver.r
    )
    return driver


def _create_corrected_ik(
    base_ik,
    offset_attr,
    target_root,
    target_mid,
    ctrl_ik_root,
    ctrl_ik_mid,
    ctrl_ik_eff,
    ctrl_ik_pv,
):
    """
    Auto Deformによる位置補正を考慮した
    IK Solverを作成する。
    補正前のIK SolverはSDKドライバーとして残し、
    補正後のIK Solverの出力をIK Jointに接続する。
    """
    # -------------------------------------------------------------------------
    # Corrected Root Position
    # -------------------------------------------------------------------------
    base_translate = base_ik.translateRoot.source()
    add_vector = cm.O(
        cmds.createNode(
            "math_AddVector",
            name=target_root.name() + "_addAutoDeform",
        )
    )
    base_translate.connectTo(add_vector.input1)
    offset_attr.connectTo(add_vector.input2)
    corrected_root_translate = add_vector.output
    # -------------------------------------------------------------------------
    # Corrected IK Solver
    # -------------------------------------------------------------------------
    corrected_ik = cm.O(
        cmds.createNode(
            "mue_ikTwoBone",
            name=target_root.name() + "_correctedIK",
        )
    )
    corrected_ik.primaryAxis.set(
        base_ik.primaryAxis.get()
    )
    corrected_ik.secondaryAxis.set(
        base_ik.secondaryAxis.get()
    )
    corrected_root_translate.connectTo(
        corrected_ik.translateRoot
    )
    # EffectorとPole VectorはBase IKと共有する。
    for attr in (
        "translateEff",
        "translatePv",
    ):
        base_ik.plug(attr).source().connectTo(
            corrected_ik.plug(attr)
        )
    # -------------------------------------------------------------------------
    # Corrected Stretch / PV Lock
    # -------------------------------------------------------------------------
    _connect_corrected_stretch(
        base_ik=base_ik,
        corrected_ik=corrected_ik,
        corrected_root_translate=corrected_root_translate,
        target_root=target_root,
        target_mid=target_mid,
        ctrl_ik_root=ctrl_ik_root,
        ctrl_ik_mid=ctrl_ik_mid,
        ctrl_ik_eff=ctrl_ik_eff,
        ctrl_ik_pv=ctrl_ik_pv,
    )
    # -------------------------------------------------------------------------
    # Root Translation
    # -------------------------------------------------------------------------
    for axis in "XYZ":
        add_vector.plug("output" + axis).connectTo(
            target_root.plug("translate" + axis),
            force=True,
        )
    # -------------------------------------------------------------------------
    # Root / Mid Rotation
    # -------------------------------------------------------------------------
    for rotate_attr, target in (
        (corrected_ik.rotateRoot, target_root),
        (corrected_ik.rotateMid, target_mid),
    ):
        mm = multiply_ik_rot_mat_and_target_jo_inv_mat(
            rotate_attr,
            target,
        )
        dm = cm.O(
            cmds.createNode("decomposeMatrix")
        )
        mm.matrixSum.connectTo(dm.inputMatrix)
        for axis in "XYZ":
            dm.plug("outputRotate" + axis).connectTo(
                target.plug("rotate" + axis),
                force=True,
            )
    return corrected_ik


def _connect_corrected_stretch(
    base_ik,
    corrected_ik,
    corrected_root_translate,
    target_root,
    target_mid,
    ctrl_ik_root,
    ctrl_ik_mid,
    ctrl_ik_eff,
    ctrl_ik_pv,
):
    """
    補正前と補正後のStretch・PV Lock計算を分離する。
    Base IK:
        補正前のRoot Positionから計算したボーン長。
    Corrected IK:
        補正後のRoot Positionから計算したボーン長。
    """
    # -------------------------------------------------------------------------
    # Base Stretch / PV Lock
    # -------------------------------------------------------------------------
    base_scale_up = target_root.sx.source()
    base_scale_low = target_mid.sx.source()
    base_len_up = base_ik.lengthUp.source().node()
    base_len_low = base_ik.lengthLow.source().node()
    default_up_length = base_len_up.input2.get()
    default_low_length = base_len_low.input2.get()
    default_full_length = (
        default_up_length + default_low_length
    )
    # Base IKのボーン長を最終的なJoint Scaleから分離する。
    # Corrected StretchからBase IKへのサイクルを防ぐ。
    base_scale_up.connectTo(
        base_len_up.input1,
        force=True,
    )
    base_scale_low.connectTo(
        base_len_low.input1,
        force=True,
    )
    # -------------------------------------------------------------------------
    # IK Positions
    # -------------------------------------------------------------------------
    eff_translate = base_ik.translateEff.source()
    pv_translate = base_ik.translatePv.source()
    # -------------------------------------------------------------------------
    # Corrected Distances
    # -------------------------------------------------------------------------
    # Root -> Effector
    dist_root_to_eff = _create_distance_between(
        corrected_root_translate,
        eff_translate,
        name=target_root.name() + "_correctedRootToEff",
    )
    # Root -> Pole Vector
    dist_root_to_pv = _create_distance_between(
        corrected_root_translate,
        pv_translate,
        name=target_root.name() + "_correctedRootToPv",
    )
    # Pole Vector -> Effector
    dist_pv_to_eff = _create_distance_between(
        pv_translate,
        eff_translate,
        name=target_root.name() + "_pvToEff",
    )
    # -------------------------------------------------------------------------
    # Corrected Auto Stretch
    # -------------------------------------------------------------------------
    stretch_up, stretch_low = (
        switchStretchyLockIkTwoBone.compute_stretchy_value(
            ctrl_ik_eff.stretch,
            ctrl_ik_root.stretchUp,
            ctrl_ik_mid.stretchLow,
            dist_root_to_eff,
            default_full_length,
        )
    )
    # -------------------------------------------------------------------------
    # Corrected PV Lock
    # -------------------------------------------------------------------------
    corrected_scale_up, corrected_scale_low = (
        switchStretchyLockIkTwoBone.compute_lock_value(
            stretch_up,
            stretch_low,
            ctrl_ik_pv.plug("lock"),
            dist_root_to_pv,
            dist_pv_to_eff,
            default_up_length,
            default_low_length,
        )
    )
    # -------------------------------------------------------------------------
    # Corrected Bone Length
    # -------------------------------------------------------------------------
    len_up = cm.O(
        cmds.createNode(
            "math_Multiply",
            name=target_root.name() + "_correctedLength",
        )
    )
    corrected_scale_up.connectTo(len_up.input1)
    len_up.input2.set(default_up_length)
    len_up.output.connectTo(corrected_ik.lengthUp)
    len_low = cm.O(
        cmds.createNode(
            "math_Multiply",
            name=target_mid.name() + "_correctedLength",
        )
    )
    corrected_scale_low.connectTo(len_low.input1)
    len_low.input2.set(default_low_length)
    len_low.output.connectTo(corrected_ik.lengthLow)
    # -------------------------------------------------------------------------
    # Final Joint Scale
    # -------------------------------------------------------------------------
    corrected_scale_up.connectTo(
        target_root.sx,
        force=True,
    )
    corrected_scale_low.connectTo(
        target_mid.sx,
        force=True,
    )


def _create_distance_between(
    point1,
    point2,
    name,
):
    """
    2つの位置Plug間の距離を計算する。
    両方の位置は同一座標系であること。
    """
    distance = cm.O(
        cmds.createNode(
            "distanceBetween",
            name=name,
            skipSelect=True,
        )
    )
    point1.connectTo(distance.point1)
    point2.connectTo(distance.point2)
    return distance


def multiply_ik_rot_mat_and_target_jo_inv_mat(
    ik_rot_attr,
    target,
):
    cm_root = cm.O(
        cmds.createNode("composeMatrix")
    )
    ik_rot_attr.connectTo(
        cm_root.inputRotate
    )
    mm_root = cm.O(
        cmds.createNode("multMatrix")
    )
    cm_root.outputMatrix.connectTo(
        mm_root.matrixIn[0]
    )
    mm_root.matrixIn[1].set(
        get_joint_orient_inverse_matrix(
            target
        )
    )
    return mm_root


def get_joint_orient_inverse_matrix(target):
    return cm.E(
        target.jointOrient.get()
    ).asM().inverse()
