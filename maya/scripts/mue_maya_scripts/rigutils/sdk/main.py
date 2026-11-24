import math

import maya.cmds as cmds
from maya.api import OpenMaya as om

from ...dependencies import cymel as cm

from . import settings as sdk_settings
from .. import rotation
from ...constants import XYZ


def set_key_value(sdk_node, index, key_t, key_value):
    sdk_plug = sdk_node.plug("keys")
    sdk_plug[index].get()    # setAttr できるようにするため。
    key_plug = sdk_plug.elements()[index]
    key_plug.child(0).set(key_t)    # keyT
    # key_value が回転値のとき、radians ではなく degrees でセットしたいから cmds を使う。
    cmds.setAttr(key_plug.child(1).name(), *key_value)    # keyVector
    sdk_node.keys[index].keyExists.set(True)


def get_sdk_nodes(driven_node, driven_attr_t=False, driven_attr_r=False, driven_attr_s=False):
    if driven_attr_t and not driven_attr_r and not driven_attr_s:
        driven_attr_x = driven_node.tx
        plugin_sdk = "mue_sdkVector"
        plugin_blend_weighted = "mue_blendWeightedVector"
    elif driven_attr_r and not driven_attr_t and not driven_attr_s:
        driven_attr_x = driven_node.rx
        plugin_sdk = "mue_sdkRotate"
        plugin_blend_weighted = "mue_blendWeightedRotate"
    elif driven_attr_s and not driven_attr_t and not driven_attr_r:
        driven_attr_x = driven_node.sx
        plugin_sdk = "mue_sdkVector"
        plugin_blend_weighted = "mue_blendWeightedScale"
    else:
        raise ValueError("Only one of driven_attr_t, driven_attr_r, or driven_attr_s can be True.")

    src_nodes = cmds.listConnections(driven_attr_x, s=True, d=False) or []
    if not src_nodes:
        return
    if cmds.nodeType(src_nodes[0]) == plugin_blend_weighted:
        return cmds.listConnections(src_nodes[0] + ".inputs", s=True, d=False) or []
    if cmds.nodeType(src_nodes[0]) == plugin_sdk:
        return src_nodes


def get_driver_axis(sdk_node):
    settings = sdk_settings.Settings()
    driver_type = sdk_node.plug(settings.driverType).get()

    if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT.value:
        return sdk_node.inputT.source().attrName().replace(".r", "")
    if driver_type == sdk_settings.DriverType.POSITION.value:
        return sdk_node.inputT.source().attrName().replace(".ot", "").lower()
    return sdk_node.plug("inputT").source().longName().replace("outBend", "").lower()


def build(
    driver_node,
    driven_node,
    driver_type: sdk_settings.DriverType,
    driver_rot_axis: XYZ,
    driver_twist_axis: XYZ,
    s: bool,
    r: bool,
    t: bool,
    driver_attr: cm.Plug = None
):
    if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT:
        return initialize_sdk_for_one_axis_rot(
            driver_node,
            driver_rot_axis,
            driver_twist_axis,
            driven_node,
            s,
            r,
            t)
    if driver_type == sdk_settings.DriverType.THREE_AXIS_ROT:
        out_attr = initialize_bend_driver(
            driver_node,
            driver_rot_axis,
            driver_twist_axis
        )
        sdk_nodes = []
        if s:
            sdk_node = initialize_bend_scale_driven(
                out_attr,
                driven_node
            )
            sdk_nodes.append(sdk_node)
        elif r:
            sdk_node = initialize_bend_rot_driven(
                out_attr,
                driven_node
            )
            sdk_nodes.append(sdk_node)
        elif t:
            sdk_node = initialize_bend_pos_driven(
                out_attr,
                driven_node
            )
            sdk_nodes.append(sdk_node)
        return sdk_nodes

    if driver_type == sdk_settings.DriverType.POSITION or driver_type == sdk_settings.DriverType.ADD_ATTR_DOUBLE:
        return initialize_sdk(
            driver_attr,
            driven_node,
            driver_type,
            s,
            r,
            t
        )


