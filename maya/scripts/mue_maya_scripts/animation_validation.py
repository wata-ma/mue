import json

import maya.cmds as cmds
from maya.api import OpenMaya as om


"""MayaとUnreal Engine間のアニメーションおよびリグの再現性を検証するための機能

検証機能はリグ構築やエクスポート処理を成立させる機能ではなく、その結果の正しさを確認する機能である。

本体機能から分離することで、検証機能への依存を防ぎ、独立した評価・検証を可能にする。

また、Maya・UE間でファイル名を `animation_validation.py` に統一し、対応する実装の特定や保守を容易にする。
"""


def _get_dag_path(node):
    selection = om.MSelectionList()
    selection.add(node)
    return selection.getDagPath(0)


def _get_transform(dag_path, is_root):
    matrix = dag_path.inclusiveMatrix()

    if not is_root:
        matrix *= dag_path.exclusiveMatrixInverse()

    transform = om.MTransformationMatrix(matrix)

    t = transform.translation(om.MSpace.kTransform)
    q = transform.rotation(asQuaternion=True)
    s = transform.scale(om.MSpace.kTransform)

    # Maya -> UE
    return {
        "t": [t.x, -t.y, t.z],
        "q": [-q.x, q.y, -q.z, q.w],
        "s": list(s),
    }


def export_animation_transforms(
    root_joint,
    start_frame,
    end_frame,
    file_path="D:/github/mue/tests/postprocess_basic/maya_animation_transforms.json"
):
    joints = cmds.ls(
        root_joint,
        dag=True,
        type="joint",
        long=True,
    )

    names = [
        joint.rsplit("|", 1)[-1]
        for joint in joints
    ]

    if len(names) != len(set(names)):
        raise ValueError("Duplicate bone names.")

    paths = {
        name: _get_dag_path(joint)
        for name, joint in zip(names, joints)
    }

    root_name = root_joint.rsplit("|", 1)[-1]

    fps = 1.0 / om.MTime(
        1.0,
        om.MTime.uiUnit(),
    ).asUnits(om.MTime.kSeconds)

    data = {
        "fps": fps,
        "startFrame": start_frame,
        "endFrame": end_frame,
        "rootBone": root_name,
        "frames": [],
    }

    current_frame = cmds.currentTime(query=True)

    try:
        for frame in range(start_frame, end_frame + 1):
            cmds.currentTime(frame)

            bones = {
                name: _get_transform(
                    path,
                    is_root=name == root_name,
                )
                for name, path in paths.items()
            }

            data["frames"].append({
                "frame": frame,
                "time": (frame - start_frame) / fps,
                "bones": bones,
            })

    finally:
        cmds.currentTime(current_frame)

    with open(file_path, "w", encoding="utf-8") as f:
        json.dump(data, f)

    print("=== Export Complete ===")
    print(f"FPS: {fps}")
    print(f"Bones: {len(joints)}")
    print(f"Frames: {len(data['frames'])}")
    print(f"Path: {file_path}")
