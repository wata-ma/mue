import maya.cmds as cmds
from maya.api import OpenMaya as om

from ...dependencies import cymel as cm

from ... import control, control_shape
from ...rigutils import joint, naming, transform
from ...validator import ssc
from ...rigutils.sdk import sdk_node
from ...rigutils.sdk import settings as sdk_settings
from . import sdk_visibility


def _get_mirrored_aux_matrix(name, parent):
    """右側Auxの新規作成時に、対応する左側Auxの姿勢を取得する。"""

    namespace, separator, short_name = name.rpartition(":")
    if not naming.is_right(short_name):
        return None

    source_name = namespace + separator + naming.swap_side(short_name)
    matches = cmds.ls(source_name, type="joint", long=True) or []

    if not matches:
        return None

    if len(matches) != 1:
        raise ValueError(
            f'Ambiguous mirror source joint: "{source_name}"'
        )

    source = cm.O(matches[0])

    source_matrix = cm.Matrix(source.worldMatrix.get())

    source_parents = cmds.listRelatives(
        source.name(), parent=True, fullPath=True
    ) or []

    # SDK構築済みなら、SDK評価結果ではなくControl Offsetの姿勢を使用する。
    if source.hasAttr("postprocess"):
        sdk_ctrl = _get_existing_sdk_control(source)
        if sdk_ctrl is not None:
            source_matrix = cm.Matrix(sdk_ctrl.offset.worldMatrix.get())
            source_parent = _get_original_parent(source, sdk_ctrl)
            source_parents = cmds.ls(source_parent.name(), long=True) or []

    if source_parents:
        source_parent = cm.O(source_parents[0])
        source_parent_name = source_parents[0].rsplit("|", 1)[-1]
        target_parent_name = parent.name().rsplit("|", 1)[-1]

        # 対応する左右の親がある場合は、実際の軸配置に合わせる。
        if (
            source_parent_name != target_parent_name
            and naming.swap_side(source_parent_name) == target_parent_name
        ):
            signs = transform.get_axis_signs_between(
                source_parent.worldMatrix.get(),
                parent.worldMatrix.get(),
            )

            return (
                cm.Matrix.makeS(signs)
                * source_matrix
                * cm.Matrix.makeS((-1, 1, 1))
            )

    # 共通の親など、左右の親から方式を判定できない場合。
    return transform.mirror_matrix(
        source_matrix,
        behavior=False,
    )


def create(
    name,
    parent,
    world_matrix=None
):
    """MUE固有の設定を持たないJointを生成する。"""

    mirrored_matrix = None

    if world_matrix is None:
        mirrored_matrix = _get_mirrored_aux_matrix(name, parent)

    joint_name = cmds.createNode(
        "joint",
        name=name,
        parent=parent.name(),
        skipSelect=True
    )

    if world_matrix is not None:
        cmds.xform(
            joint_name,
            worldSpace=True,
            matrix=world_matrix
        )

    aux = cm.O(joint_name)

    if mirrored_matrix is not None:
        aux.setT(mirrored_matrix.asT(), ws=True)
        aux.setQ(mirrored_matrix.asQ(), ws=True)

    return aux