#-----------------------------------------------------------------------------
# One Axis Rot Driver
#-----------------------------------------------------------------------------
def initialize_sdk_for_one_axis_rot(
    driver_node,
    driver_rot_axis: XYZ,
    driver_twist_axis: XYZ,
    aux,
    s=False,
    r=False,
    t=False
):
    """_summary_

    Args:
        driver_node (_type_): _description_
        driver_rot_axis (XYZ): _description_
        driver_twist_axis (XYZ): _description_
        aux (_type_): _description_
        s (bool, optional): _description_. Defaults to False.
        r (bool, optional): _description_. Defaults to False.
        t (bool, optional): _description_. Defaults to False.

    Raises:
        ValueError: _description_

    Returns:
        list[cm.O]: _mue_sdkVector, mue_sdkRotate_
    """
    if not any((s, r, t)):
        raise ValueError(
            "At least one of s, r, or t must be True."
        )
    driver_attr = driver_node.plug("r" + driver_rot_axis.name.lower())
    driver_input = _one_axis_rot_to_bend(driver_attr, driver_node, driver_rot_axis, driver_twist_axis)
    sdk_nodes = []

    if t:
        sdk_nodes.append(
            _init_one_axis_driver_vector_driven(
                driver_attr,
                driver_node,
                driver_rot_axis,
                driver_twist_axis,
                aux,
                translate_driven=True,
                driver_input=driver_input
            )
        )

    if r:
        sdk_nodes.append(
            _init_one_axis_driver_rot_driven(
                driver_attr,
                driver_node,
                driver_rot_axis,
                driver_twist_axis,
                aux,
                driver_input=driver_input
            )
        )

    if s:
        sdk_nodes.append(
            _init_one_axis_driver_vector_driven(
                driver_attr,
                driver_node,
                driver_rot_axis,
                driver_twist_axis,
                aux,
                scale_driven=True,
                driver_input=driver_input
            )
        )

    return sdk_nodes


def _init_one_axis_driver_rot_driven(
    driver_attr,
    driver_node,
    driver_rot_axis,
    driver_twist_axis,
    aux,
    driver_input=None
):
    """_summary_

    Args:
        driver_attr (_type_): _description_
        driver_node (_type_): _description_
        driver_rot_axis (_type_): _description_
        driver_twist_axis (_type_): _description_
        aux (_type_): _description_
        driver_input (_type_, optional): _description_. Defaults to None.

    Raises:
        ValueError: _description_

    Returns:
        _cm.O_: _mue_sdkVector_
    """

    sdk_name = aux.name() + "_sdk_rot_" + sdk_settings.DriverType.ONE_AXIS_ROT.value + "_" + driver_attr.name().replace(".", "_")
    if cmds.objExists(sdk_name):
        raise ValueError(
            f'SDK node "{sdk_name}" already exists.\n'
            f'Driver attribute: {driver_attr}\n'
            f'Only one SDK node can be created per driver attribute.'
            )
    sdk_node = cm.O(cmds.createNode("mue_sdkRotate", name=sdk_name))

    if driver_input is None:
        driver_input = _one_axis_rot_to_bend(driver_attr, driver_node, driver_rot_axis, driver_twist_axis)

    driver_input.connectTo(sdk_node.inputT)

    settings = sdk_settings.Settings()
    settings.add_attr(sdk_node)
    settings.set_attr(
        sdk_node,
        sdk_settings.DriverType.ONE_AXIS_ROT,
        aux,
        "r"
    )
    _connect_to_aux(sdk_node, aux, driven_r=True)
    return sdk_node


