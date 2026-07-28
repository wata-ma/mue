joint_suffix = {
    "influence" : "_inf",
    "rig": "_rig"
}
parts = {"hip": "hip",
         "spine": "spine",
         "neck": "neck",
         "head": "head",
         
         "shoulder": "shoulder",
         "arm": "arm",
         "upper_arm": "upperArm",
         "lower_arm": "lowerArm",
         "hand": "hand",
         
         "thumb": "thumb",
         "index": "index",
         "middle": "middle",
         "ring": "ring",
         "pinky": "pinky",
         
         "leg": "leg",
         "upper_leg": "upperLeg",
         "lower_leg": "lowerLeg",
         "foot": "foot",
         "toe": "toe",
         }

side_suffix = {"left": "_l",
               "right": "_r",
               "center": ""}

controller_function_suffix = {"rig": "_rig",
                              "fk": "_fk",
                              "ik": "_ik",
                              "pole_vector": "_pv",
                              "fk_ik_switch": "_fkIkSwitch"}

type_suffix = {"joint": "_jnt",
               "controller": "_ctrl",
               "constraint": "_cons",
               "ik_handle": "_ikHandle",
               "ik_effector": "_ikEffector"}

space_node_suffix = "_space"



def swap_side(text: str):
    if "_l" in text:
        return text.replace("_l", "_r")
    elif "_r" in text:
        return text.replace("_r", "_l")
    return text