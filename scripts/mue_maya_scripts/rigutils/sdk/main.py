from typing import Literal

import maya.cmds as cmds

import cymel.main as cm

from . import settings as sdk_settings
#################################################################################
# One axis
#################################################################################
def initialize_sdk(driver_attr: cm.Plug, aux, s=False, r=False, t=False):
    """ _one axis_

        aux_joint の初期値を mue_sdkDriver.keys[0].keyVector にセットする。

    Args:
        driver_attr (_type_): _description_
        aux_joint (cm.nt.Joint): _description_
    """
    if not s and not r and not t:
        return False
    if s or t:
        return _initialize_sdk_vector_driven(driver_attr, aux, s, t)
    if r:
        return _initialize_sdk_rot_driven(driver_attr, aux)


def _initialize_sdk_rot_driven(driver_attr, aux):
    sdk_name = aux.name() + "_sdk_rot_" + driver_attr.name().replace(".", "_")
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
        sdk_settings.DriverType.ONE_AXIS_ROT,
        "r")
    
    if not aux.rx.isDestination():
        sdk_node.outRotateX.connectTo(aux.rx)
        sdk_node.outRotateY.connectTo(aux.ry)
        sdk_node.outRotateZ.connectTo(aux.rz)
        return sdk_node
    else:
        # sdk or blendWeighted
        src_node = aux.rx.connections(d=False)[0].node()
        if cmds.nodeType(src_node)== "mue_sdkRotate":


            sdk_node_orig = src_node
            blend_weighted_rot = cm.O(cmds.createNode("mue_blendWeightedRotate"))
            sdk_node_orig.outRotate.connectTo(blend_weighted_rot.plug_("inputs")[0].inputRotate)
            

            sdk_node.outRotate.connectTo(blend_weighted_rot.plug("inputs")[1].inputRotate)
            blend_weighted_rot.outRotateX.connectTo(aux.rx, force=True)
            blend_weighted_rot.outRotateY.connectTo(aux.ry, force=True)
            blend_weighted_rot.outRotateZ.connectTo(aux.rz, force=True)
            return sdk_node

   
        elif cmds.nodeType(src_node) == "mue_blendWeightedRotate":
            blend_weighted_rot_orig = src_node
            i = blend_weighted_rot_orig.plug("inputs").nextAvailable()
            sdk_node.outRotate.connectTo(blend_weighted_rot_orig.plug("inputs")[i].inputRotate)        
            return sdk_node


def _initialize_sdk_vector_driven(driver_attr, driven_node, scale_driven=False, translate_driven=False):
    if scale_driven:
        sdk_suffix = "_sdk_scale_"
        driven_attr_x = driven_node.sx
        driven_attr_y = driven_node.sy
        driven_attr_z = driven_node.sz
        blend_weighted_plugin = "mue_blendWeightedScale"
        blend_weighted_plug_name = "inputScale"
        blend_weighted_out_plug_name = "outScale"
        driven_attr = "s"
        
    elif translate_driven:
        sdk_suffix = "_sdk_pos_"
        driven_attr_x = driven_node.tx
        driven_attr_y = driven_node.ty
        driven_attr_z = driven_node.tz
        blend_weighted_plugin = "mue_blendWeightedVector"
        blend_weighted_plug_name = "inputVector"
        blend_weighted_out_plug_name = "outVector"
        driven_attr = "t"

    sdk_name = driven_node.name() + sdk_suffix + driver_attr.name().replace(".", "_")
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
        sdk_settings.DriverType.ONE_AXIS_ROT,
        driven_attr)
    

    if scale_driven:
        sdk_node.keys[0].keyVector.set((1, 1, 1))
        sdk_node.keys[0].keyT.set(0)
        
        sdk_node.keys[1].keyVector.set((1, 1, 1))
        sdk_node.keys[1].keyT.set(1)
    driver_attr.connectTo(sdk_node.inputT)

    if not driven_attr_x.isDestination():
        sdk_node.outVectorX.connectTo(driven_attr_x)
        sdk_node.outVectorY.connectTo(driven_attr_y)
        sdk_node.outVectorZ.connectTo(driven_attr_z)
        return sdk_node
    else:
        # sdk or blendWeighted
        src_node = driven_attr_x.connections(d=False)[0].node()
        if cmds.nodeType(src_node)== "mue_sdkVector":


            sdk_node_orig = src_node
            blend_weighted_vec = cm.O(cmds.createNode(blend_weighted_plugin))
            sdk_node_orig.outVector.connectTo(blend_weighted_vec.plug("inputs")[0].plug(blend_weighted_plug_name))
            

            sdk_node.outVector.connectTo(blend_weighted_vec.plug("inputs")[1].plug(blend_weighted_plug_name))
            blend_weighted_vec.plug(blend_weighted_out_plug_name + "X").connectTo(driven_attr_x, force=True)
            blend_weighted_vec.plug(blend_weighted_out_plug_name + "Y").connectTo(driven_attr_y, force=True)
            blend_weighted_vec.plug(blend_weighted_out_plug_name + "Z").connectTo(driven_attr_z, force=True)
            return sdk_node

   
        elif cmds.nodeType(src_node) == blend_weighted_plugin:
            blend_weighted_vec_orig = src_node
            i = blend_weighted_vec_orig.plug("inputs").nextAvailable()
            sdk_node.outVector.connectTo(blend_weighted_vec_orig.plug("inputs")[i].plug(blend_weighted_plug_name))
            return sdk_node


        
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