def apply_sdk_control(
    aux_jnt,
    parent
):
    sdk_grp = sdk_visibility.get_or_create_sdk_group(aux_jnt)

    sdk_space = cm.O(cmds.createNode("joint", name=aux_jnt.name() + "_sdk_space"))
    cmds.matchTransform(sdk_space, parent)

    dm = cm.O(cmds.createNode("decomposeMatrix"))
    parent.worldMatrix.connectTo(dm.inputMatrix)
    dm.otx.connectTo(sdk_space.tx)
    dm.oty.connectTo(sdk_space.ty)
    dm.otz.connectTo(sdk_space.tz)
    dm.orx.connectTo(sdk_space.rx)
    dm.ory.connectTo(sdk_space.ry)
    dm.orz.connectTo(sdk_space.rz)
    dm.osx.connectTo(sdk_space.sx)
    dm.osy.connectTo(sdk_space.sy)
    dm.osz.connectTo(sdk_space.sz)

    cmds.parent(sdk_space, sdk_grp)
    sdk_ctrl = control.Control.createNode(
        name=aux_jnt.name() + "_sdk_ctrl",
        world_matrix=aux_jnt.wm.get(),
        parent=sdk_space
    )

    offset = sdk_ctrl.offset
    offset_mat = offset.worldMatrix.get()

    # 初期回転をjointOrientではなくrotateに保持する。
    offset.jointOrient.set((0, 0, 0))
    offset.setT(offset_mat.asT(), ws=True)
    offset.setQ(offset_mat.asQ(), ws=True)

    # The SDK control now stores the complete reference pose.
    # Clear joint orientation before driving rotation from the composed matrix.
    aux_jnt.jointOrient.set((0, 0, 0))
    aux_jnt.rotateAxis.set((0, 0, 0))
    aux_jnt.rotateOrder.set(0)

    control_shape.apply_to_control(
        sdk_ctrl,
        "cube",
        sdk=True
    )
    loc = cmds.spaceLocator()
    loc_shape = cmds.listRelatives(loc, shapes=True)[0]
    cmds.parent(loc_shape, sdk_ctrl.offset, shape=True, relative=True)
    cmds.delete(loc)
    control_shape.set_shapes_color(control_shape.OverrideColor.PURPLE, cm.O(loc_shape))

    mm = cm.O(cmds.createNode("multMatrix"))
    sdk_ctrl.m.connectTo(mm.i[0])
    sdk_ctrl.dst.m.connectTo(mm.i[1])
    sdk_ctrl.offset.m.connectTo(mm.i[2])
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    mm.o.connectTo(dm.inputMatrix)
    dm.otx.connectTo(aux_jnt.tx)
    dm.oty.connectTo(aux_jnt.ty)
    dm.otz.connectTo(aux_jnt.tz)
    # Remove the SDK offset's inverse scale compensation before
    # extracting rotation. Keep translation on the original matrix.
    scale_cm = cm.O(cmds.createNode("composeMatrix"))
    sdk_ctrl.offset.inverseScale.connectTo(scale_cm.inputScale)

    rot_mm = cm.O(cmds.createNode("multMatrix"))
    mm.o.connectTo(rot_mm.i[0])
    scale_cm.outputMatrix.connectTo(rot_mm.i[1])

    rot_dm = cm.O(cmds.createNode("decomposeMatrix"))
    rot_mm.o.connectTo(rot_dm.inputMatrix)
    rot_dm.orx.connectTo(aux_jnt.rx)
    rot_dm.ory.connectTo(aux_jnt.ry)
    rot_dm.orz.connectTo(aux_jnt.rz)

    # Keep SDK scale out of the DST transform to avoid shear
    # when nonuniform scale is combined with control rotation.
    dst = sdk_ctrl.dst
    cmds.addAttr(dst.name(), longName="sdkScale", attributeType="double3")
    for axis in ("X", "Y", "Z"):
        cmds.addAttr(
            dst.name(),
            longName="sdkScale" + axis,
            attributeType="double",
            parent="sdkScale",
            defaultValue=1.0
        )

    md = cm.O(cmds.createNode(
        "multiplyDivide",
        name=aux_jnt.name() + "_sdk_scale_md"
    ))
    md.operation.set(1)

    # Propagate the original parent's local scale component-wise.
    # Keep this separate from SDK key values and matrix composition.
    parent_scale_md = cm.O(cmds.createNode(
        "multiplyDivide",
        name=aux_jnt.name() + "_parent_scale_md"
    ))
    parent_scale_md.operation.set(1)

    for axis in ("X", "Y", "Z"):
        scale_attr = "s" + axis.lower()
        sdk_ctrl.plug(scale_attr).connectTo(
            md.plug("input1" + axis)
        )
        dst.plug("sdkScale" + axis).connectTo(
            md.plug("input2" + axis)
        )
        md.plug("output" + axis).connectTo(
            parent_scale_md.plug("input1" + axis)
        )
        parent.plug(scale_attr).connectTo(
            parent_scale_md.plug("input2" + axis)
        )
        parent_scale_md.plug("output" + axis).connectTo(
            aux_jnt.plug(scale_attr)
        )

    for node in (sdk_ctrl.offset, sdk_ctrl.dst):
        for attr in ("sx", "sy", "sz"):
            cmds.setAttr(
                f"{node.name()}.{attr}",
                keyable=False,
                channelBox=False,
                lock=True
            )
    for node, attrs in (
        (sdk_ctrl, (
            "tx", "ty", "tz",
            "rx", "ry", "rz",
            "sx", "sy", "sz"
        )),
        (sdk_ctrl.offset, (
            "tx", "ty", "tz",
            "rx", "ry", "rz"
        ))
    ):
        for attr in attrs:
            cmds.setAttr(
                f"{node.name()}.{attr}",
                keyable=False,
                channelBox=True
            )
    return sdk_ctrl


