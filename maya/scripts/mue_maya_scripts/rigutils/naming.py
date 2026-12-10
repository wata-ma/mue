import re


_SIDE_MAP = {
    "l": "r",
    "r": "l",
    "L": "R",
    "R": "L",
    "left": "right",
    "right": "left",
    "Left": "Right",
    "Right": "Left",
}


def swap_side(node_name: str):
    span = _find_side_token_span(node_name)

    if span is None:
        return node_name

    start, end = span
    side_token = node_name[start:end]
    token = side_token.strip("_")

    new_token = side_token.replace(token, _SIDE_MAP[token], 1)

    return node_name[:start] + new_token + node_name[end:]


def remove_side_token(node_name: str):
    span = _find_side_token_span(node_name)

    if span is None:
        return node_name

    start, end = span

    return node_name[:start] + node_name[end:]


def is_left(node_name: str):
    side_token = find_side_token(node_name)

    if side_token is None:
        return False

    token = side_token.strip("_")

    return token in {"l", "L", "left", "Left"}


def is_right(node_name: str):
    side_token = find_side_token(node_name)

    if side_token is None:
        return False

    token = side_token.strip("_")

    return token in {"r", "R", "right", "Right"}


def find_side_token(node_name: str):
    span = _find_side_token_span(node_name)

    if span is None:
        return None

    start, end = span

    return node_name[start:end]


def _find_side_token_span(node_name: str):
    matches = []

    for match in re.finditer(
        r"left|right|Left|Right|[lLrR]",
        node_name,
    ):
        token = match.group()
        start, end = match.span()

        prev_char = node_name[start - 1] if start > 0 else ""
        next_char = node_name[end] if end < len(node_name) else ""

        if len(token) == 1:
            # l / r / L / R
            valid_prev = (
                start == 0
                or prev_char == "_"
            )

            valid_next = (
                end == len(node_name)
                or next_char == "_"
            )

        else:
            # left / right / Left / Right
            valid_prev = (
                start == 0
                or prev_char == "_"
                or prev_char.isdigit()
                or (
                    token[0].isupper()
                    and prev_char.islower()
                )
            )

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

        matches.append((result_start, result_end))

    if len(matches) > 1:
        tokens = [
            node_name[start:end]
            for start, end in matches
        ]

        raise ValueError(
            f"Multiple side tokens found in '{node_name}': {tokens}"
        )

    if not matches:
        return None

    return matches[0]