def _init_one_axis_driver_vector_driven(
    driver_attr,
    driver_node,
    driver_rot_axis,
    driver_twist_axis,
    driven_node,
    scale_driven=False,
    translate_driven=False,
    driver_input=None
):
    """_summary_

    Args:
        driver_attr (_type_): _description_
        driver_node (_type_): _description_
        driver_rot_axis (_type_): _description_
        driver_twist_axis (_type_): _description_
        driven_node (_type_): _description_
        scale_driven (bool, optional): _description_. Defaults to False.
        translate_driven (bool, optional): _description_. Defaults to False.
        driver_input (_type_, optional): _description_. Defaults to None.

    Returns:
        _cm.O_: _mue_sdkVector_
    """

    if scale_driven:
        sdk_suffix = "_sdk_scale_"
        driven_attr = "s"
    elif translate_driven:
        sdk_suffix = "_sdk_pos_"
        driven_attr = "t"

    sdk_name = driven_node.name() + sdk_suffix + sdk_settings.DriverType.ONE_AXIS_ROT.value + "_" + driver_attr.name().replace(".", "_")
    sdk_node = cm.O(cmds.createNode("mue_sdkVector", name=sdk_name))

    if driver_input is None:
        driver_input = _one_axis_rot_to_bend(driver_attr, driver_node, driver_rot_axis, driver_twist_axis)

    driver_input.connectTo(sdk_node.inputT)
    _connect_to_aux(sdk_node, driven_node, driven_s=scale_driven, driven_t=translate_driven)

    settings = sdk_settings.Settings()
    settings.add_attr(sdk_node)
    settings.set_attr(
        sdk_node,
        sdk_settings.DriverType.ONE_AXIS_ROT,
        driven_node,
        driven_attr)
    if scale_driven:
        set_key_value(sdk_node, 0, key_t=0, key_value=(1, 1, 1))
        set_key_value(sdk_node, 1, key_t=1, key_value=(1, 1, 1))

    return sdk_node


def _one_axis_rot_to_bend(
    driver_attr: cm.Plug,
    driver_node,
    driver_rot_axis: XYZ,
    twist_axis: XYZ
):
    if twist_axis == XYZ.X:
        if driver_rot_axis == XYZ.Y:
            out_attr = "outBendH"
        if driver_rot_axis == XYZ.Z:
            out_attr = "outBendV"
    if twist_axis == XYZ.Y:
        if driver_rot_axis == XYZ.Z:
            out_attr = "outBendH"
        if driver_rot_axis == XYZ.X:
            out_attr = "outBendV"
    if twist_axis == XYZ.Z:
        if driver_rot_axis == XYZ.Y:
            out_attr = "outBendH"
        if driver_rot_axis == XYZ.X:
            out_attr = "outBendV"

    bend_driver = cm.O(cmds.createNode("mue_bendDriver", name=driver_attr.name().replace(".", "_")))
    driver_node.r.connectTo(bend_driver.r)
    axis_orient = rotation.mapping_axis_to_axis_orient(twist_axis)
    cmds.setAttr(bend_driver + ".axisOrient", *axis_orient)
    return bend_driver.plug(out_attr)

#################################################################################
# Position Driver Or Add Attr Double
#################################################################################
def initialize_sdk(
    driver_attr: cm.Plug,
    aux,
    driver_type: sdk_settings.DriverType,
    driven_attr_is_scale=False,
    driven_attr_is_rotate=False,
    driven_attr_is_translate=False
):
    """_SDK For Position Driver Or Add Attr Double Driver_

    Args:
        driver_attr (cm.Plug): _description_
        aux (_type_): _description_
        driver_type (sdk_settings.DriverType): _description_
        driven_attr_is_scale (bool, optional): _description_. Defaults to False.
        driven_attr_is_rotate (bool, optional): _description_. Defaults to False.
        driven_attr_is_translate (bool, optional): _description_. Defaults to False.

    Returns:
        list[cm.O]: _mue_sdkVector, mue_sdkRotate_
    """
    sdk_nodes = []
    if driver_type == sdk_settings.DriverType.POSITION:
        mm = cm.O(cmds.createNode("multMatrix"))
        dm = cm.O(cmds.createNode("decomposeMatrix", name=driver_attr.name().replace(".", "_")))
        driver_node = driver_attr.node()
        driver_node.matrix.connectTo(mm.matrixIn[0])
        mm.matrixIn[1].set(driver_node.inverseMatrix.get())
        mm.matrixSum.connectTo(dm.inputMatrix)
        driver_attr_name = "outputTranslate" + driver_attr.attrName().replace(".t", "").capitalize()
        driver_attr = dm.plug(driver_attr_name)
    else:
        driver_attr = driver_attr

    if driven_attr_is_translate:
        sdk_nodes.append(
            _initialize_sdk_vector_driven(
                driver_attr,
                aux,
                driver_type,
                translate_driven=True
            )
        )

    if driven_attr_is_rotate:
        sdk_nodes.append(
            _initialize_sdk_rot_driven(
                driver_attr,
                aux,
                driver_type
            )
        )

    if driven_attr_is_scale:
        sdk_nodes.append(
            _initialize_sdk_vector_driven(
                driver_attr,
                aux,
                driver_type,
                scale_driven=True
            )
        )

    return sdk_nodes