def initialize_bend_driven(bend_driver_out_bend, aux_joint, s=False, r=False, t=False):
    """_summary_

    Args:
        bend_driver_out_bend (_type_): _description_
        aux_joint (_type_): _description_
        s (bool, optional): _description_. Defaults to False.
        r (bool, optional): _description_. Defaults to False.
        t (bool, optional): _description_. Defaults to False.

    Returns:
        Union[cm.nt.Mue_sdkVector, cm.nt.Mue_sdkRotate]: _description_
    """

    # add drivenAttr value

    if s:
        mue_sdk_name = aux_joint.name() + "_sdk_scale"
        mue_sdk = cm.O(cmds.createNode("mue_sdkVector", name=mue_sdk_name))
        bend_driver_out_bend.connectTo(mue_sdk.inputT)
    
        mue_sdk.outVectorX.connectTo(aux_joint.sx)
        mue_sdk.outVectorY.connectTo(aux_joint.sy)
        mue_sdk.outVectorZ.connectTo(aux_joint.sz)
        driven_attr = "s"

    if r:
        mue_sdk_name = aux_joint.name() + "_sdk_rotate"
        mue_sdk = cm.O(cmds.createNode("mue_sdkRotate", name=mue_sdk_name))
        bend_driver_out_bend.connectTo(mue_sdk.inputT)
    
        mue_sdk.outRotateX.connectTo(aux_joint.rx)
        mue_sdk.outRotateY.connectTo(aux_joint.ry)
        mue_sdk.outRotateZ.connectTo(aux_joint.rz)
        driven_attr = "r"
        
    if t:
        mue_sdk_name = aux_joint.name() + "_sdk_pos"
        mue_sdk = cm.O(cmds.createNode("mue_sdkVector", name=mue_sdk_name))
        bend_driver_out_bend.connectTo(mue_sdk.inputT)
    
        mue_sdk.outVectorX.connectTo(aux_joint.tx)
        mue_sdk.outVectorY.connectTo(aux_joint.ty)
        mue_sdk.outVectorZ.connectTo(aux_joint.tz)
        driven_attr = "t"
        
    settings = sdk_settings.Settings()
    settings.add_attr(mue_sdk)
    settings.set_attr(
        mue_sdk,
        sdk_settings.DriverType.THREE_AXIS_ROT,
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


###############################
# export sdk value
###############################

def export(sdk_node, driven_node):
    data = {}
    settings = sdk_settings.Settings()
    driven_attr = sdk_node.plug(settings.drivenAttr).get()
    driver_type = sdk_node.plug(settings.driverType).get()
    driver_axis = get_driver_axis(sdk_node)
    
    if "t" in driven_attr or "s" in driven_attr:
        key_value = get_key_vectors_for_ue(sdk_node, driver_axis)
    if "r" in driven_attr:
        key_value = get_key_rotations_for_ue(sdk_node, driver_axis)
        
    # 3 axis

    
    # driverType と drivenAttr で、ue 側で使用するノードを決める。
    data["driverType"] = driver_type
    data["drivenAttr"] = "t"

    # そのノードの引数。
    data["driverNode"] = get_three_axis_driver_node(sdk_node)
    data["keyT"] = get_key_t_for_ue(sdk_node, driver_axis)
    data["keyValue"] = key_value
    data["axisOrient"] = get_axis_orient(sdk_node)
    data["driverAxis"] = driver_axis
    data["drivenNode"] = driven_node.name()
    
        
def create_sdk_data_one_axis_rot_driver_pos_driven(sdk_node, driven_node, helper_node):
    driver_attr = sdk_node.inputT.source()
    driver_node = driver_attr.node()
    driver_axis = driver_attr.attrName().replace(".r", "")
    data = {}
    data["driverType"] = "oneAxisRotDriver"
    data["drivenAttr"] = "t"
    data["driverNode"] = driver_node.name()
    data["driverAxis"] = driver_axis
    data["drivenNode"] = driven_node.name()
    data["helperNode"] = helper_node.name()
    data["keyTranslation"] = get_key_vectors_for_ue(sdk_node, driver_axis)
    data["keyT"] = get_key_t_for_ue(sdk_node, driver_axis)
    return data


def create_sdk_data_one_axis_rot_driver_rot_driven(sdk_node, driven_node, helper_node):
    driver_attr = sdk_node.inputT.source()
    driver_axis = driver_attr.attrName().replace(".r", "")
    driver_node = driver_attr.node()
    data = {}
    data["driverType"] = "oneAxisRotDriver"
    data["drivenAttr"] = "r"
    data["driverNode"] = driver_node.name()
    data["driverAxis"] = driver_attr
    data["drivenNode"] = driven_node.name()
    data["helperNode"] = helper_node.name()
    data["keyRotation"] = get_key_rotations_for_ue(sdk_node, driver_axis)
    data["keyT"] = get_key_t_for_ue(sdk_node, driver_axis)
    return data


def create_sdk_data_bend_driver_pos_driven(sdk_node):
    data = {}
    driver_axis = get_bend_driver_axis(sdk_node)
    
    data["driverAxis"] = driver_axis
    data["driverNode"] = get_three_axis_driver_node(sdk_node)
    data["drivenAttr"] = "t"
    data["keyTranslation"] = get_key_vectors_for_ue(sdk_node, driver_axis)
    data["keyT"] = get_key_t_for_ue(sdk_node, driver_axis)
    data["axisOrient"] = get_axis_orient(sdk_node)
    return data



def create_sdk_data_bend_driver_rot_driven(sdk_node):
    data = {}    
    bend_axis = get_bend_driver_axis(sdk_node)

    data["driverNode"] = get_three_axis_driver_node(sdk_node)
    data["driverAxis"] = bend_axis
    data["drivenAttr"] = "r"
    data["keyRotation"] = get_key_rotations_for_ue(sdk_node, bend_axis)
    data["keyT"] = get_key_t_for_ue(sdk_node, bend_axis)
    data["axisOrient"] = get_axis_orient(sdk_node)
    return data


def get_key_t_for_ue(sdk_node, driver_axis: Literal["y", "z", "v", "h"]):
    if driver_axis == "y" or driver_axis == "h":
        return [sdk_node.plug(f"keys[{i}].keyT").get() for i in sdk_node.plug(f"keys").indices()]
    return [sdk_node.plug(f"keys[{i}].keyT").get() * -1 for i in sdk_node.plug(f"keys").indices()][::-1]


def get_key_vectors_for_ue(sdk_node, driver_axis: Literal["y", "z", "v", "h"]):
    key_vec_list = []
    for i in sdk_node.plug(f"keys").indices():
        v = cm.Vector(sdk_node.plug(f"keys[{i}].keyVector").get())
        x = v.x
        y = -1 * v.y
        z = v.z
        key_vec_list.append([x, y, z])
    if driver_axis == "y" or driver_axis == "h":
        return key_vec_list
    return key_vec_list[::-1]


def get_key_rotations_for_ue(sdk_node, driver_axis: Literal["y", "z", "v", "h"]):
    key_rot_list = []
    for i in sdk_node.plug(f"keys").indices():
        e = cm.E(sdk_node.plug(f"keys[{i}].keyRotate").get())
        x = e.x
        y = -1 * e.y
        z = -1 * e.z
        key_rot_list.append(cm.E(x, y, z).asD())
    if driver_axis == "y" or driver_axis == "h":
        return key_rot_list
    return key_rot_list[::-1]


def get_bend_driver_axis(sdk_node):
    return sdk_node.plug("inputT").source().longName().replace("outBend", "").lower()

def get_driver_axis(sdk_node):
    settings = sdk_settings.Settings()
    driver_type = sdk_node.plug(settings.driverType).get()

    if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT.value:
        return sdk_node.inputT.source().attrName().replace(".r", "")

    return sdk_node.plug("inputT").source().longName().replace("outBend", "").lower()
    
def get_axis_orient(sdk_node):
    bend_driver_out_bend = sdk_node.plug("inputT").source()
    return cm.E(bend_driver_out_bend.node().axisOrient.get()).asD()


def get_three_axis_driver_node(sdk_node):
    bend_driver_out_bend = sdk_node.plug("inputT").source()
    bend_driver = bend_driver_out_bend.node()
    return bend_driver.plug("rotate").source().node().name()