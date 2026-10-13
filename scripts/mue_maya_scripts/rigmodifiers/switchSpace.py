from maya import cmds

from ..rigutils import attribute
from ..rigutils import matrix
from ..rigutils import node


def build(
    control: str,
    default_space: str,
    space_controls,
    default_rotation_source: str,
    default_index: int = 0,
):
    driven = cmds.listRelatives(control, parent=True)[0]

    attr_name = "spaceSwitch"

    # TODO:
    # space_controls に namespace が含まれている場合、
    # enum の表示名として不適切になる。
    enum_name = ":".join([default_space] + space_controls)

    cmds.addAttr(
        control,
        attributeType="enum",
        enumName=enum_name,
        longName=attr_name,
        keyable=True,
        defaultValue=default_index,
    )

    rotation_choice = (
        "choice_" + control + "_R_localized_spaces"
    )

    node.create(
        "mue_choiceTransform",
        rotation_choice,
    )

    cmds.connectAttr(
        control + f".{attr_name}",
        rotation_choice + ".selector",
    )

    translation_choice = (
        "choice_" + control + "_T_localized_spaces"
    )

    node.create(
        "mue_choiceTransform",
        translation_choice,
    )

    cmds.connectAttr(
        control + f".{attr_name}",
        translation_choice + ".selector",
    )

    # ------------------------------------------------------------------
    # Default rotation space
    # ------------------------------------------------------------------

    cmds.setAttr(
        rotation_choice + ".scale[0].scaleX",
        1,
    )
    cmds.setAttr(
        rotation_choice + ".scale[0].scaleY",
        1,
    )
    cmds.setAttr(
        rotation_choice + ".scale[0].scaleZ",
        1,
    )

    cmds.connectAttr(
        default_rotation_source + ".rotate",
        rotation_choice + ".rotate[0]",
    )

    # ------------------------------------------------------------------
    # Default translation space
    # ------------------------------------------------------------------

    cmds.setAttr(
        translation_choice + ".translate[0].translateX",
        cmds.getAttr(driven + ".translateX"),
    )
    cmds.setAttr(
        translation_choice + ".translate[0].translateY",
        cmds.getAttr(driven + ".translateY"),
    )
    cmds.setAttr(
        translation_choice + ".translate[0].translateZ",
        cmds.getAttr(driven + ".translateZ"),
    )

    # ------------------------------------------------------------------
    # Joint orient inverse matrix
    # ------------------------------------------------------------------

    compose_matrix = cmds.createNode("composeMatrix")
    inverse_matrix = cmds.createNode("inverseMatrix")

    cmds.setAttr(
        compose_matrix + ".inputRotate",
        *cmds.getAttr(driven + ".jointOrient")[0],
    )

    cmds.connectAttr(
        compose_matrix + ".outputMatrix",
        inverse_matrix + ".inputMatrix",
    )

    # ------------------------------------------------------------------
    # Rotation spaces
    # ------------------------------------------------------------------

    for index, space_control in enumerate(
        space_controls,
        start=1,
    ):
        mult_matrix = (
            "localize_R_"
            + control
            + "_in_"
            + space_control
        )

        cmds.createNode(
            "multMatrix",
            name=mult_matrix,
        )

        offset_matrix = matrix.offset_matrix(
            driven,
            space_control,
        )

        cmds.setAttr(
            mult_matrix + ".matrixIn[0]",
            offset_matrix,
            type="matrix",
        )

        cmds.connectAttr(
            space_control + ".worldMatrix",
            mult_matrix + ".matrixIn[1]",
        )

        cmds.connectAttr(
            driven + ".parentInverseMatrix",
            mult_matrix + ".matrixIn[2]",
        )

        decompose_matrix = cmds.createNode(
            "decomposeMatrix"
        )

        cmds.connectAttr(
            mult_matrix + ".matrixSum",
            decompose_matrix + ".inputMatrix",
        )

        cmds.connectAttr(
            decompose_matrix + ".outputRotate",
            rotation_choice + f".rotate[{index}]",
        )

        cmds.connectAttr(
            inverse_matrix + ".outputMatrix",
            mult_matrix + ".matrixIn[3]",
        )

    # ------------------------------------------------------------------
    # Translation spaces
    # ------------------------------------------------------------------

    for index, space_control in enumerate(
        space_controls,
        start=1,
    ):
        mult_matrix = (
            "localize_T_"
            + control
            + "_in_"
            + space_control
        )

        cmds.createNode(
            "multMatrix",
            name=mult_matrix,
        )

        offset_matrix = matrix.offset_matrix(
            driven,
            space_control,
        )

        cmds.setAttr(
            mult_matrix + ".matrixIn[0]",
            offset_matrix,
            type="matrix",
        )

        cmds.connectAttr(
            space_control + ".worldMatrix",
            mult_matrix + ".matrixIn[1]",
        )

        cmds.connectAttr(
            driven + ".parentInverseMatrix",
            mult_matrix + ".matrixIn[2]",
        )

        decompose_matrix = cmds.createNode(
            "decomposeMatrix"
        )

        cmds.connectAttr(
            mult_matrix + ".matrixSum",
            decompose_matrix + ".inputMatrix",
        )

        cmds.connectAttr(
            decompose_matrix + ".outputTranslate",
            translation_choice + f".translate[{index}]",
        )

    attribute.connect_attr_xyz(
        rotation_choice + ".outRotate",
        driven + ".rotate",
    )

    attribute.connect_attr_xyz(
        translation_choice + ".outTranslate",
        driven + ".translate",
    )


