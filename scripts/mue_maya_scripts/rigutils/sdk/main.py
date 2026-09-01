from typing import Literal

import maya.cmds as cmds

import cymel.main as cm

from . import settings as sdk_settings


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


#################################################################################
# One axis
#################################################################################
def initialize_sdk(driver_attr: cm.Plug, aux, driver_type: sdk_settings.DriverType, s=False, r=False, t=False):
    """ _one axis_

        aux_joint の初期値を mue_sdkDriver.keys[0].keyVector にセットする。

    Args:
        driver_attr (_type_): _description_
        aux_joint (cm.nt.Joint): _description_
    Return:
        sdk node
    """
    if not s and not r and not t:
        raise ValueError("At least one of s, r, or t must be True.")
    if s or t:
        return _initialize_sdk_vector_driven(driver_attr, aux, driver_type, s, t)
    if r:
        return _initialize_sdk_rot_driven(driver_attr, aux, driver_type)


def _initialize_sdk_rot_driven(driver_attr, aux, driver_type: sdk_settings.DriverType):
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
    translate_driven=False):

    if scale_driven:
        sdk_suffix = "_sdk_scale_"
        driven_attr = "s"
    elif translate_driven:
        sdk_suffix = "_sdk_pos_"
        driven_attr = "t"

    sdk_name = driven_node.name() + sdk_suffix + driver_type.value + "_" + driver_attr.name().replace(".", "_")
    if cmds.objExists(sdk_name):
        raise ValueError(
            f'SDK node "{sdk_name}" already exists.\n'
            f'Driver attribute: {driver_attr}\n'
            f'Only one SDK node can be created per driver attribute.'
            )
    sdk_node = cm.O(cmds.createNode("mue_sdkVector", name=sdk_name))

    settings = sdk_settings.Settings()
    settings.add_attr(sdk_node)
    settings.set_attr(
        sdk_node,
        driver_type,
        driven_node,
        driven_attr)
    if scale_driven:
        sdk_node.keys[0].keyVector.set((1, 1, 1))
        sdk_node.keys[0].keyT.set(0)
        sdk_node.keys[1].keyVector.set((1, 1, 1))
        sdk_node.keys[1].keyT.set(1)
    driver_attr.connectTo(sdk_node.inputT)
    _connect_to_aux(sdk_node, driven_node, driven_s=scale_driven, driven_t=translate_driven)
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
def initialize_bend_driver(src_node, ry=False, rz=False) -> cm.Plug:
    """_summary_

    Args:
        src_node (cm.nt.Transform): _ドライバノード_
        ry (bool, optional): _ドライバアトリビュートが rotateY かどうか_. Defaults to False.
        rz (bool, optional): _ドライバアトリビュートが rotateZ かどうか_. Defaults to False.

    Returns:
        cm.Plug: _description_
    """
    bend_driver = cm.O(cmds.createNode("mue_bendDriver"))
    src_node.r.connectTo(bend_driver.r)
    if rz:
        bend_driver.axisOrient.setu((0, 0, 90))
        return bend_driver.outBendV
    if ry:
        bend_driver.axisOrient.setu((0, 90, 0))
        return bend_driver.outBendH


def initialize_bend_scale_driven(bend_driver_out_bend, aux_joint):
    mue_sdk_name = aux_joint.name() + "_sdk_scale"
    mue_sdk = cm.O(cmds.createNode("mue_sdkVector", name=mue_sdk_name))
    bend_driver_out_bend.connectTo(mue_sdk.inputT)

    _connect_to_aux(mue_sdk, aux_joint, driven_s=True)
    driven_attr = "s"
    settings = sdk_settings.Settings()
    settings.add_attr(mue_sdk)
    settings.set_attr(
        mue_sdk,
        sdk_settings.DriverType.THREE_AXIS_ROT,
        aux_joint,
        driven_attr)
    return mue_sdk


def initialize_bend_pos_driven(bend_driver_out_bend, aux_joint):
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