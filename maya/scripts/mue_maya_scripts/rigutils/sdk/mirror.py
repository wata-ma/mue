import maya.cmds as cmds

from mue_maya_scripts.dependencies import cymel as cm
from .. import naming
from . import main as sdk


def _get_sdk(driven, channel):
    """_summary_

    Args:
        driven (_type_): _description_
        channel (str): t or r or s

    Raises:
        ValueError: _description_

    Returns:
        _type_: _description_
    """
    nodes = sdk.get_sdk_nodes(
        cm.O(driven),
        driven_attr_t=channel == "t",
        driven_attr_r=channel == "r",
        driven_attr_s=channel == "s",
    ) or []
    return nodes


def _mirror_keys(source_driven, target_driven, channel, key_sign, value_signs):
    """_summary_

    Args:
        source_driven (_type_): _description_
        target_driven (_type_): _description_
        channel (str): t or r or s
        key_sign (_type_): _description_
        value_signs (_type_): _description_
    """
    source_sdk_ls = _get_sdk(source_driven, channel)
    target_sdk_ls = _get_sdk(target_driven, channel)
    value_attr = "keyRotate" if channel == "r" else "keyVector"
    for source_sdk, target_sdk in zip(source_sdk_ls, target_sdk_ls):
        keys = []
        for i in cmds.getAttr(f"{source_sdk}.keys", multiIndices=True) or []:
            base = f"{source_sdk}.keys[{i}]"
            key_t = cmds.getAttr(f"{base}.keyT") * key_sign
            values = cmds.getAttr(f"{base}.{value_attr}")[0]
            values = tuple(v * sign for v, sign in zip(values, value_signs))
            keys.append((key_t, values))

        keys.sort(key=lambda item: item[0])
        
        # コピー先に古いキーが残らないよう、すべて削除してからコピーする。
        for i in cmds.getAttr(f"{target_sdk}.keys", multiIndices=True) or []:
            cmds.removeMultiInstance(f"{target_sdk}.keys[{i}]", b=True)

        target = cm.O(target_sdk)
        for i, (key_t, values) in enumerate(keys):
            sdk.set_key_value(target, i, key_t, values)


def mirror_driven_sdk(source_driven, behavior=True):
    target_driven = naming.swap_side(source_driven)
    if target_driven == source_driven:
        raise ValueError(f"No side token: {source_driven}.")
    if behavior:
        t_value_sign = (-1, -1, -1)
        r_value_sign = (1, 1, 1)
        r_key_sign = 1
    else:
        t_value_sign = (1, 1, -1)
        r_value_sign = (-1, -1, 1)
        r_key_sign = -1
    _mirror_keys(source_driven, target_driven, "t", 1, t_value_sign)
    _mirror_keys(source_driven, target_driven, "r", r_key_sign, r_value_sign)
    _mirror_keys(source_driven, target_driven, "s", 1, (1, 1, 1))