def build_rotation(
    control: str,
    default_space: str,
    space_controls,
    default_rotation_source: str,
    default_index=0,
    keyable=True,
):
    driven = cmds.listRelatives(control, parent=True)[0]

    attr_name = "spaceSwitchRotate"

    # TODO:
    # space_controls に namespace が含まれている場合、
    # enum の表示名として不適切になる。
    enum_name = ":".join([default_space] + space_controls)

    cmds.addAttr(
        control,
        attributeType="enum",
        enumName=enum_name,
        longName=attr_name,
        keyable=keyable,
        defaultValue=default_index,
    )

    choice = "choice_" + control + "_r_localized_spaces"
    node.create("mue_choiceTransform", choice)

    cmds.connectAttr(
        control + f".{attr_name}",
        choice + ".selector",
    )

    # Default space
    cmds.connectAttr(
        default_rotation_source + ".rotate",
        choice + ".rotate[0]",
    )

    cmds.setAttr(choice + ".scale[0].scaleX", 1)
    cmds.setAttr(choice + ".scale[0].scaleY", 1)
    cmds.setAttr(choice + ".scale[0].scaleZ", 1)

    # Joint orient inverse matrix
    compose_matrix = cmds.createNode("composeMatrix")
    inverse_matrix = cmds.createNode("inverseMatrix")

    cmds.setAttr(
        compose_matrix + ".inputRotate",
        *cmds.getAttr(driven + ".jointOrient")[0],
    )

    cmds.connectAttr(
        compose_matrix + ".outputMatrix",
        inverse_matrix + ".inputMatrix",
    )

    for index, space_control in enumerate(space_controls, start=1):
        mult_matrix = (
            "localize_"
            + control
            + "_r_in_"
            + space_control
        )

        cmds.createNode(
            "multMatrix",
            name=mult_matrix,
        )

        offset_matrix = matrix.offset_matrix(
            driven,
            space_control,
        )

        cmds.setAttr(
            mult_matrix + ".matrixIn[0]",
            offset_matrix,
            type="matrix",
        )

        cmds.connectAttr(
            space_control + ".worldMatrix",
            mult_matrix + ".matrixIn[1]",
        )

        cmds.connectAttr(
            driven + ".parentInverseMatrix",
            mult_matrix + ".matrixIn[2]",
        )

        decompose_matrix = cmds.createNode(
            "decomposeMatrix"
        )

        cmds.connectAttr(
            mult_matrix + ".matrixSum",
            decompose_matrix + ".inputMatrix",
        )

        cmds.connectAttr(
            decompose_matrix + ".outputRotate",
            choice + f".rotate[{index}]",
        )

        cmds.connectAttr(
            inverse_matrix + ".outputMatrix",
            mult_matrix + ".matrixIn[3]",
        )

    attribute.connect_attr_xyz(
        choice + ".outRotate",
        driven + ".rotate",
    )

    attribute.connect_attr_xyz(
        choice + ".outScale",
        driven + ".scale",
    )


def build_translation(
    control: str,
    default_space: str,
    space_controls,
    default_index=0,
):
    driven = cmds.listRelatives(control, parent=True)[0]

    attr_name = "spaceSwitchTranslate"

    # TODO:
    # space_controls に namespace が含まれている場合、
    # enum の表示名として不適切になる。
    enum_name = ":".join([default_space] + space_controls)

    cmds.addAttr(
        control,
        attributeType="enum",
        enumName=enum_name,
        longName=attr_name,
        keyable=True,
        defaultValue=default_index,
    )

    choice = "choice_" + control + "_t_localized_spaces"
    node.create("mue_choiceTransform", choice)

    cmds.connectAttr(
        control + f".{attr_name}",
        choice + ".selector",
    )

    # Default space
    cmds.setAttr(
        choice + ".translate[0].translateX",
        cmds.getAttr(driven + ".translateX"),
    )
    cmds.setAttr(
        choice + ".translate[0].translateY",
        cmds.getAttr(driven + ".translateY"),
    )
    cmds.setAttr(
        choice + ".translate[0].translateZ",
        cmds.getAttr(driven + ".translateZ"),
    )

    for index, space_control in enumerate(space_controls, start=1):
        mult_matrix = (
            "localize_"
            + control
            + "_t_in_"
            + space_control
        )

        cmds.createNode(
            "multMatrix",
            name=mult_matrix,
        )

        offset_matrix = matrix.offset_matrix(
            driven,
            space_control,
        )

        cmds.setAttr(
            mult_matrix + ".matrixIn[0]",
            offset_matrix,
            type="matrix",
        )

        cmds.connectAttr(
            space_control + ".worldMatrix",
            mult_matrix + ".matrixIn[1]",
        )

        cmds.connectAttr(
            driven + ".parentInverseMatrix",
            mult_matrix + ".matrixIn[2]",
        )

        decompose_matrix = cmds.createNode(
            "decomposeMatrix"
        )

        cmds.connectAttr(
            mult_matrix + ".matrixSum",
            decompose_matrix + ".inputMatrix",
        )

        cmds.connectAttr(
            decompose_matrix + ".outputTranslate",
            choice + f".translate[{index}]",
        )

    attribute.connect_attr_xyz(
        choice + ".outTranslate",
        driven + ".translate",
    )