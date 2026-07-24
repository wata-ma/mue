def mirror_sdk_value():
    ###############################
    # mirror sdk value
    ###############################
    is_right = "R_" in aux.name()
    if is_right:
        if cmds.objExists(aux.name().replace("R_", "L_")):
            sdk_driven_opp = cm.O(sdk_driven.name().replace("R_", "L_"))
            sdk.mirror_sdk_value_behavior(sdk_driven, sdk_driven_opp)
        else:
            pass