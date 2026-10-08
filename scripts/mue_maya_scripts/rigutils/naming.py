import re


def swap_side(node_name: str):
    side_token = _find_side_token(node_name)

    if side_token is None:
        return node_name

    if "left" in side_token:
        new_token = side_token.replace("left", "right")

    elif "Left" in side_token:
        new_token = side_token.replace("Left", "Right")

    elif "right" in side_token:
        new_token = side_token.replace("right", "left")

    elif "Right" in side_token:
        new_token = side_token.replace("Right", "Left")

    elif "l" in side_token:
        new_token = side_token.replace("l", "r")

    elif "L" in side_token:
        new_token = side_token.replace("L", "R")

    elif "r" in side_token:
        new_token = side_token.replace("r", "l")

    elif "R" in side_token:
        new_token = side_token.replace("R", "L")

    return node_name.replace(side_token, new_token, 1)


def is_left(node_name: str):
    side_token = _find_side_token(node_name)

    if side_token is None:
        return False

    token = side_token.strip("_")

    return token in {"l", "L", "left", "Left"}


def is_right(node_name: str):
    side_token = _find_side_token(node_name)

    if side_token is None:
        return False

    token = side_token.strip("_")

    return token in {"r", "R", "right", "Right"}


def _find_side_token(node_name: str):
    _SIDE_WORD_PATTERN = re.compile(r"left|right|Left|Right")
    matches = []

    # left / right / Left / Right
    for match in _SIDE_WORD_PATTERN.finditer(node_name):
        token = match.group()
        start, end = match.span()

        prev_char = node_name[start - 1] if start > 0 else ""
        next_char = node_name[end] if end < len(node_name) else ""

        # 左側の境界判定
        if token[0].islower():
            # left / right
            valid_prev = (
                start == 0
                or prev_char == "_"
                or prev_char.isdigit()
            )
        else:
            # Left / Right
            # smallLegLeft のような CamelCase も許可
            valid_prev = (
                start == 0
                or prev_char == "_"
                or prev_char.islower()
                or prev_char.isdigit()
            )

        # 右側の境界判定
        valid_next = (
            end == len(node_name)
            or next_char == "_"
            or next_char.isupper()
            or next_char.isdigit()
        )

        if not valid_prev or not valid_next:
            continue

        result_start = start
        result_end = end

        if prev_char == "_":
            result_start -= 1

        if next_char == "_":
            result_end += 1

        matches.append(node_name[result_start:result_end])

    # l_ / _l_ / _l / L_ / _L_ / _L
    # r / R も同様
    for match in re.finditer(r"[lLrR]", node_name):
        start, end = match.span()

        prev_char = node_name[start - 1] if start > 0 else ""
        next_char = node_name[end] if end < len(node_name) else ""

        # 左側は文字列先頭か "_"
        valid_prev = (
            start == 0
            or prev_char == "_"
        )

        # 右側は文字列末尾か "_"
        valid_next = (
            end == len(node_name)
            or next_char == "_"
        )

        if not valid_prev or not valid_next:
            continue

        result_start = start
        result_end = end

        if prev_char == "_":
            result_start -= 1

        if next_char == "_":
            result_end += 1

        matches.append(node_name[result_start:result_end])

    if len(matches) > 1:
        raise ValueError(
            f"Multiple side tokens found in '{node_name}': {matches}"
        )

    if not matches:
        return None

    return matches[0]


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