def _initialize_sdk_rot_driven(driver_attr, aux, driver_type: sdk_settings.DriverType):
    """_summary_

    Args:
        driver_attr (_type_): _description_
        aux (_type_): _description_
        driver_type (sdk_settings.DriverType): _description_

    Raises:
        ValueError: _description_

    Returns:
        _cm.O_: _mue_sdkRotate_
    """
    sdk_name = aux.name() + "_sdk_rot_" + driver_type.value + "_" + driver_attr.name().replace(".", "_")
    if cmds.objExists(sdk_name):
        raise ValueError(
            f'SDK node "{sdk_name}" already exists.\n'
            f'Driver attribute: {driver_attr}\n'
            f'Only one SDK node can be created per driver attribute.'
            )
    sdk_node = cm.O(cmds.createNode("mue_sdkRotate", name=sdk_name))
    driver_attr.connectTo(sdk_node.inputT)

    settings = sdk_settings.Settings()
    settings.add_attr(sdk_node)
    settings.set_attr(
        sdk_node,
        driver_type,
        aux,
        "r")
    _connect_to_aux(sdk_node, aux, driven_r=True)
    return sdk_node


def _initialize_sdk_vector_driven(
    driver_attr,
    driven_node,
    driver_type: sdk_settings.DriverType,
    scale_driven=False,
    translate_driven=False
):
    """_summary_

    Args:
        driver_attr (_type_): _description_
        driven_node (_type_): _description_
        driver_type (sdk_settings.DriverType): _description_
        scale_driven (bool, optional): _description_. Defaults to False.
        translate_driven (bool, optional): _description_. Defaults to False.

    Returns:
        _cm.O_: _mue_sdkVector_
    """

    if scale_driven:
        sdk_suffix = "_sdk_scale_"
        driven_attr = "s"
        driver_attr = driver_attr
    elif translate_driven:
        sdk_suffix = "_sdk_pos_"
        driven_attr = "t"
    sdk_name = driven_node.name() + sdk_suffix + driver_type.value + "_" + driver_attr.name().replace(".", "_")
    sdk_node = cm.O(cmds.createNode("mue_sdkVector", name=sdk_name))
    if scale_driven:
        set_key_value(sdk_node, 0, key_t=0, key_value=(1, 1, 1))
        set_key_value(sdk_node, 1, key_t=1, key_value=(1, 1, 1))
    driver_attr.connectTo(sdk_node.inputT)
    _connect_to_aux(sdk_node, driven_node, driven_s=scale_driven, driven_t=translate_driven)

    settings = sdk_settings.Settings()
    settings.add_attr(sdk_node)
    settings.set_attr(
        sdk_node,
        driver_type,
        driven_node,
        driven_attr
    )
    return sdk_node


