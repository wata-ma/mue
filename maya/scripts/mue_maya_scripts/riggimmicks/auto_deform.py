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
    """
    股関節のデフォームは、補助骨だけできれいにするのは難しかったから、

    回転しつつ移動できるSet Driven Keyシステムを作った。

    今のところlegfoot / legrevfoot / armのroot_targetでしか使えない。

    Args:
        target (_cm.O_): _description_
        driver_axis (_constants.XYZ_, optional): _description_. Defaults to XYZ.Y.

    """
    target = cm.O(target)
    parent = cm.O(cmds.listRelatives(target, parent=True)[0])

    choice = _get_choice_transform(target)

    ctrl = _create_control(target, parent)

    _connect_rotation(choice, ctrl.dst)

    sdk.build(
        target,
        ctrl.dst,
        sdk_settings.DriverType.THREE_AXIS_ROT,
        driver_axis,
        XYZ.X,
        s=False,
        r=False,
        t=True
    )[0]

    offset_attr = _get_translate_offset(ctrl)

    _connect_translate(choice, offset_attr, target)
    return ctrl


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

    # Translationの抽出
    dm = cm.O(cmds.createNode("decomposeMatrix"))

    mm.matrixSum.connectTo(dm.inputMatrix)

    # 初期ローカル軸から親座標系への変換
    jo_cm = cm.O(cmds.createNode("composeMatrix"))

    ctrl.offset.jointOrient.connectTo(
        jo_cm.inputRotate
    )

    vp = cm.O(cmds.createNode("vectorProduct"))

    vp.operation.set(3)
    vp.normalizeOutput.set(False)

    dm.outputTranslate.connectTo(vp.input1)
    jo_cm.outputMatrix.connectTo(vp.matrix)

    return vp.output


def _connect_translate(choice, offset_attr, target):
    attr_name = "autoDeformEnabled"

    target.addAttr(
        longName=attr_name,
        type="bool",
        defaultValue=True,
        keyable=False,
    )

    enabled_attr = target.plug(attr_name)

    # Enable / Disable auto deform
    choice_deform = cm.O(
        cmds.createNode("mue_choiceTransform")
    )

    enabled_attr.connectTo(choice_deform.selector)

    choice_deform.translate[0].set((0, 0, 0))

    offset_attr.connectTo(
        choice_deform.translate[1]
    )

    # IK/FK Translate + Auto Deform
    add_vector = cm.O(
        cmds.createNode(
            "math_AddVector",
            name=target.name() + "_addSdkTranslate",
        )
    )

    choice.outTranslate.connectTo(add_vector.input1)
    choice_deform.outTranslate.connectTo(add_vector.input2)

    for axis in "XYZ":
        add_vector.plug("output" + axis).connectTo(
            target.plug("translate" + axis),
            force=True,
        )


from contextlib import contextmanager


@contextmanager
def suspend(targets):
    states = []

    try:
        for target in targets:
            target = cm.O(target)

            if not cmds.attributeQuery(
                "autoDeformEnabled",
                node=target.name(),
                exists=True,
            ):
                continue

            plug = target.plug("autoDeformEnabled")

            states.append((plug, plug.get()))
            plug.set(False)

        yield

    finally:
        for plug, state in reversed(states):
            plug.set(state)
