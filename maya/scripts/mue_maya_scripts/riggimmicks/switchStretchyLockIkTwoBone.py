from maya import cmds

from mue_maya_scripts.dependencies import cymel as cm


def distance_ik(ctrl_root, ctrl_pv):
    
    # root to pv
    dist_from_root_to_pv = cm.O(cmds.createNode("distanceBetween", skipSelect=True))
    ctrl_root.matrixSum.connectTo(dist_from_root_to_pv.inMatrix1)
    ctrl_pv.matrixSum.connectTo(dist_from_root_to_pv.inMatrix2)
    return dist_from_root_to_pv


def compute_stretchy_value(
        attr_choice_stretchy_or_not,
        attr_stretchy_up,
        attr_stretchy_low,
        
        dist_root_to_end_ik,
        
        len_limb_default,
        identity_node):
    """
    return stretch_up.outputX: cm.Plug, stretch_low.outputX: cm.Plug
    """
    ####################################
    # compute scale x value
    ####################################
    # stretch multiplier
    stretch_multiplier = _stretch_multiplier(dist_root_to_end_ik, len_limb_default)

    # can stretch
    can_stretch = _can_stretch(dist_root_to_end_ik, len_limb_default, stretch_multiplier)

    # choice stretch or not
    choice_stretch_or_not = _choice_stretch_or_not(
        attr_choice_stretchy_or_not,
        can_stretch,
        identity_node)


    # upper stretch
    stretch_up = cm.O(cmds.createNode("multiplyDivide"))
    attr_stretchy_up.connectTo(stretch_up.input1X)
    choice_stretch_or_not.outScaleX.connectTo(stretch_up.input2X)

    # lower stretch
    stretch_low = cm.O(cmds.createNode("multiplyDivide"))
    attr_stretchy_low.connectTo(stretch_low.input1X)
    choice_stretch_or_not.outScaleX.connectTo(stretch_low.input2X)

    return stretch_up.outputX, stretch_low.outputX


def compute_lock_value(
        attr_output_stretch_up,
        attr_output_stretch_low,

        attr_lock_or_not,
        
        dist_root_to_pv_ik,
        dist_pv_to_end_ik,
        
        len_limb_up_default: float,
        len_limb_low_default: float):


    # lock
    lock_value = _lock_value(dist_root_to_pv_ik, dist_pv_to_end_ik, len_limb_up_default, len_limb_low_default)
    # choice lock up or not
    choice_lock_up_or_not = cm.O(cmds.createNode("mue_choiceTransform"))
    attr_output_stretch_up.connectTo(choice_lock_up_or_not.scale[0].scaleX)
    lock_value.outputX.connectTo(choice_lock_up_or_not.scale[1].scaleX)
    attr_lock_or_not.connectTo(choice_lock_up_or_not.selector)
    # choice lock low or not
    choice_lock_low_or_not = cm.O(cmds.createNode("mue_choiceTransform"))
    attr_output_stretch_low.connectTo(choice_lock_low_or_not.scale[0].scaleX)
    lock_value.outputY.connectTo(choice_lock_low_or_not.scale[1].scaleX)
    attr_lock_or_not.connectTo(choice_lock_low_or_not.selector)
    return choice_lock_up_or_not.outScaleX, choice_lock_low_or_not.outScaleX



def _stretch_multiplier(ik_root_to_end_length,
                        default_full_length: float
                        ):
    md = cm.O(cmds.createNode("multiplyDivide"))
    cmds.setAttr(md.name() + ".operation", 2)
    ik_root_to_end_length.distance.connectTo(md.input1X)
    md.input2X.set(default_full_length)
    return md