def _connect_to_aux(sdk_node, aux, driven_t=False, driven_r=False, driven_s=False):
    if driven_t:
        plugin_sdk = "mue_sdkVector"
        plugin_blend_weighted = "mue_blendWeightedVector"
        sdk_attr = "outVector"
        blend_weighted_src = "outVector"
        blend_weighted_dst = "inputVector"
        driven_dst = "t"
    elif driven_s:
        plugin_sdk = "mue_sdkVector"
        plugin_blend_weighted = "mue_blendWeightedScale"
        sdk_attr = "outVector"
        blend_weighted_src = "outScale"
        blend_weighted_dst = "inputScale"
        driven_dst = "s"
    elif driven_r:
        plugin_sdk = "mue_sdkRotate"
        plugin_blend_weighted = "mue_blendWeightedRotate"
        sdk_attr = "outRotate"
        blend_weighted_src = "outRotate"
        blend_weighted_dst = "inputRotate"
        driven_dst = "r"


    # None -> aux.rx だったら
    if not aux.plug(driven_dst + "x").isDestination():
        sdk_node.plug(sdk_attr + "X").connectTo(aux.plug(driven_dst + "x"))
        sdk_node.plug(sdk_attr + "Y").connectTo(aux.plug(driven_dst + "y"))
        sdk_node.plug(sdk_attr + "Z").connectTo(aux.plug(driven_dst + "z"))
        return
    else:
        src_node = aux.plug(driven_dst + "x").connections(d=False)[0].node()
        # src_node(sdk) -> aux だったら
        if cmds.nodeType(src_node) == plugin_sdk:
            sdk_node_orig = src_node
            blend_weighted_rot = cm.O(cmds.createNode(plugin_blend_weighted))
            sdk_node_orig.plug(sdk_attr).connectTo(blend_weighted_rot.plug("inputs")[0].plug(blend_weighted_dst))
            sdk_node.plug(sdk_attr).connectTo(blend_weighted_rot.plug("inputs")[1].plug(blend_weighted_dst))
            blend_weighted_rot.plug(blend_weighted_src + "X").connectTo(aux.plug(driven_dst + "x"), force=True)
            blend_weighted_rot.plug(blend_weighted_src + "Y").connectTo(aux.plug(driven_dst + "y"), force=True)
            blend_weighted_rot.plug(blend_weighted_src + "Z").connectTo(aux.plug(driven_dst + "z"), force=True)
            return
        # src_node(blendWeighted) -> aux だったら
        elif cmds.nodeType(src_node) == plugin_blend_weighted:
            blend_weighted_rot_orig = src_node
            i = blend_weighted_rot_orig.plug("inputs").nextAvailable()
            sdk_node.plug(sdk_attr).connectTo(blend_weighted_rot_orig.plug("inputs")[i].plug(blend_weighted_dst))        
            return
        # src_node(else) -> aux だったら
        else:
            raise ValueError(f"Unexpected node type connected to aux joint: {cmds.nodeType(src_node)}")
#################################################################################
# Three axis
#################################################################################
def initialize_bend_driver(
    src_node,
    driver_axis: XYZ,
    twist_axis: XYZ
) -> cm.Plug:
    if twist_axis == XYZ.X:
        if driver_axis == XYZ.Y:
            out_attr = "outBendH"
        if driver_axis == XYZ.Z:
            out_attr = "outBendV"
    elif twist_axis == XYZ.Y:
        if driver_axis == XYZ.Z:
            out_attr = "outBendH"
        if driver_axis == XYZ.X:
            out_attr = "outBendV"
    elif twist_axis == XYZ.Z:
        if driver_axis == XYZ.Y:
            out_attr = "outBendH"
        if driver_axis == XYZ.X:
            out_attr = "outBendV"


    bend_driver = cm.O(
        cmds.createNode(
            "mue_bendDriver",
            name=src_node.name() + "_3axisrotdriver"
        )
    )

    src_node.r.connectTo(bend_driver.r)
    axis_orient = rotation.mapping_axis_to_axis_orient(twist_axis)
    cmds.setAttr(bend_driver + ".axisOrient", *axis_orient)

    return bend_driver.plug(out_attr)


def initialize_bend_scale_driven(bend_driver_out_bend, aux_joint):
    """_summary_

    Args:
        bend_driver_out_bend (_type_): _description_
        aux_joint (_type_): _description_

    Returns:
        _cm.O_: _mue_sdkVector_
    """
    mue_sdk_name = aux_joint.name() + "_sdk_scale"
    sdk_node = cm.O(cmds.createNode("mue_sdkVector", name=mue_sdk_name))
    set_key_value(sdk_node, 0, 0, (1, 1, 1))
    set_key_value(sdk_node, 1, 0, (1, 1, 1))
    bend_driver_out_bend.connectTo(sdk_node.inputT)

    _connect_to_aux(sdk_node, aux_joint, driven_s=True)
    driven_attr = "s"
    settings = sdk_settings.Settings()
    settings.add_attr(sdk_node)
    settings.set_attr(
        sdk_node,
        sdk_settings.DriverType.THREE_AXIS_ROT,
        aux_joint,
        driven_attr)
    return sdk_node


