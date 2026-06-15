from maya import cmds


from ..utils import node
from ..utils import transform
from ..utils import matrix

# TODO: これを改造して実装する

def build(
    root_ik_joint,
    mid_ik_joint,
    end_ik_joint,
    root_ik_controller,
    mid_ik_controller,
    end_ik_controller,
    pole_vector_controller,
    setup_grp: str
    ):
    """
    limb ikに伸縮性と肘膝固定機能を追加する。
    """
    # create default position nodes
    default_position_node_names = _create_default_position_nodes(root_ik_joint, mid_ik_joint, end_ik_joint)
    cmds.parent(default_position_node_names, setup_grp)
    # default distance
    root_default_node = default_position_node_names[0]
    mid_default_node = default_position_node_names[1]
    end_default_node = default_position_node_names[2]
    default_up_length = "DEFAULT_UP_LENGTH_" + root_ik_joint
    _output_length_in_world_space(root_default_node + ".worldMatrix",
                                  mid_default_node + ".worldMatrix",
                                  default_up_length)
    default_low_length = "DEFAULT_LOW_LENGTH_" + root_ik_joint
    _output_length_in_world_space(mid_default_node + ".worldMatrix",
                                  end_default_node + ".worldMatrix",
                                  default_low_length)
    default_full_length = "DEFAULT_FULL_LENGTH_" + root_ik_joint
    _add_length(default_up_length, default_low_length, default_full_length)
    # ik length

    ####################################################################################

    root_translate_world_space = "TRANSLATE_WORLD_SPACE_MM_" + root_ik_controller
    pv_translate_world_space = "TRANSLATE_WORLD_SPACE_MM_" + pole_vector_controller
    ik_up_length = "IK_UP_LENGTH_" + root_ik_joint
    

    cmds.createNode("multMatrix", name=root_translate_world_space, skipSelect=True)
    compose_translation_matrix_name1 = "COMPOSE_TRANSLATION_MATRIX_" + root_ik_controller
    #matrix.localize_translation_matrix_in_world_space(transform1, output_translate_world_matrix_name1)
    matrix.compose_translation_matrix(root_ik_controller, compose_translation_matrix_name1)
    cmds.connectAttr(compose_translation_matrix_name1 + ".outputMatrix", root_translate_world_space + ".matrixIn[0]")
    cmds.connectAttr(root_ik_controller + ".parentMatrix", root_translate_world_space + ".matrixIn[1]")


    
    cmds.createNode("multMatrix", name=pv_translate_world_space, skipSelect=True)
    compose_translation_matrix_name2 = "COMPOSE_TRANSLATION_MATRIX_" + pole_vector_controller
    #matrix.localize_translation_matrix_in_world_space(transform2, output_translate_world_matrix_name2)
    matrix.compose_translation_matrix(pole_vector_controller, compose_translation_matrix_name2)
    cmds.connectAttr(compose_translation_matrix_name2 + ".outputMatrix", pv_translate_world_space + ".matrixIn[0]")
    cmds.connectAttr(pole_vector_controller + ".parentMatrix", pv_translate_world_space + ".matrixIn[1]")
    
    cmds.createNode("distanceBetween", name=ik_up_length, skipSelect=True)
    cmds.connectAttr(root_translate_world_space + ".matrixSum", ik_up_length + ".inMatrix1")
    cmds.connectAttr(pv_translate_world_space + ".matrixSum", ik_up_length + ".inMatrix2")


    ####################################################################################
    ik_low_length = "IK_LOW_LENGTH_" + root_ik_joint
    end_translate_world_space = "TRANSLATE_WORLD_SPACE_MM_" + end_ik_controller



    cmds.createNode("multMatrix", name=end_translate_world_space, skipSelect=True)
    compose_translation_matrix_name3 = "COMPOSE_TRANSLATION_MATRIX_" + end_ik_controller
    #matrix.localize_translation_matrix_in_world_space(transform2, output_translate_world_matrix_name2)
    matrix.compose_translation_matrix(end_ik_controller, compose_translation_matrix_name3)
    cmds.connectAttr(compose_translation_matrix_name3 + ".outputMatrix", end_translate_world_space + ".matrixIn[0]")
    cmds.connectAttr(end_ik_controller + ".parentMatrix", end_translate_world_space + ".matrixIn[1]")
    

    
    cmds.createNode("distanceBetween", name=ik_low_length, skipSelect=True)
    cmds.connectAttr(pv_translate_world_space + ".matrixSum", ik_low_length + ".inMatrix1")
    cmds.connectAttr(end_translate_world_space + ".matrixSum", ik_low_length + ".inMatrix2")
    ####################################################################################
    
    ik_root_to_end_length = "IK_ROOT_TO_END_" + root_ik_joint
    cmds.createNode("distanceBetween", name=ik_root_to_end_length, skipSelect=True)
    cmds.connectAttr(root_translate_world_space + ".matrixSum", ik_root_to_end_length + ".inMatrix1")
    cmds.connectAttr(end_translate_world_space + ".matrixSum", ik_root_to_end_length + ".inMatrix2")

    # stretch multiplier
    stretch_multiplier = "STRETCH_MULTIPLIER_" + root_ik_joint
    _stretch_multiplier(stretch_multiplier,
                        ik_root_to_end_length,
                        default_full_length)

    # can stretch
    can_stretch = "CAN_STRETCH_" + root_ik_joint
    _can_stretch(can_stretch, ik_root_to_end_length, default_full_length, stretch_multiplier)

    cmds.addAttr(end_ik_controller, longName="stretch", attributeType="enum", enumName="off:on", keyable=True)

    # choice stretch or not
    choice_stretch_or_not = "CHOICE_STRETCH_OR_NOT_" + root_ik_joint
    _choice_stretch_or_not(choice_stretch_or_not, end_ik_controller, can_stretch)

    # upper stretch
    stretch_up = "STRETCH_UP_" + root_ik_joint
    cmds.addAttr(root_ik_controller, longName="stretchScaleX", defaultValue=1, attributeType="double", keyable=True)
    node.create("multiplyDivide", stretch_up)
    cmds.connectAttr(root_ik_controller + ".stretchScaleX", stretch_up + ".input1X")
    cmds.connectAttr(choice_stretch_or_not + ".outScaleX", stretch_up + ".input2X")

    # lower stretch
    stretch_low = "STRETCH_LOW_" + root_ik_joint
    cmds.addAttr(mid_ik_controller, longName="stretchScaleX", defaultValue=1, attributeType="double", keyable=True)
    node.create("multiplyDivide", stretch_low)
    cmds.connectAttr(mid_ik_controller + ".stretchScaleX", stretch_low + ".input1X")
    cmds.connectAttr(choice_stretch_or_not + ".outScaleX", stretch_low + ".input2X")

    # lock
    cmds.addAttr(pole_vector_controller, longName="lock", attributeType="enum", enumName="off:on", keyable=True)

    lock_value = "LOCK_VALUE_" + root_ik_joint
    _lock_value(lock_value, ik_up_length, ik_low_length, default_up_length, default_low_length)

    # choice lock up or not
    choice_lock_up_or_not = "CHOICE_LOCK_UP_OR_NOT_" + root_ik_joint
    node.create("wm_choiceTransformAttr", choice_lock_up_or_not)
    cmds.connectAttr(stretch_up + ".outputX", choice_lock_up_or_not + ".scale[0].scaleX")
    cmds.connectAttr(lock_value + ".outputX", choice_lock_up_or_not + ".scale[1].scaleX")
    cmds.connectAttr(pole_vector_controller + ".lock", choice_lock_up_or_not+ ".selector")

    # choice lock low or not
    choice_lock_low_or_not = "CHOICE_LOCK_LOW_OR_NOT_" + root_ik_joint
    node.create("wm_choiceTransformAttr", choice_lock_low_or_not)
    cmds.connectAttr(stretch_low + ".outputX", choice_lock_low_or_not + ".scale[0].scaleX")
    cmds.connectAttr(lock_value + ".outputY", choice_lock_low_or_not + ".scale[1].scaleX")
    cmds.connectAttr(pole_vector_controller + ".lock", choice_lock_low_or_not+ ".selector")

    cmds.connectAttr(choice_lock_up_or_not + ".outScaleX", root_ik_joint + ".scaleX")
    cmds.connectAttr(choice_lock_low_or_not + ".outScaleX", mid_ik_joint + ".scaleX")


