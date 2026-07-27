import maya.cmds as cmds

import cymel.main as cm


#################################################################################
# One axis
#################################################################################
def initialize_sdk(driver_attr: cm.Plug, driven_node, s=False, r=False, t=False):
    """ _one axis_

        aux_joint の初期値を mue_sdkDriver.keys[0].keyVector にセットする。

    Args:
        driver_attr (_type_): _description_
        aux_joint (cm.nt.Joint): _description_
    """
    if not s and not r and not t:
        return False
    if s:
        mue_sdk_name = driven_node.name() + "_sdk_scale"
        mue_sdk = cm.O(cmds.createNode("mue_sdkVector", name=mue_sdk_name))
        driver_attr.connectTo(mue_sdk.inputT)
    
        mue_sdk.outVectorX.connectTo(driven_node.sx)
        mue_sdk.outVectorY.connectTo(driven_node.sy)
        mue_sdk.outVectorZ.connectTo(driven_node.sz)
    if r:
        mue_sdk_name = driven_node.name() + "_sdk_rot"
        mue_sdk = cm.O(cmds.createNode("mue_sdkRotate", name=mue_sdk_name))
        driver_attr.connectTo(mue_sdk.inputT)
    
        mue_sdk.outRotateX.connectTo(driven_node.rx)
        mue_sdk.outRotateY.connectTo(driven_node.ry)
        mue_sdk.outRotateZ.connectTo(driven_node.rz)

    if t:
        mue_sdk_name = driven_node.name() + "_sdk_pos"
        mue_sdk = cm.O(cmds.createNode("mue_sdkVector", name=mue_sdk_name))
        driver_attr.connectTo(mue_sdk.inputT)
    
        mue_sdk.outVectorX.connectTo(driven_node.tx)
        mue_sdk.outVectorY.connectTo(driven_node.ty)
        mue_sdk.outVectorZ.connectTo(driven_node.tz)
    
    return mue_sdk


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


def initialize_bend_driven(bend_driver_out_bend, aux_joint, s=False, t=False):
    """ _three axis_

    Args:
        driver_attr (_type_): _description_
        aux_joint (cm.nt.Joint): _description_
    """
    if s:
        mue_sdk_name = aux_joint.name() + "_sdk_scale"
        mue_sdk = cm.O(cmds.createNode("mue_sdkVector", name=mue_sdk_name))
        bend_driver_out_bend.connectTo(mue_sdk.inputT)
    
        mue_sdk.outVectorX.connectTo(aux_joint.sx)
        mue_sdk.outVectorY.connectTo(aux_joint.sy)
        mue_sdk.outVectorZ.connectTo(aux_joint.sz)
    if t:
        mue_sdk_name = aux_joint.name() + "_sdk_pos"
        mue_sdk = cm.O(cmds.createNode("mue_sdkVector", name=mue_sdk_name))
        bend_driver_out_bend.connectTo(mue_sdk.inputT)
    
        mue_sdk.outVectorX.connectTo(aux_joint.tx)
        mue_sdk.outVectorY.connectTo(aux_joint.ty)
        mue_sdk.outVectorZ.connectTo(aux_joint.tz)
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