def initialize_bend_pos_driven(bend_driver_out_bend, aux_joint):
    """_summary_

    Args:
        bend_driver_out_bend (_type_): _description_
        aux_joint (_type_): _description_

    Returns:
        _cm.O_: _mue_sdkVector_
    """
    mue_sdk_name = aux_joint.name() + "_sdk_pos"
    mue_sdk = cm.O(cmds.createNode("mue_sdkVector", name=mue_sdk_name))
    bend_driver_out_bend.connectTo(mue_sdk.inputT)

    _connect_to_aux(mue_sdk, aux_joint, driven_t=True)
    driven_attr = "t"
    
    settings = sdk_settings.Settings()
    settings.add_attr(mue_sdk)
    settings.set_attr(
        mue_sdk,
        sdk_settings.DriverType.THREE_AXIS_ROT,
        aux_joint,
        driven_attr)
    return mue_sdk


def initialize_bend_rot_driven(bend_driver_out_bend, aux_joint):
    """_summary_

    Args:
        bend_driver_out_bend (_type_): _description_
        aux_joint (_type_): _description_

    Returns:
        _cm.O_: _mue_sdkRotate_
    """
    mue_sdk_name = aux_joint.name() + "_sdk_rotate"
    mue_sdk = cm.O(cmds.createNode("mue_sdkRotate", name=mue_sdk_name))
    bend_driver_out_bend.connectTo(mue_sdk.inputT)
    
    _connect_to_aux(mue_sdk, aux_joint, driven_r=True)
    driven_attr = "r"
    settings = sdk_settings.Settings()
    settings.add_attr(mue_sdk)
    settings.set_attr(
        mue_sdk,
        sdk_settings.DriverType.THREE_AXIS_ROT,
        aux_joint,
        driven_attr)
    return mue_sdk
        

###############################
# mirror sdk value
###############################
# behavior
# one axis and three axis
def mirror_sdk_value_behavior(target_sdk, opposite_sdk):
    """_一軸と三軸どちらも使える。_

    Args:
        target_sdk (mue_sdkVector):
        opposite_sdk (mue_sdkVector):
    """
    for i, key in enumerate(opposite_sdk.keys.elements()):
        key_t_opposite = key.keyT.get()
        key_vec_opposite = cm.Vector(key.keyVector.get())
        key_vec = key_vec_opposite.neg()
        target_sdk.keys[i].keyT.set(key_t_opposite)
        target_sdk.keys[i].keyVector.set((key_vec.x, key_vec.y, key_vec.z))
        target_sdk.keys[i].keyExists.set(True)



#----------------------------------------------------------------------------
# Inverse SDK
#----------------------------------------------------------------------------

_EPSILON = 1e-5


def _angle_to_radians(value):
    """Maya の現在の Angle Unit → radians"""
    angle_unit = cmds.currentUnit(query=True, angle=True)

    if angle_unit == "rad":
        return value

    return math.radians(value)


def _euler_to_quaternion(rotation):
    """
    rotation:
        (rx, ry, rz)

    SDKRotate と同じ XYZ Euler として Quaternion 化する。
    """
    rx, ry, rz = rotation

    euler = om.MEulerRotation(
        _angle_to_radians(rx),
        _angle_to_radians(ry),
        _angle_to_radians(rz),
    )

    quaternion = euler.asQuaternion()
    quaternion.normalizeIt()

    return quaternion


def _quat_dot(q0, q1):
    return (
        q0.x * q1.x +
        q0.y * q1.y +
        q0.z * q1.z +
        q0.w * q1.w
    )


def _negate_quaternion(q):
    return om.MQuaternion(
        -q.x,
        -q.y,
        -q.z,
        -q.w,
    )


def _quaternion_angle(q0, q1):
    """
    2つの Quaternion の回転角差。
    q と -q は同じ回転なので abs(dot) を使う。
    """
    dot = abs(_quat_dot(q0, q1))
    dot = max(-1.0, min(1.0, dot))

    return 2.0 * math.acos(dot)


