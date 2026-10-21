import maya.cmds as cmds

from ..dependencies import cymel as cm

from . import transform


INFLUENCE_JOINT_ATTR = "influenceJoint"


def validate_root_built(inf_target):
    current = cm.O(inf_target)

    while current:
        rig_joint = _get_rig_joint(current)

        if rig_joint and _is_root_rig_joint(rig_joint):
            return current.name()

        current = _get_parent(current)

    raise ValueError("Build Root module first.")


def toggle_selected_rig_influence_connections():
    selection = cmds.ls(
        selection=True,
        long=True,
    )

    if len(selection) != 1:
        raise ValueError("Select root_rig.")

    root_rig = selection[0]

    if _has_rig_to_influence_connection(root_rig):
        disconnect_rig_from_influences(root_rig)
    else:
        connect_rig_to_influences(root_rig)


def _has_rig_to_influence_connection(root_rig):
    _validate_root_rig(root_rig)

    rig_nodes = _get_mapped_rig_nodes(root_rig)

    for rig_node in rig_nodes:
        inf_node = _get_inf_target(cm.O(rig_node)).name()

        if not cmds.objExists(inf_node):
            continue

        for attr in ("translate", "rotate", "scale"):
            for axis in ("X", "Y", "Z"):
                source = f"{rig_node}.{attr}{axis}"
                destination = f"{inf_node}.{attr}{axis}"

                if cmds.isConnected(source, destination):
                    return True

    return False


def connect_rig_to_influences(root_rig):
    _validate_root_rig(root_rig)

    rig_nodes = _get_mapped_rig_nodes(root_rig)

    errors = []
    connections = []

    for rig_node in rig_nodes:
        inf_node = _get_inf_target(cm.O(rig_node)).name()

        if not cmds.objExists(inf_node):
            errors.append(
                f"{rig_node}: Influence node does not exist: {inf_node}"
            )
            continue

        for attr in ("translate", "rotate", "scale"):
            for axis in ("X", "Y", "Z"):
                source = f"{rig_node}.{attr}{axis}"
                destination = f"{inf_node}.{attr}{axis}"

                if cmds.isConnected(source, destination):
                    continue

                input_plugs = cmds.listConnections(
                    destination,
                    source=True,
                    destination=False,
                    plugs=True,
                ) or []

                if input_plugs:
                    errors.append(
                        f"{destination}: Already driven by {input_plugs[0]}."
                    )
                    continue

                connections.append(
                    (source, destination)
                )

    if errors:
        raise ValueError(
            "Cannot connect Rig Skeleton to Influence Skeleton:\n"
            + "\n".join(errors)
        )

    cmds.undoInfo(
        openChunk=True,
        chunkName="connect_rig_to_influences",
    )
    try:
        for source, destination in connections:
            cmds.connectAttr(
                source,
                destination,
            )
    finally:
        cmds.undoInfo(closeChunk=True)


def disconnect_rig_from_influences(root_rig):
    _validate_root_rig(root_rig)

    rig_nodes = _get_mapped_rig_nodes(root_rig)

    connections = []

    for rig_node in rig_nodes:
        inf_node = _get_inf_target(cm.O(rig_node)).name()

        if not cmds.objExists(inf_node):
            continue

        for attr in ("translate", "rotate", "scale"):
            for axis in ("X", "Y", "Z"):
                source = f"{rig_node}.{attr}{axis}"
                destination = f"{inf_node}.{attr}{axis}"

                if not cmds.isConnected(
                    source,
                    destination,
                ):
                    continue

                connections.append(
                    (source, destination)
                )

    cmds.undoInfo(
        openChunk=True,
        chunkName="disconnect_rig_from_influences",
    )
    try:
        for source, destination in connections:
            cmds.disconnectAttr(
                source,
                destination,
            )
    finally:
        cmds.undoInfo(closeChunk=True)


def connect_selected_rig_to_influences():
    selection = cmds.ls(
        selection=True,
        long=True,
    )

    if len(selection) != 1:
        raise ValueError("Select root_rig.")

    connect_rig_to_influences(
        selection[0]
    )


def disconnect_selected_rig_from_influences():
    selection = cmds.ls(
        selection=True,
        long=True,
    )

    if len(selection) != 1:
        raise ValueError("Select root_rig.")

    disconnect_rig_from_influences(
        selection[0]
    )


def _validate_root_rig(root_rig):
    root_rig = str(root_rig)

    if not cmds.objExists(root_rig):
        raise ValueError("Select root_rig.")

    short_name = root_rig.rsplit("|", 1)[-1]
    short_name = short_name.rsplit(":", 1)[-1]

    if short_name != "root_rig":
        raise ValueError("Select root_rig.")

    if not cmds.attributeQuery(
        "rigModule",
        node=root_rig,
        exists=True,
    ):
        raise ValueError("Select root_rig.")

    if cmds.getAttr(
        root_rig + ".rigModule"
    ) != "root":
        raise ValueError("Select root_rig.")


