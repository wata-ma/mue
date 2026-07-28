import json
from pathlib import Path

from enum import Enum


class TokenStyle(Enum):
    BEFORE_UNDERSCORE = "before"
    AFTER_UNDERSCORE = "after"
    SURROUNDED_BY_UNDERSCORES  = "surrounded"
    NO_UNDERSCORE = "no"


class LeftToken(Enum):
    L = "L"
    l = "l"
    Left = "Left"
    LEFT = "LEFT"

class RightToken(Enum):
    R = "R"
    r = "r"
    Right = "Right"
    RIGHT = "RIGHT"

    
def export(
        character_name: str,
        dir_path: str,
        style: TokenStyle,
        left_token: LeftToken,
        right_token: RightToken):
    """_summary_

    Args:
        character_name (_type_): _description_
        dir_path (str): name_settings.json が置かれるディレクトリ。
        position (Position): _description_
        left_token (LeftToken): _description_
        right_token (RightToken): _description_
    """

    is_no_underscore = style == TokenStyle.NO_UNDERSCORE 
    num_left_token_char = len(left_token.value)
    num_right_token_char = len(right_token.value)

    if (is_no_underscore and num_left_token_char == 1) or (is_no_underscore and num_right_token_char == 1):
        raise ValueError

    name_settings_path = Path(dir_path) / (character_name + "_name_settings.json")
    name_settings_path.parent.mkdir(parents=True, exist_ok=True)
    name_settings_path.touch(exist_ok=True)
    data = {
        "settings_path": str(name_settings_path),
        "side": {
            "token_style": style.value,
            "token": {
                "left": left_token.value,
                "right": right_token.value}
            }
    }
    
    with open(name_settings_path, "w") as f:
        json.dump(data, f, indent=4)
    return name_settings_path