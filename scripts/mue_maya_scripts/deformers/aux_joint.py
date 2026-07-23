import maya.cmds as cmds

import cymel.main as cm

def create(name, parent):
    aux_jnt = cm.nt.Joint(name=name)
    aux_jnt_offset = cm.nt.Joint(name=name + "_offset")
    aux_jnt.setParent(aux_jnt_offset)
    aux_jnt_offset.setParent(parent)
    cmds.makeIdentity(aux_jnt_offset)

    is_right = "R_" in aux_jnt.name()
    if is_right:
        if cmds.objExists(aux_jnt.name().replace("R_", "L_")):
            offset_opp = aux_jnt_offset.name().replace("R_", "L_")
            x, y, z = cmds.xform(offset_opp, q=True, ws=True, t=True)
            cmds.xform(aux_jnt_offset, ws=True, t=(-x, y, z))
        else:
            aux_jnt_offset.t.set((0, 0, 0))

    else:
        aux_jnt_offset.t.set((0, 0, 0))

    aux_jnt_offset.jo.set((0, 0, 0))
    return aux_jnt



#######################
# sdk rotation driver # 
#######################

########################################################################
# one axis
########################################################################
###############
# helper
###############
# input
driver_node = cm.selection[0]
driver_ry = True
driver_rz = False
driven_t = True
driven_s = False

# compute
aux_helper = helper_joint.build_half_rot_joint(driver_node, None, False, driver_ry, driver_rz)


###############
# sdk
###############
# input
if driver_ry:
    driver_attr = driver_node.ry
elif driver_rz:
    driver_attr = driver_node.rz
name= driver_node.name() + "_fwd_aux"

# compute
aux = create(name, aux_helper)
sdk_driven = sdk.initialize_sdk(driver_attr, aux, driven_s, driven_t)


########################################################################
# three axis
########################################################################

###############
# helper
###############
# input
# driver_node 1 つにつき、helper 1 つ。
driver_node = cm.selection[0]
twist=True


# compute
aux_helper = helper_joint.build_half_bend_joint(driver_node, twist)


###############
# sdk
###############
# input
driver_ry = True
driver_rz = False
driven_t = True
driven_s = False
name= driver_node.name() + "_fwd_aux"


# compute
aux = create(name, aux_helper)
sdk_driver = sdk.initialize_bend_driver(driver_node, driver_ry, driver_rz)
sdk_driven = sdk.initialize_bend_driven(sdk_driver, aux, driven_s, driven_t)


########################################################################
# mirror sdk value
########################################################################
is_right = "R_" in aux.name()
if is_right:
    if cmds.objExists(aux.name().replace("R_", "L_")):
        sdk_driven_opp = cm.O(sdk_driven.name().replace("R_", "L_"))
        sdk.mirror_sdk_value_behavior(sdk_driven, sdk_driven_opp)
    else:
        pass