def _can_stretch(ik_root_to_end_length,
                 default_full_length: float,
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
    can_stretch_name = cm.O(cmds.createNode("condition"))
    can_stretch_name.operation.set(2)
    ik_root_to_end_length.distance.connectTo(can_stretch_name.firstTerm)
    can_stretch_name.secondTerm.set(default_full_length)
    stretchMultiplier.outputX.connectTo(can_stretch_name.colorIfTrueR)
    return can_stretch_name


def _choice_stretch_or_not(
    attr_stretch_or_not,
    can_stretch,
    identity_node
    ):
    """
    endControllerに追加されたアトリビュートで、ストレッチするかどうかを\n
    選択できるように設定する。
    """
    choice_stretch_or_not_name = cm.O(cmds.createNode("mue_choiceTransform"))
    attr_stretch_or_not.connectTo(choice_stretch_or_not_name.selector)
    #identity_node.sx.connectTo(choice_stretch_or_not_name.scale[0].scaleX)
    can_stretch.outColorR.connectTo(choice_stretch_or_not_name.scale[1].scaleX)
    return choice_stretch_or_not_name
    

def _lock_value(
    ik_up_length,
    ik_low_length,
    default_up_length: float,
    default_low_length: float
    ):
    lock_value_name = cm.O(cmds.createNode("multiplyDivide"))
    lock_value_name.operation.set(2)
    ik_up_length.distance.connectTo(lock_value_name.input1X)
    ik_low_length.distance.connectTo(lock_value_name.input1Y)
    
    lock_value_name.input2X.set(default_up_length)
    lock_value_name.input2Y.set(default_low_length)
    return lock_value_name


def build(
    root_ik_joint,
    mid_ik_joint,
    end_ik_joint,
    
    root_ik_controller,
    mid_ik_controller,
    end_ik_controller,
    pole_vector_controller,
    identity_node,
    eff=None
    ):
    """
    limb ikに伸縮性と肘膝固定機能を追加する。
    """
    cmds.addAttr(end_ik_controller, longName="stretch", attributeType="enum", enumName="off:on", keyable=True, defaultValue=1)
    cmds.addAttr(root_ik_controller, longName="stretchUp", defaultValue=1, attributeType="double", keyable=True)
    cmds.addAttr(mid_ik_controller, longName="stretchLow", defaultValue=1, attributeType="double", keyable=True)
    
    cmds.addAttr(pole_vector_controller, longName="lock", attributeType="enum", enumName="off:on", keyable=True)
    
    attr_stretch_or_not = cm.Plug(end_ik_controller + ".stretch")
    attr_stretch_up = cm.Plug(root_ik_controller + ".stretchUp")
    attr_stretch_low = cm.Plug(mid_ik_controller + ".stretchLow")

    attr_lock_or_not = cm.Plug(pole_vector_controller + ".lock")

    # stretchy
    default_up_length = abs(mid_ik_joint.tx.get())
    default_low_length = abs(end_ik_joint.tx.get())
    default_full_length = abs(mid_ik_joint.tx.get() + end_ik_joint.tx.get())
    # ik length
    if eff:
        dist_ik_root_to_end = distance_ik(root_ik_controller, eff)
    else:
        dist_ik_root_to_end = distance_ik(root_ik_controller, end_ik_controller)
    attr_out_stretch_up, attr_out_stretch_low = compute_stretchy_value(
        attr_stretch_or_not,
        attr_stretch_up,
        attr_stretch_low,
        dist_ik_root_to_end,
        default_full_length,
        identity_node)

    dist_root_to_pv = distance_ik(root_ik_controller, pole_vector_controller)
    if eff:
        dist_pv_to_end = distance_ik(pole_vector_controller, eff)
    else:
        dist_pv_to_end = distance_ik(pole_vector_controller, end_ik_controller)
    attr_out_sx_root, attr_out_sx_mid = compute_lock_value(
        attr_out_stretch_up,
        attr_out_stretch_low,
        attr_lock_or_not,

        dist_root_to_pv,
        dist_pv_to_end,

        default_up_length,
        default_low_length)
    
    attr_out_sx_root.connectTo(root_ik_joint.scaleX)
    attr_out_sx_mid.connectTo(mid_ik_joint.scaleX)