def _get_mapped_rig_nodes(root_rig):
    rig_nodes = cmds.listRelatives(
        root_rig,
        allDescendents=True,
        fullPath=True,
    ) or []

    rig_nodes.append(
        cmds.ls(root_rig, long=True)[0]
    )

    result = []

    for rig_node in rig_nodes:
        if not cmds.attributeQuery(
            INFLUENCE_JOINT_ATTR,
            node=rig_node,
            exists=True,
        ):
            continue

        result.append(rig_node)

    return result


def _get_rig_joint(inf_joint):
    inf_joint = str(inf_joint)

    for rig_joint in cmds.ls() or []:
        if not cmds.attributeQuery(
            INFLUENCE_JOINT_ATTR,
            node=rig_joint,
            exists=True,
        ):
            continue

        if cmds.getAttr(
            f"{rig_joint}.{INFLUENCE_JOINT_ATTR}"
        ) == inf_joint:
            return cm.O(rig_joint)

    return None


def get_or_create_rig_chain(inf_joints, suffix="_rig"):
    return [get_or_create_rig_joint(inf_jnt, suffix) for inf_jnt in inf_joints]


def prepare_rig_joint(inf_joint, suffix="_rig"):
    rig_joint = get_or_create_rig_joint(
        inf_joint,
        suffix=suffix,
    )

    _sync_rig_skeleton([rig_joint])

    return rig_joint


def prepare_rig_joints(inf_joints, suffix="_rig"):
    rig_joints = get_or_create_rig_chain(
        inf_joints,
        suffix=suffix,
    )

    _sync_rig_skeleton(rig_joints)

    return rig_joints


def get_or_create_rig_joint(
    inf_joint,
    suffix="_rig",
    inf_root=None,
):
    """
    Influence Joint に対応する Rig Joint を取得または作成する。

    既存の Rig Joint は再作成・再同期しない。
    別モジュールのビルドによって対象 Joint が先に作成されている場合があるため、
    Influence 側を変更した後に使用する場合は sync_rig_skeleton() が必要。
    """
    inf_joint = cm.O(inf_joint)

    rig_joint = _get_rig_joint(inf_joint)

    # 既存のRoot Rigに到達したら、それより上には進まない。
    if rig_joint and _is_root_rig_joint(rig_joint):
        return rig_joint

    # Root Moduleを初めて作るとき用。
    is_root = inf_root and inf_joint == cm.O(inf_root)

    rig_parent = None

    if not is_root:
        inf_parent = _get_parent(inf_joint)

        if inf_parent:
            rig_parent = get_or_create_rig_joint(
                inf_parent,
                suffix=suffix,
                inf_root=inf_root,
            )

    if not rig_joint:
        rig_joint = _create_rig_joint(
            inf_joint,
            suffix=suffix,
        )

    if rig_parent:
        _parent_rig_joint(
            rig_joint,
            rig_parent,
        )

    return rig_joint


def _is_root_rig_joint(rig_joint):
    rig_joint = str(rig_joint)

    if not cmds.attributeQuery(
        "rigModule",
        node=rig_joint,
        exists=True,
    ):
        return False

    return cmds.getAttr(
        rig_joint + ".rigModule"
    ) == "root"

def _parent_rig_joint(rig_joint, rig_parent):
    rig_joint = cm.O(rig_joint)
    rig_parent = cm.O(rig_parent)

    current_parent = cmds.listRelatives(
        rig_joint,
        parent=True,
    )

    if current_parent:
        current_parent = cm.O(current_parent[0])

        if current_parent == rig_parent:
            return

    cmds.parent(
        rig_joint,
        rig_parent
    )


def _get_parent(inf_node):
    parent = cmds.listRelatives(
        inf_node,
        parent=True,
    )

    if not parent:
        return None

    return cm.O(parent[0])


def _create_rig_joint(inf_joint, suffix="_rig"):
    inf_joint = cm.O(inf_joint)

    rig_joint_name = inf_joint.name().rsplit(":", 1)[-1] + suffix

    rig_joint = transform.duplicate(
        inf_joint,
        rig_joint_name,
    )

    rig_joint.addAttr(
        longName=INFLUENCE_JOINT_ATTR,
        type="string",
    )

    rig_joint.plug(INFLUENCE_JOINT_ATTR).set(
        inf_joint.name()
    )

    return rig_joint


def _get_inf_target(rig_target):
    return cm.O(rig_target.plug("influenceJoint").get())


def _sync_rig_skeleton(rig_joints):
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
    for rig_joint in rig_joints:
        rig_joint = str(rig_joint)
        inf_joint = cmds.getAttr(rig_joint + ".influenceJoint")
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
