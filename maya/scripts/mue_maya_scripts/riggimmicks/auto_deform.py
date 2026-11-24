import maya.cmds as cmds

from ..dependencies import cymel as cm
from ..constants import XYZ
from .. import control
from ..rigutils.sdk import main as sdk
from ..rigutils.sdk import settings as sdk_settings


def build(
    target,
    driver_axis=XYZ.Y,
):
    """回転に応じてジョイントの位置を補正するSDKを作成する。"""
    ctrl, _ = build_with_offset(
        target=target,
        driver_axis=driver_axis,
    )
    return ctrl


def build_with_offset(
    target,
    driver_axis=XYZ.Y,
    driver_node=None,
    base_ik_translate=None,
):
    """
    Auto Deformを構築し、コントローラと移動補正量を返す。

    Args:
        target: 補正対象のジョイント。
        driver_axis: SDKのドライバー軸。
        driver_node: 補正前の回転を保持するノード。
            Noneの場合はtargetを使用する。
        base_ik_translate: 補正前のIK RootのTranslate Plug。
            移動補正の二重適用を避けるために必要に応じて指定する。

    Returns:
        tuple: SDK Control, Enabled Translate Offset Plug
    """
    target = cm.O(target)
    parent = cm.O(cmds.listRelatives(target, parent=True)[0])
    choice = _get_choice_transform(target)

    if base_ik_translate is not None:
        base_ik_translate.connectTo(choice.translate[0], force=True)

    ctrl = _create_control(target, parent)

    if driver_node is None:
        driver_node = target
        _connect_rotation(choice, ctrl.dst)
    else:
        driver_node = cm.O(driver_node)
        driver_node.r.connectTo(ctrl.dst.r)

    sdk.build(
        driver_node,
        ctrl.dst,
        sdk_settings.DriverType.THREE_AXIS_ROT,
        driver_axis,
        XYZ.X,
        s=False,
        r=False,
        t=True,
    )

    offset_attr = _get_translate_offset(ctrl)
    enabled_offset_attr = _connect_translate(choice, offset_attr, target)

    return ctrl, enabled_offset_attr


def _get_choice_transform(target):
    nodes = cmds.listConnections(
        target.tx.name(),
        source=True,
        destination=False,
        skipConversionNodes=True,
        type="mue_choiceTransform",
    ) or []

    if not nodes:
        raise RuntimeError(
            f"Choice transform was not found: {target.name()}"
        )

    return cm.O(nodes[0])


def _create_control(target, parent):
    ctrl = control.Control.createNode(
        name=target.name() + "_sdk_ctrl",
        world_matrix=cm.Matrix(target.worldMatrix.get()),
        parent=parent,
    )

    # Translation専用コントローラ
    for attr in ("rx", "ry", "rz", "sx", "sy", "sz"):
        cmds.setAttr(
            ctrl.plug(attr).name(),
            lock=True,
            keyable=False,
        )

    return ctrl


def _connect_rotation(choice, dst):
    for axis in "XYZ":
        choice.plug("outRotate" + axis).connectTo(
            dst.plug("rotate" + axis)
        )


def _get_translate_offset(ctrl):
    # Control Matrix * Destination Matrix
    mm = cm.O(cmds.createNode("multMatrix"))
    ctrl.matrix.connectTo(mm.matrixIn[0])
    ctrl.dst.matrix.connectTo(mm.matrixIn[1])

    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.matrixSum.connectTo(dm.inputMatrix)

    # Offsetの実際の回転を使って親座標系に変換する。
    # Maya jointの回転部分は RotateAxis * Rotate * JointOrient。
    # ScaleやTranslationは従来どおり補正ベクトルに含めない。
    offset_rotation = _get_offset_rotation_matrix(ctrl.offset)

    vp = cm.O(cmds.createNode("vectorProduct"))
    vp.operation.set(3)
    vp.normalizeOutput.set(False)
    dm.outputTranslate.connectTo(vp.input1)
    offset_rotation.connectTo(vp.matrix)

    return vp.output


def _get_offset_rotation_matrix(offset):
    """Offset jointの回転成分のみを合成する。

    SDK ControlのOffsetをミラーするとrotateが変化する場合がある。
    jointOrientだけでなくrotateとrotateAxisも反映する。
    """
    ra_cm = cm.O(cmds.createNode("composeMatrix"))
    offset.rotateAxis.connectTo(ra_cm.inputRotate)

    r_cm = cm.O(cmds.createNode("composeMatrix"))
    offset.r.connectTo(r_cm.inputRotate)
    offset.ro.connectTo(r_cm.inputRotateOrder)

    jo_cm = cm.O(cmds.createNode("composeMatrix"))
    offset.jointOrient.connectTo(jo_cm.inputRotate)

    mm = cm.O(cmds.createNode(
        "multMatrix",
        name=offset.name() + "_rotationMatrix",
    ))
    ra_cm.outputMatrix.connectTo(mm.matrixIn[0])
    r_cm.outputMatrix.connectTo(mm.matrixIn[1])
    jo_cm.outputMatrix.connectTo(mm.matrixIn[2])

    return mm.matrixSum


def _connect_translate(choice, offset_attr, target):
    attr_name = "autoDeformEnabled"

    target.addAttr(
        longName=attr_name,
        type="bool",
        defaultValue=True,
        keyable=False,
    )

    enabled_attr = target.plug(attr_name)

    # Enable / Disable Auto Deform
    choice_deform = cm.O(cmds.createNode(
        "mue_choiceTransform",
        name=target.name() + "_autoDeformChoice",
    ))
    enabled_attr.connectTo(choice_deform.selector)
    choice_deform.translate[0].set((0, 0, 0))
    offset_attr.connectTo(choice_deform.translate[1])

    # IK/FK Translate + Auto Deform
    add_vector = cm.O(cmds.createNode(
        "math_AddVector",
        name=target.name() + "_addSdkTranslate",
    ))
    choice.outTranslate.connectTo(add_vector.input1)
    choice_deform.outTranslate.connectTo(add_vector.input2)

    for axis in "XYZ":
        add_vector.plug("output" + axis).connectTo(
            target.plug("translate" + axis),
            force=True,
        )

    return choice_deform.outTranslate