def _get_parent(node):
    parents = cmds.listRelatives(
        node.name(),
        parent=True,
        fullPath=True
    ) or []

    if not parents:
        raise ValueError(
            f'Parent not found: "{node.name()}"'
        )

    return cm.O(parents[0])


def _get_original_parent(driven_node, sdk_ctrl):
    """Return the skeleton parent, including for existing offset-based SDKs."""

    parent = _get_parent(driven_node)

    # Legacy SDKs drive a skeleton offset directly from the control offset.
    # Keep their original parent lookup without migrating their hierarchy.
    if cmds.isConnected(
        sdk_ctrl.offset.tx.name(),
        parent.tx.name(),
        ignoreUnitConversion=True
    ):
        return _get_parent(parent)

    return parent


def _get_existing_sdk_control(driven_node):
    ctrl_name = driven_node.name() + "_sdk_ctrl"

    if not cmds.objExists(ctrl_name):
        return None

    sdk_ctrl = control.Control(ctrl_name)

    if not driven_node.hasAttr("postprocess"):
        raise ValueError(
            f'Invalid SDK driven joint: "{driven_node.name()}"'
        )

    return sdk_ctrl


def validate_driven_node(driven_node):
    """SDKを適用可能なJointか検証する。"""

    name = driven_node.name()

    if cmds.nodeType(name) != "joint":
        raise ValueError(
            "Driven Node must be a joint."
        )

    if _get_existing_sdk_control(driven_node):
        return

    parent = _get_parent(driven_node)

    # 特殊なPostprocess Jointへの適用を防ぐ。
    for attr in ("helperNode", "bendJoint", "twistJoints"):
        if driven_node.hasAttr(attr):
            raise ValueError(
                f'Unsupported driven joint: "{name}"'
            )

    # 既存の接続を上書きしない。
    for attr in (
        "translate",
        "rotate",
        "scale",
        "jointOrient",
        "rotateAxis",
        "rotateOrder",
        "offsetParentMatrix",
    ):
        plug = f"{name}.{attr}"

        if cmds.listConnections(
            plug,
            source=True,
            destination=False
        ):
            raise ValueError(
                f'Already connected: "{plug}"'
            )

    for attr in (
        "tx", "ty", "tz",
        "rx", "ry", "rz",
        "sx", "sy", "sz",
        "jointOrientX",
        "jointOrientY",
        "jointOrientZ",
        "rotateAxisX",
        "rotateAxisY",
        "rotateAxisZ",
        "rotateOrder",
    ):
        if not cmds.getAttr(
            f"{name}.{attr}",
            settable=True
        ):
            raise ValueError(
                f'Attribute is not editable: "{name}.{attr}"'
            )

    offset_parent_matrix = om.MMatrix(
        cmds.getAttr(name + ".offsetParentMatrix")
    )

    if not offset_parent_matrix.isEquivalent(
        om.MMatrix(),
        1e-6
    ):
        raise ValueError(
            "Non-identity offsetParentMatrix is not supported."
        )

    # Phase 2では初期姿勢のScale / Shearを制限する。
    for node in (parent, driven_node):
        matrix = om.MTransformationMatrix(
            om.MMatrix(
                cmds.xform(
                    node.name(),
                    query=True,
                    worldSpace=True,
                    matrix=True
                )
            )
        )

        scale = matrix.scale(om.MSpace.kTransform)
        shear = matrix.shear(om.MSpace.kTransform)

        if (
            any(abs(v - 1.0) > 1e-6 for v in scale)
            or any(abs(v) > 1e-6 for v in shear)
        ):
            raise ValueError(
                f'Build SDK in the unscaled reference pose: '
                f'"{node.name()}"'
            )