def _slerp(q0, q1, t):
    """
    SDKRotate と同じ shortest-path SLERP。
    """

    dot = _quat_dot(q0, q1)

    # C++側と同じ処理
    if dot < 0.0:
        q1 = _negate_quaternion(q1)
        dot = -dot

    dot = max(-1.0, min(1.0, dot))

    # ほぼ同じ Quaternion
    if dot > 0.999999:
        result = om.MQuaternion(
            q0.x + (q1.x - q0.x) * t,
            q0.y + (q1.y - q0.y) * t,
            q0.z + (q1.z - q0.z) * t,
            q0.w + (q1.w - q0.w) * t,
        )
        result.normalizeIt()
        return result

    theta = math.acos(dot)
    sin_theta = math.sin(theta)

    weight0 = math.sin((1.0 - t) * theta) / sin_theta
    weight1 = math.sin(t * theta) / sin_theta

    result = om.MQuaternion(
        q0.x * weight0 + q1.x * weight1,
        q0.y * weight0 + q1.y * weight1,
        q0.z * weight0 + q1.z * weight1,
        q0.w * weight0 + q1.w * weight1,
    )

    result.normalizeIt()

    return result


def _inverse_slerp(q0, q1, target):
    """
    q0 -> q1 の SLERP 上で target がどの位置にいるか求める。

    Returns:
        local_t
        error
    """

    # SDKRotate と同じ shortest path にする
    if _quat_dot(q0, q1) < 0.0:
        q1 = _negate_quaternion(q1)

    # target も q0 と同じ hemisphere に揃える
    if _quat_dot(q0, target) < 0.0:
        target = _negate_quaternion(target)

    dot_01 = max(
        -1.0,
        min(1.0, _quat_dot(q0, q1)),
    )

    theta_01 = math.acos(dot_01)

    # q0 == q1
    if theta_01 < _EPSILON:
        error = _quaternion_angle(q0, target)
        return 0.0, error

    dot_0_target = max(
        -1.0,
        min(1.0, _quat_dot(q0, target)),
    )

    theta_0_target = math.acos(dot_0_target)

    local_t = theta_0_target / theta_01

    # 本当にその位置が target と一致するか確認する
    check_t = max(0.0, min(1.0, local_t))
    result = _slerp(q0, q1, check_t)

    error = _quaternion_angle(result, target)

    return local_t, error


def calc_input_t_from_out_rot(
    sdk_node,
    target,
    tolerance=1e-4,
):
    """
    SDKRotate の出力回転から inputT を逆算する。

    Args:
        sdk_node:
            mue_sdkRotate node

        target:
            現在の回転を持っている transform / joint

        tolerance:
            Quaternion の角度誤差 [radian]

    Returns:
        float:
            inputT
    """

    sdk_node = str(sdk_node)
    target = str(target)

    indices = cmds.getAttr(
        f"{sdk_node}.keys",
        multiIndices=True,
    ) or []

    if len(indices) < 2:
        raise ValueError(
            f"{sdk_node}: SDK keys must contain at least 2 keys."
        )

    keys = []

    for index in indices:
        key_t = cmds.getAttr(
            f"{sdk_node}.keys[{index}].keyT"
        )

        key_rotation = cmds.getAttr(
            f"{sdk_node}.keys[{index}].keyRotate"
        )[0]

        quaternion = _euler_to_quaternion(key_rotation)

        keys.append(
            {
                "t": key_t,
                "q": quaternion,
            }
        )

    # 現在の driven rotation
    current_rotation = cmds.getAttr(
        f"{target}.rotate"
    )[0]
    current_rotation = [-r for r in current_rotation]
    target_q = _euler_to_quaternion(current_rotation)

    best_result = None

    for i in range(len(keys) - 1):
        key0 = keys[i]
        key1 = keys[i + 1]

        local_t, error = _inverse_slerp(
            key0["q"],
            key1["q"],
            target_q,
        )

        # この区間外なら除外
        if local_t < -tolerance or local_t > 1.0 + tolerance:
            continue

        local_t = max(
            0.0,
            min(1.0, local_t),
        )

        input_t = (
            key0["t"] +
            (key1["t"] - key0["t"]) * local_t
        )

        if best_result is None or error < best_result["error"]:
            best_result = {
                "input_t": input_t,
                "local_t": local_t,
                "error": error,
                "lower_index": i,
                "upper_index": i + 1,
            }

    if best_result is None:
        raise ValueError(
            "Current rotation does not belong to any SDK interval."
        )
    """
    if best_result["error"] > tolerance:
        raise ValueError(
            "Current rotation is not on the SDK SLERP curve. "
            f"error={best_result['error']}"
        )
    """
    return best_result["input_t"]