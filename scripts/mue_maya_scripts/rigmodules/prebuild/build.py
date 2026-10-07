import maya.cmds as cmds

import cymel.main as cm

from ...rigutils import attribute, transform, control_rig
from ...validator import skeleton as skeleton_validator

def validate_root_scale_inheritance(inf_root):
    if cmds.nodeType(inf_root) != "joint":
        return

    child_joints = cmds.listRelatives(
        inf_root,
        children=True,
        type="joint",
    ) or []

    invalid_joints = []

    for joint in child_joints:
        if cmds.getAttr(joint + ".segmentScaleCompensate"):
            invalid_joints.append(joint)

    if invalid_joints:
        raise RuntimeError(
            "MUE Rig requires segmentScaleCompensate to be disabled "
            "on joints directly below a joint-type skeleton root.\n"
            "Invalid joints: {}".format(", ".join(invalid_joints))
        )


def build_rig_skeleton(
    inf_root: str,
    suffix = "_mue",
    ignore_postprocess=False,
    connect_to_inf=False
):
    skeleton_validator.validate(inf_root)
    validate_root_scale_inheritance(inf_root)

    sk_infs = []
    POSTPROCESS_ATTR = "postprocess"
    for sk_inf in cmds.ls(inf_root, dag=True):
        if ignore_postprocess:
            if cmds.attributeQuery(POSTPROCESS_ATTR, node=sk_inf, exists=True):
                continue
        sk_infs.append(sk_inf)            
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
    
    top_node = cm.O(cmds.createNode("transform", name="control_rig"))
    control_rig.lock_and_hide_setup_SRT_attrs(top_node)
    #control_rig.lock_and_hide_setup_visibility_attr(top_node)
    cmds.parent(sk_rigs[0], top_node)

    for rig, inf in zip(sk_rigs, sk_infs):
        rig = cm.O(rig)
        inf = cm.O(inf)
        rig.addAttr(longName="influenceJoint", type="string")
        rig.influenceJoint.set(inf.name())

    if not connect_to_inf:
        return sk_rigs
    for rig, inf in zip(sk_rigs, sk_infs):
        attribute.connect_attr_xyz(rig + ".translate", inf + ".translate")
        attribute.connect_attr_xyz(rig + ".rotate", inf + ".rotate")
        attribute.connect_attr_xyz(rig + ".scale", inf + ".scale")
    return sk_rigs