def _create_default_position_nodes(root_ik_joint, mid_ik_joint, end_ik_joint):
    ik_joints = (root_ik_joint, mid_ik_joint, end_ik_joint)
    default_position_node_names = [ik_joint + "_defaultPosition" for ik_joint in ik_joints]
    for ik_joint, default_position_node_name in zip(ik_joints, default_position_node_names):
        transform.duplicate_transform(ik_joint, name=default_position_node_name)
        cmds.parent(default_position_node_name, world=True)
        # TODO default nodes の階層はどうするの
    return default_position_node_names
        
        
def _output_length_in_world_space(
    transform1_world_matrix_attr,
    transform2_world_matrix_attr,
    output_length_name
    ):
        cmds.createNode("distanceBetween", name=output_length_name, skipSelect=True)
        cmds.connectAttr(transform1_world_matrix_attr, output_length_name + ".inMatrix1")
        cmds.connectAttr(transform2_world_matrix_attr, output_length_name + ".inMatrix2")

def _add_length(
    length_node1,
    length_node2,
    out_put_added_length_name
    ):
    cmds.createNode("addDoubleLinear", name=out_put_added_length_name, skipSelect=True)
    cmds.connectAttr(length_node1 + ".distance", out_put_added_length_name + ".input1")
    cmds.connectAttr(length_node2 + ".distance", out_put_added_length_name + ".input2")


