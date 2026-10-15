import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm

from .. import control
from .. rigutils import attribute
from .. rigutils import matrix


ATTR_NAME_ROT = "spaceSwitchRotate"
ATTR_NAME_POS = "spaceSwitchTranslate"

def build_space_switch_rotation_scale(
    control: control.Control,
    space_controls: list,
    default_index=0,
    keyable=True
):

    control_dst = control.dst.name()

    _add_space_switch_attr(
        control,
        space_controls,
        ATTR_NAME_ROT,
        keyable,
        default_index
    )
    choice = cm.O(cmds.createNode("mue_choiceTransform"))
    control.plug(ATTR_NAME_ROT).connectTo(choice.selector) 

    cm_ = cmds.createNode("composeMatrix")
    im = cmds.createNode("inverseMatrix")
    
    cmds.setAttr(cm_ + ".inputRotate", *cmds.getAttr(control_dst + ".jointOrient")[0])
    cmds.connectAttr(cm_ + ".outputMatrix", im + ".inputMatrix")
    
    for index, space_ctrl in enumerate(space_controls, start=1):
        mm = _create_local_space_matrix(control_dst, space_ctrl.name())    
        dm = cmds.createNode("decomposeMatrix")
        cmds.connectAttr(mm+ ".matrixSum", dm + ".inputMatrix")
        cmds.connectAttr(dm + ".outputRotate", choice.name() + f".rotate[{index}]")
        cmds.connectAttr(dm + ".outputScale", choice.name() + f".scale[{index}]")
        cmds.connectAttr(im + ".outputMatrix", mm + ".matrixIn[3]")
    attribute.connect_attr_xyz(choice.name() + ".outRotate", control_dst + ".rotate")
    attribute.connect_attr_xyz(choice.name() + ".outScale", control_dst + ".scale")


def build_space_switch_translation(
    control: control.Control,
    space_controls,
    default_index=0
):
    control_dst = control.dst.name()
    _add_space_switch_attr(
        control,
        space_controls,
        ATTR_NAME_POS,
        True,
        default_index
    )

    choice = cmds.createNode("mue_choiceTransform")
    cmds.connectAttr(control.name() + f".{ATTR_NAME_POS}", choice + ".selector")
    for index, space_ctrl in enumerate(space_controls, start=1):
        # create_local_space_matrix()
        mm = _create_local_space_matrix(control_dst, space_ctrl.name())
    
        dm = cmds.createNode("decomposeMatrix")
        cmds.connectAttr(mm + ".matrixSum", dm + ".inputMatrix")
        cmds.connectAttr(dm + ".outputTranslate", choice + f".translate[{index}]")
    attribute.connect_attr_xyz(choice + ".outTranslate", control_dst + ".translate")


def _add_space_switch_attr(
    control,
    space_controls,
    attr_name,
    keyable,
    default_index
):
    enum_name = ":".join(["defaultSpace"] + [_get_space_label(ctrl) for ctrl in space_controls])
    control.addAttr(
        type="enum",
        enumName=enum_name,
        longName=attr_name,
        keyable=keyable,
        defaultValue=default_index
    )


def _get_space_label(ctrl: control.Control) -> str:
    return ctrl.name().split(":")[-1]


def _create_local_space_matrix(
    control_dst: str,
    space_ctrl: str
) ->str:
    mm = cmds.createNode("multMatrix")
    offset_mat = matrix.offset_matrix(control_dst, space_ctrl)
    cmds.setAttr(mm + ".matrixIn[0]", offset_mat, type="matrix")
    cmds.connectAttr(space_ctrl + ".worldMatrix", mm + ".matrixIn[1]")
    cmds.connectAttr(control_dst + ".parentInverseMatrix", mm + ".matrixIn[2]")
    return mm