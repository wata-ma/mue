import maya.cmds as cmds

import cymel.main as cm

from mue_maya_scripts.utils import transform
from mue_maya_scripts.utils import rotation


def create_aux_joint(name, parent):
    aux_jnt = cm.nt.Joint(name=name)
    aux_jnt.setParent(parent)
    cmds.makeIdentity(aux_jnt)
    aux_jnt.t.set((0, 0, 0))
    aux_jnt.jo.set((0, 0, 0))


def initialize_sdk(driver_attr: cm.Plug, aux_joint, s=False, t=False):
    """ aux_joint の初期値を mue_sdkDriver.keys[0].keyVector にセットする。

    Args:
        driver_attr (_type_): _description_
        aux_joint (cm.nt.Joint): _description_
    """
    mue_sdk = cm.O(cmds.createNode("mue_sdkVector"))
    #mue_sdk.keys[0].keyVector.set(init_value)    # [0] が初期値とは限らない。0 < keyT の時もある。
    #mue_sdk.keys[1].get()
    driver_attr.connectTo(mue_sdk.inputT)
    if s:
        mue_sdk.outVectorX.connectTo(aux_joint.sx)
        mue_sdk.outVectorY.connectTo(aux_joint.sy)
        mue_sdk.outVectorZ.connectTo(aux_joint.sz)
    if t:
        mue_sdk.outVectorX.connectTo(aux_joint.tx)
        mue_sdk.outVectorY.connectTo(aux_joint.ty)
        mue_sdk.outVectorZ.connectTo(aux_joint.tz)
    
    return mue_sdk


###############################
# mirror sdk value
###############################
# behavior
# one axis
def mirror_sdk_value(target_sdk, opposite_sdk):
    for i, key in enumerate(opposite_sdk.keys.elements()):
        key_t_opposite = key.keyT.get()
        key_vec_opposite = cm.Vector(key.keyVector.get())
        key_vec = key_vec_opposite.neg()
        target_sdk.keys[i].keyT.set(key_t_opposite)
        target_sdk.keys[i].keyVector.set((key_vec.x, key_vec.y, key_vec.z))