def _output_length_in_translate_world_space(
    transform1,
    transform2,
    output_translate_world_matrix_name1,
    output_translate_world_matrix_name2,
    output_length_name
    ):
    cmds.createNode("multMatrix", name=output_translate_world_matrix_name1, skipSelect=True)
    compose_translation_matrix_name1 = "COMPOSE_TRANSLATION_MATRIX_" + transform1
    #matrix.localize_translation_matrix_in_world_space(transform1, output_translate_world_matrix_name1)

    matrix.compose_translation_matrix(transform1, compose_translation_matrix_name1)
    cmds.connectAttr(compose_translation_matrix_name1 + ".outputMatrix", output_translate_world_matrix_name1 + ".matrixIn[0]")
    cmds.connectAttr(transform1 + ".parentMatrix", output_translate_world_matrix_name1 + ".matrixIn[1]")
    
    

    cmds.createNode("multMatrix", name=output_translate_world_matrix_name2, skipSelect=True)
    compose_translation_matrix_name2 = "COMPOSE_TRANSLATION_MATRIX_" + transform2
    #matrix.localize_translation_matrix_in_world_space(transform2, output_translate_world_matrix_name2)
    
    matrix.compose_translation_matrix(transform2, compose_translation_matrix_name1)
    cmds.connectAttr(compose_translation_matrix_name2 + ".outputMatrix", output_translate_world_matrix_name2 + ".matrixIn[0]")
    cmds.connectAttr(transform2 + ".parentMatrix", output_translate_world_matrix_name2 + ".matrixIn[1]")

    cmds.createNode("distanceBetween", name=output_length_name, skipSelect=True)
    cmds.connectAttr(output_translate_world_matrix_name1 + ".matrixSum", output_length_name + ".inMatrix1")
    cmds.connectAttr(output_translate_world_matrix_name2 + ".matrixSum", output_length_name + ".inMatrix2")


def _stretch_multiplier(stretch_multiplier_name,
                        ik_root_to_end_length,
                        default_full_length
                        ):
    cmds.createNode("multiplyDivide", name=stretch_multiplier_name, skipSelect=True)
    cmds.setAttr(stretch_multiplier_name + ".operation", 2)
    cmds.connectAttr(ik_root_to_end_length + ".distance", stretch_multiplier_name + ".input1X")
    cmds.connectAttr(default_full_length + ".output", stretch_multiplier_name + ".input2X")

def _can_stretch(can_stretch_name,
                ik_root_to_end_length,
                default_full_length,
                stretchMultiplier
                ):
    """
    デフォルトジョイントの全長と\n
    upperIkからendIkの長さの比率を調べる。\n
    1より大きければ、ストレッチできる。\n
    1より小さければ、ストレッチできない。\n
    
    Args:
        ikDistanceUpperToEnd (str): distanceBetween
        defaultDistanceFull (str): distanceBetween
        stretchMultiplier (str): multiplyDivide
        side_suffix (str): L, R, C
        armOrLeg (str): arm, leg

    Returns:
        str: conditionNode
    """
    cmds.createNode("condition", name=can_stretch_name, skipSelect=True)
    cmds.setAttr(can_stretch_name + ".operation", 2)
    cmds.connectAttr(ik_root_to_end_length + ".distance", can_stretch_name + ".firstTerm")
    cmds.connectAttr(default_full_length + ".output", can_stretch_name + ".secondTerm")
    cmds.connectAttr(stretchMultiplier + ".outputX", can_stretch_name + ".colorIfTrueR")


def _choice_stretch_or_not(
    choice_stretch_or_not_name,
    ik_end_controller,
    can_stretch
    ):
    """
    endControllerに追加されたアトリビュートで、ストレッチするかどうかを\n
    選択できるように設定する。
    """
    cmds.createNode("wm_choiceTransformAttr", name=choice_stretch_or_not_name, skipSelect=True)
    cmds.connectAttr(ik_end_controller + ".stretch", choice_stretch_or_not_name + ".selector")
    cmds.connectAttr(can_stretch + ".outColorR", choice_stretch_or_not_name + ".scale[1].scaleX")
    cmds.setAttr(choice_stretch_or_not_name + ".scale[0].scaleX", 1)


def _lock_value(
    lock_value_name,
    ik_up_length,
    ik_low_length,
    default_up_length,
    default_low_length
    ):
    node.create("multiplyDivide", lock_value_name)
    cmds.setAttr(lock_value_name + ".operation", 2)
    cmds.connectAttr(ik_up_length + ".distance", lock_value_name + ".input1X")
    cmds.connectAttr(ik_low_length + ".distance", lock_value_name + ".input1Y")
    cmds.connectAttr(default_up_length + ".distance", lock_value_name + ".input2X")
    cmds.connectAttr(default_low_length + ".distance", lock_value_name + ".input2Y")
