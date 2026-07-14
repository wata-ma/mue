from mue_maya_scripts.utils import transform
from mue_maya_scripts.utils import rotation


def build(target, bend_joint=None):
    dr = rotation.decompose(target)
    if bend_joint:
        target_bend = bend_joint
    if not bend_joint:
        target_bend = transform.duplicate(target.name(), target.name() + "_bend")
    dr.to_bend(target_bend)
    return target_bend