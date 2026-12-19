import maya.cmds as cmds

from ...dependencies import cymel as cm

from . import settings as sdk_settings
from .. import rotation
from ...constants import XYZ


from .input_from_output import calc_input_t_from_out_rot


def set_key_value(sdk_node, index, key_t, key_value):
    sdk_plug = sdk_node.plug("keys")
    sdk_plug[index].get()    # setAttr できるようにするため。
    key_plug = sdk_plug.elements()[index]
    key_plug.child(0).set(key_t)    # keyT
    # key_value が回転値のとき、radians ではなく degrees でセットしたいから cmds を使う。
    cmds.setAttr(key_plug.child(1).name(), *key_value)    # keyVector
    sdk_node.keys[index].keyExists.set(True)


def get_driven_attr_name(driven_node, channel, axis):
    """Return the SDK destination attribute for a transform channel."""
    if channel == "s" and cmds.attributeQuery(
        "sdkScale", node=str(driven_node), exists=True
    ):
        return "sdkScale" + axis.upper()

    return channel + axis.lower()


def get_sdk_nodes(
    driven_node,
    driven_attr_t=False,
    driven_attr_r=False,
    driven_attr_s=False,
):
    if driven_attr_t and not driven_attr_r and not driven_attr_s:
        driven_attr_x = driven_node.tx
        channel = sdk_settings.CHANNELS["t"]

    elif driven_attr_r and not driven_attr_t and not driven_attr_s:
        driven_attr_x = driven_node.rx
        channel = sdk_settings.CHANNELS["r"]

    elif driven_attr_s and not driven_attr_t and not driven_attr_r:
        driven_attr_x = driven_node.plug(
            get_driven_attr_name(driven_node, "s", "x")
        )
        channel = sdk_settings.CHANNELS["s"]

    else:
        raise ValueError(
            "Only one of driven_attr_t, driven_attr_r, "
            "or driven_attr_s can be True."
        )

    src_nodes = cmds.listConnections(
        driven_attr_x, s=True, d=False
    ) or []

    if not src_nodes:
        return

    if cmds.nodeType(src_nodes[0]) == channel.blend_type:
        return cmds.listConnections(
            src_nodes[0] + ".inputs",
            s=True,
            d=False,
        ) or []

    if cmds.nodeType(src_nodes[0]) == channel.sdk_type:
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
    out_attr, axis_orient = get_bend_driver_settings(
        driver_rot_axis,
        twist_axis
    )

    bend_driver = cm.O(
        cmds.createNode(
            "mue_bendDriver",
            name=driver_attr.name().replace(".", "_")
        )
    )

    driver_node.r.connectTo(bend_driver.r)

    cmds.setAttr(
        bend_driver + ".axisOrient",
        *axis_orient
    )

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


def _connect_to_aux(
    sdk_node,
    aux,
    driven_t=False,
    driven_r=False,
    driven_s=False,
):
    if driven_t:
        driven_dst = "t"
    elif driven_s:
        driven_dst = "s"
    elif driven_r:
        driven_dst = "r"

    channel = sdk_settings.CHANNELS[driven_dst]

    plugin_sdk = channel.sdk_type
    plugin_blend_weighted = channel.blend_type
    sdk_attr = channel.sdk_output
    blend_weighted_src = channel.blend_output
    blend_weighted_dst = channel.blend_input

    def destination(axis):
        return aux.plug(
            get_driven_attr_name(aux, driven_dst, axis)
        )

    # None -> aux.rx だったら
    if not destination("x").isDestination():
        sdk_node.plug(sdk_attr + "X").connectTo(destination("x"))
        sdk_node.plug(sdk_attr + "Y").connectTo(destination("y"))
        sdk_node.plug(sdk_attr + "Z").connectTo(destination("z"))
        return
    else:
        src_node = destination("x").connections(d=False)[0].node()
        # src_node(sdk) -> aux だったら
        if cmds.nodeType(src_node) == plugin_sdk:
            sdk_node_orig = src_node
            blend_weighted_rot = cm.O(cmds.createNode(plugin_blend_weighted))
            sdk_node_orig.plug(sdk_attr).connectTo(blend_weighted_rot.plug("inputs")[0].plug(blend_weighted_dst))
            sdk_node.plug(sdk_attr).connectTo(blend_weighted_rot.plug("inputs")[1].plug(blend_weighted_dst))
            blend_weighted_rot.plug(blend_weighted_src + "X").connectTo(destination("x"), force=True)
            blend_weighted_rot.plug(blend_weighted_src + "Y").connectTo(destination("y"), force=True)
            blend_weighted_rot.plug(blend_weighted_src + "Z").connectTo(destination("z"), force=True)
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
    out_attr, axis_orient = get_bend_driver_settings(
        driver_axis,
        twist_axis
    )

    bend_driver = cm.O(
        cmds.createNode(
            "mue_bendDriver",
            name=src_node.name() + "_3axisrotdriver"
        )
    )

    src_node.r.connectTo(bend_driver.r)

    cmds.setAttr(
        bend_driver + ".axisOrient",
        *axis_orient
    )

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
    set_key_value(sdk_node, 1, 1, (1, 1, 1))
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


def get_bend_driver_settings(
    driver_axis: XYZ,
    twist_axis: XYZ
):
    """Bend Driverの出力属性とAxis Orientを取得する。"""

    output_map = {
        XYZ.X: {
            XYZ.Y: "outBendH",
            XYZ.Z: "outBendV",
        },
        XYZ.Y: {
            XYZ.X: "outBendH",
            XYZ.Z: "outBendV",
        },
        XYZ.Z: {
            XYZ.Y: "outBendH",
            XYZ.X: "outBendV",
        },
    }

    if driver_axis == twist_axis:
        raise ValueError(
            "Driver Axis and Twist Axis must be different."
        )

    return (
        output_map[twist_axis][driver_axis],
        rotation.mapping_axis_to_axis_orient(twist_axis)
    )
