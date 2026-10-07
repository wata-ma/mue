import cymel.main as cm

from maya import cmds


def get_inf_target(rig_target):
    return cm.O(rig_target.plug("influenceJoint").get())


def sync_rig_skeleton(inf_joints, rig_joints):
    """
    インフルエンス側のローカル属性をリグ側へ同期する。

    Args:
        inf_joints: 同期元のジョイント一覧。
        rig_joints: 同じ順序で対応する同期先のジョイント一覧。

    前提:
        ビルド前のリグスケルトンに対して実行する。
        対応する親の座標系と、inverseScale の接続構成が揃っている。
        階層の追加・削除・親変更は扱わない。
    """
    if len(inf_joints) != len(rig_joints):
        raise ValueError(
            "Influence and rig joint counts must match."
        )

    attributes = [
        "rotateOrder",
        "segmentScaleCompensate",
    ]

    for attr in (
        "translate",
        "rotate",
        "scale",
        "jointOrient",
        "rotateAxis",
    ):
        for axis in ("X", "Y", "Z"):
            attributes.append(attr + axis)

    errors = []
    updates = []

    # 全ジョイントの値を取得し、書き込み可能か確認する。
    for inf_joint, rig_joint in zip(inf_joints, rig_joints):
        inf_joint = str(inf_joint)
        rig_joint = str(rig_joint)

        valid_pair = True

        for node in (inf_joint, rig_joint):
            if not cmds.objExists(node):
                errors.append(f"{node}: Node does not exist.")
                valid_pair = False
            elif cmds.nodeType(node) != "joint":
                errors.append(f"{node}: Node must be a joint.")
                valid_pair = False

        if not valid_pair:
            continue

        for attr in attributes:
            source = f"{inf_joint}.{attr}"
            destination = f"{rig_joint}.{attr}"

            value = cmds.getAttr(source)

            if value == cmds.getAttr(destination):
                continue

            if not cmds.getAttr(destination, settable=True):
                errors.append(
                    f"{destination}: Cannot sync because "
                    "the attribute is locked or driven."
                )
                continue

            updates.append((destination, value))

    if errors:
        raise ValueError(
            "Rig skeleton sync failed:\n"
            + "\n".join(errors)
        )

    # 同期前に取得した値を書き込む。
    cmds.undoInfo(openChunk=True, chunkName="sync_rig_skeleton")
    try:
        for destination, value in updates:
            cmds.setAttr(destination, value)
    finally:
        cmds.undoInfo(closeChunk=True)


def lock_and_hide_setup_SRT_attrs(setup_grp):
    setup_grp.t.lock()
    setup_grp.r.lock()
    setup_grp.s.lock()
    setup_grp.rotatePivot.lock()
    setup_grp.rotatePivotTranslate.lock()
    setup_grp.scalePivot.lock()
    setup_grp.scalePivotTranslate.lock()
    
    for xyz in "xyz":
        setup_grp.plug(f"t{xyz}").setKeyable(False)
        setup_grp.plug(f"r{xyz}").setKeyable(False)
        setup_grp.plug(f"s{xyz}").setKeyable(False)

def lock_and_hide_setup_visibility_attr(setup_grp):
    try:
        setup_grp.visibility.set(False)
    except:
        pass
    setup_grp.visibility.lock()
    setup_grp.visibility.setKeyable(False)

def update_child_rig_parent_controls(child_targets, end_control_name: str):
    # Update existing child rigs after inserting this rig into the hierarchy.
    for child_target_ in child_targets:
        child_target = cm.O(child_target_)
        child_target.plug("parentControl").set(end_control_name)