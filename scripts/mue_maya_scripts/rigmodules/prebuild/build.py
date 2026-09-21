import maya.cmds as cmds

from ...rigutils import attribute, transform


def build_rig_skeleton(
    inf_root: str,
    suffix = "_mue",
    infs_ignored=[],
    connect_to_inf=False):

    sk_infs = [sk_inf for sk_inf in cmds.ls(inf_root, dag=True) if not sk_inf in infs_ignored]
    sk_rigs = []
    for i, sk_inf in enumerate(sk_infs):

        sk_rig = transform.duplicate(sk_inf, sk_inf + suffix)
        sk_rigs.append(sk_rig)
        if i == 0:
            parent = cmds.listRelatives(sk_rig, parent=True)
            if parent:
                cmds.parent(sk_rig, world=True)
        else:
            sk_inf_parent = cmds.listRelatives(sk_inf, parent=True)[0] or []
            cmds.parent(sk_rig, sk_inf_parent + suffix)

    # _rig にすると左右接尾辞とかぶる。
    if not connect_to_inf:
        return sk_rigs
    for rig, inf in zip(sk_rigs, sk_infs):
        attribute.connect_attr_xyz(rig + ".translate", inf + ".translate")
        attribute.connect_attr_xyz(rig + ".rotate", inf + ".rotate")
        attribute.connect_attr_xyz(rig + ".scale", inf + ".scale")
    return sk_rigs