def get_or_create_sdk_control(driven_node):
    """既存JointにSDK Controlを適用する。"""

    validate_driven_node(driven_node)
    ssc.warn_if_disabled([driven_node.name()])

    sdk_ctrl = _get_existing_sdk_control(driven_node)

    if sdk_ctrl is not None:
        sdk_visibility.get_or_create_sdk_group(
            driven_node, existing_control=sdk_ctrl
        )
        # Reacquire the control after a possible legacy DAG migration.
        return _get_existing_sdk_control(driven_node)

    original_world_matrix = om.MMatrix(
        cmds.xform(
            driven_node.name(),
            query=True,
            worldSpace=True,
            matrix=True
        )
    )

    parent = _get_parent(driven_node)

    sdk_ctrl = apply_sdk_control(
        driven_node,
        parent
    )

    if not driven_node.hasAttr("postprocess"):
        driven_node.addAttr(
            "postprocess",
            type="message"
        )

    joint.set_label(driven_node.name())

    result_world_matrix = om.MMatrix(
        cmds.xform(
            driven_node.name(),
            query=True,
            worldSpace=True,
            matrix=True
        )
    )

    if not original_world_matrix.isEquivalent(
        result_world_matrix,
        1e-5
    ):
        raise RuntimeError(
            f'Driven world matrix changed: '
            f'"{driven_node.name()}". Undo the build.'
        )

    return sdk_ctrl


def build(
    driver_node,
    driven_node,
    driver_type,
    driver_axis,
    twist_axis,
    s=False,
    r=False,
    t=False
):
    """既存JointにSDKを新規構築、または追加する。"""

    sdk_node.validate_driver_node(driver_node)

    if not any((s, r, t)):
        raise ValueError(
            "Select at least one driven attribute."
        )

    if (
        driver_type != sdk_settings.DriverType.POSITION
        and driver_axis == twist_axis
    ):
        raise ValueError(
            "Driver Axis and Twist Axis must be different."
        )

    driver_path = cmds.ls(
        driver_node.name(),
        long=True
    )[0]

    driven_path = cmds.ls(
        driven_node.name(),
        long=True
    )[0]

    if (
        driver_path == driven_path
        or driver_path.startswith(driven_path + "|")
    ):
        raise ValueError(
            "Driver and Driven would create a cycle."
        )

    sdk_ctrl = get_or_create_sdk_control(driven_node)

    sdk_nodes = sdk_node.add(
        driver_node=driver_node,
        driven_node=sdk_ctrl.dst,
        driver_type=driver_type,
        driver_rot_axis=driver_axis,
        driver_twist_axis=twist_axis,
        s=s,
        r=r,
        t=t
    )

    # 従来のHelper配下におけるbendModeの設定を維持する。
    if driver_type == sdk_settings.DriverType.THREE_AXIS_ROT:
        parent = _get_original_parent(driven_node, sdk_ctrl)

        bend_mode = 0

        if parent.hasAttr("helperNode"):
            if (
                parent.driverType.get() == "threeAxisRot"
                and not parent.twist.get()
            ):
                bend_mode = 1

        for node in sdk_nodes:
            bend_drivers = cmds.listConnections(
                f"{node}.inputT",
                source=True,
                destination=False,
                type="mue_bendDriver",
                skipConversionNodes=True
            ) or []

            for bend_driver in bend_drivers:
                cm.O(bend_driver).bendMode.set(
                    bend_mode
                )

    return sdk_nodes
