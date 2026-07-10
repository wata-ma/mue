from mue_maya_scripts.utils import transform
from mue_maya_scripts.utils import rotation


def build(target, twist=False):
    dr = rotation.decompose(target)
    target_bend = transform.duplicate(target.name(), target.name() + "_half_bend")
    dr.to_half_bend(target_bend, twist)
    return target_bend