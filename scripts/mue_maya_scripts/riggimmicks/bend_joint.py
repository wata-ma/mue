from mue_maya_scripts.utils import transform
from mue_maya_scripts.utils import rotation


def build(target):
    dr = rotation.decompose(target)
    target_bend = transform.duplicate(target.name(), target.name() + "_bend")
    dr.to_bend(target_bend)
    return target_bend