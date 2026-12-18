import json

import math
import unreal


def _rotation_error(a, b):
    """Quaternion同士の角度差（degree）を取得する。"""
    length_a = math.sqrt(sum(v * v for v in a))
    length_b = math.sqrt(sum(v * v for v in b))
    dot = sum(x * y for x, y in zip(a, b))
    dot /= length_a * length_b
    dot = min(1.0, abs(dot))
    return math.degrees(2.0 * math.acos(dot))


def _translation_error(a, b):
    return math.sqrt(
        sum((x - y) ** 2 for x, y in zip(a, b))
    )


def _scale_error(a, b):
    return max(
        abs(x - y) for x, y in zip(a, b)
    )


def compare_animation_transforms(
    animation,
    file_path,
    translation_tolerance=0.001,
    rotation_tolerance=0.01,
    scale_tolerance=0.0001,
):
    with open(file_path, encoding="utf-8") as f:
        data = json.load(f)
    options = unreal.AnimPoseEvaluationOptions()
    options.evaluation_type = unreal.AnimDataEvalType.RAW
    options.should_retarget = False
    options.extract_root_motion = False
    # --------------------------------------------------
    # Animation Length
    # --------------------------------------------------
    length = animation.get_editor_property(
        "sequence_length"
    )
    expected_length = data["frames"][-1]["time"]
    frame_duration = 1.0 / data["fps"]
    length_error = abs(length - expected_length)
    # 1フレームを超える差はエラーとする。
    if length_error > frame_duration + 1e-6:
        raise ValueError(
            f"Animation length mismatch: "
            f"Maya={expected_length}, UE={length}"
        )
    # 1フレーム以内の差は許容する。
    if length_error > 1e-6:
        unreal.log_warning(
            f"Animation length mismatch: "
            f"Maya={expected_length}, UE={length}"
        )
    # --------------------------------------------------
    # Compare
    # --------------------------------------------------
    errors = []
    max_errors = {
        "t": (0.0, None, None),
        "r": (0.0, None, None),
        "s": (0.0, None, None),
    }
    comparison_count = 0
    compared_frames = 0
    skipped_frames = 0
    for frame_data in data["frames"]:
        frame = frame_data["frame"]
        time = frame_data["time"]
        # UEのアニメーション範囲外は比較しない。
        if time > length + 1e-6:
            skipped_frames += 1
            continue
        pose = animation.get_anim_pose_at_time(
            min(time, length),
            options,
        )
        if not pose.is_valid():
            raise ValueError(
                f"Invalid pose: {frame}"
            )
        compared_frames += 1
        ue_bones = {
            str(name)
            for name in pose.get_bone_names()
        }
        for bone, maya in frame_data["bones"].items():
            if bone not in ue_bones:
                raise ValueError(
                    f"Bone not found: {bone}"
                )
            transform = pose.get_bone_pose(
                bone,
                unreal.AnimPoseSpaces.LOCAL,
            )
            t = transform.translation
            q = transform.rotation
            s = transform.scale3d
            t_error = _translation_error(
                maya["t"],
                (t.x, t.y, t.z),
            )
            r_error = _rotation_error(
                maya["q"],
                (q.x, q.y, q.z, q.w),
            )
            s_error = _scale_error(
                maya["s"],
                (s.x, s.y, s.z),
            )
            for attr, error in (
                ("t", t_error),
                ("r", r_error),
                ("s", s_error),
            ):
                if error > max_errors[attr][0]:
                    max_errors[attr] = (
                        error,
                        frame,
                        bone,
                    )
            comparison_count += 1
            if (
                t_error > translation_tolerance
                or r_error > rotation_tolerance
                or s_error > scale_tolerance
            ):
                errors.append({
                    "frame": frame,
                    "bone": bone,
                    "t": t_error,
                    "r": r_error,
                    "s": s_error,
                })
    if comparison_count == 0:
        raise ValueError("No bone transforms compared.")
    # --------------------------------------------------
    # Result
    # --------------------------------------------------
    print("\n=== Animation Comparison ===")
    print(f"Maya Length: {expected_length:.8f}")
    print(f"UE Length: {length:.8f}")
    print(f"Compared Frames: {compared_frames}")
    print(f"Skipped Frames: {skipped_frames}")
    print(f"Comparisons: {comparison_count}")
    print(f"Failed: {len(errors)}")
    print("\n=== Maximum Errors ===")
    for attr, result in max_errors.items():
        error, frame, bone = result
        print(
            f"{attr.upper()}: {error:.8f} "
            f"| Frame: {frame} "
            f"| Bone: {bone}"
        )
    if errors:
        print("\n=== Error Details (First 20) ===")
        for error in errors[:20]:
            print(
                f"Frame: {error['frame']} "
                f"| {error['bone']} "
                f"| T: {error['t']:.8f} "
                f"| R: {error['r']:.8f} "
                f"| S: {error['s']:.8f}"
            )
    if errors:
        print("\nFAIL")
    elif length_error > 1e-6:
        print("\nPASS (Common Time Range)")
    else:
        print("\nPASS")
    return errors


def _get_postprocess_bone_names(settings):
    """Postprocessによって駆動されるボーン名を取得する。"""

    bones = set()

    for data in settings["bendNodes"]:
        bones.add(data["bendJoint"])

    for data in settings["twistNodes"]:
        bones.update(data["twistJoints"])

    for data in settings["helperNodes"]:
        bones.add(data["helperNode"])

    for data in settings["sdk"]:
        bones.add(data["auxJoint"])

    return bones


def get_postprocess_bones(settings_path):
    with open(settings_path, encoding="utf-8") as f:
        settings = json.load(f)

    bones = set()

    for data in settings["bendNodes"]:
        bones.add(data["bendJoint"])

    for data in settings["twistNodes"]:
        bones.update(data["twistJoints"])

    for data in settings["helperNodes"]:
        bones.add(data["helperNode"])

    for data in settings["sdk"]:
        bones.add(data["auxJoint"])

    return bones


def create_postprocess_input_animation(
    animation,
    settings_path=None,
    suffix="_input",
    padding_frames=0,
):
    if not isinstance(padding_frames, int) or padding_frames < 0:
        raise ValueError("Invalid padding frame count.")

    postprocess_bones = (
        get_postprocess_bones(settings_path)
        if settings_path is not None
        else set()
    )

    postprocess_bones_lower = {name.lower() for name in postprocess_bones}

    source_model = (
        animation.controller.get_model_interface()
    )

    frame_rate = source_model.get_frame_rate()
    num_frames = source_model.get_number_of_frames()
    num_keys = source_model.get_number_of_keys()

    # Postprocess対象外のボーンを取得する。
    bones = [
        str(name)
        for name in source_model.get_bone_track_names()
        if str(name).lower() not in postprocess_bones_lower
    ]

    if not bones:
        raise ValueError("No input bone tracks.")

    if num_keys < 2:
        raise ValueError("Insufficient animation keys.")

    options = unreal.AnimPoseEvaluationOptions()
    options.evaluation_type = unreal.AnimDataEvalType.RAW
    options.should_retarget = False
    options.extract_root_motion = False

    tracks = {
        bone: {
            "t": [],
            "q": [],
            "s": [],
        }
        for bone in bones
    }

    # --------------------------------------------------
    # Sample source animation
    # --------------------------------------------------

    for frame in range(num_keys):

        pose = animation.get_anim_pose_at_frame(
            frame,
            options,
        )
        if not pose.is_valid():
            raise RuntimeError(
                f"Invalid pose: Frame {frame}"
            )

        # FNameは大文字・小文字を区別しないが、Pythonの文字列は区別する。
        pose_bones = {
            str(name).lower(): str(name)
            for name in pose.get_bone_names()
        }

        missing = {bone for bone in bones if bone.lower() not in pose_bones}

        if missing:
            raise ValueError(
                f"Missing bones: {sorted(missing)}"
            )

        for bone in bones:

            transform = pose.get_bone_pose(
                pose_bones[bone.lower()],
                unreal.AnimPoseSpaces.LOCAL,
            )

            tracks[bone]["t"].append(
                transform.translation
            )
            tracks[bone]["q"].append(
                transform.rotation
            )

            tracks[bone]["s"].append(
                transform.scale3d
            )

    # ベイク専用の入力では最終姿勢を複製して、終端のループを回避する。
    if padding_frames:
        for keys in tracks.values():
            for values in keys.values():
                values.extend([values[-1]] * padding_frames)
        num_frames += padding_frames
        num_keys += padding_frames

    # --------------------------------------------------
    # Create or update animation
    # --------------------------------------------------

    output = get_or_create_animation(
        animation,
        suffix,
    )

    if output == animation:
        raise ValueError("Source and output are identical.")

    controller = output.controller

    controller.open_bracket(
        "Update Postprocess Input Animation"
    )

    try:
        controller.remove_all_bone_tracks()

        controller.set_frame_rate(frame_rate)

        controller.set_number_of_frames(
            unreal.FrameNumber(num_frames)
        )

        for bone, keys in tracks.items():

            if not controller.add_bone_curve(bone):
                raise RuntimeError(
                    f"Failed to add track: {bone}"
                )

            if not controller.set_bone_track_keys(
                bone,
                keys["t"],
                keys["q"],
                keys["s"],
            ):
                raise RuntimeError(
                    f"Failed to set keys: {bone}"
                )

    finally:
        controller.close_bracket()

    # --------------------------------------------------
    # Validation
    # --------------------------------------------------

    output_model = controller.get_model_interface()

    output_bones = {
        str(name).lower()
        for name in output_model.get_bone_track_names()
    }

    if output_bones != {bone.lower() for bone in bones}:
        raise RuntimeError("Input bone tracks mismatch.")

    if output_model.get_number_of_keys() != num_keys:
        raise RuntimeError("Animation key count mismatch.")

    unreal.EditorAssetLibrary.save_loaded_asset(
        output
    )

    print("\n=== Postprocess Input Updated ===")
    print(f"Frames: {num_frames}")
    print(f"Keys: {num_keys}")
    print(f"Input Tracks: {len(tracks)}")
    print(f"Postprocess Bones: {len(postprocess_bones)}")
    print(f"Asset: {output.get_path_name()}")

    return output


def _get_transform_errors(reference, target):
    ref_t = reference.translation
    ref_q = reference.rotation
    ref_s = reference.scale3d

    t = target.translation
    q = target.rotation
    s = target.scale3d

    return {
        "t": _translation_error(
            (ref_t.x, ref_t.y, ref_t.z),
            (t.x, t.y, t.z),
        ),
        "r": _rotation_error(
            (ref_q.x, ref_q.y, ref_q.z, ref_q.w),
            (q.x, q.y, q.z, q.w),
        ),
        "s": _scale_error(
            (ref_s.x, ref_s.y, ref_s.z),
            (s.x, s.y, s.z),
        ),
    }


def _validate_animation_sampling(reference_animation, target_animation):
    """同じフレーム番号で比較できることを確認し、尺とキー数を返す。"""
    reference_length = reference_animation.get_editor_property(
        "sequence_length"
    )
    target_length = target_animation.get_editor_property(
        "sequence_length"
    )

    reference_model = reference_animation.controller.get_model_interface()
    target_model = target_animation.controller.get_model_interface()

    reference_rate = reference_model.get_frame_rate()
    target_rate = target_model.get_frame_rate()
    for rate in (reference_rate, target_rate):
        if rate.numerator <= 0 or rate.denominator <= 0:
            raise ValueError("Invalid animation frame rate.")

    if (
        reference_rate.numerator * target_rate.denominator
        != target_rate.numerator * reference_rate.denominator
    ):
        raise ValueError(
            f"Animation frame rate mismatch: {target_animation.get_name()}"
        )

    reference_keys = reference_model.get_number_of_keys()
    target_keys = target_model.get_number_of_keys()

    if abs(reference_length - target_length) > 1e-6:
        raise ValueError(
            f"Animation length mismatch: "
            f"{reference_length} != {target_length} "
            f"({target_animation.get_name()})"
        )

    if reference_keys != target_keys:
        raise ValueError(
            f"Animation key count mismatch: "
            f"{reference_keys} != {target_keys} "
            f"({target_animation.get_name()})"
        )

    if reference_keys < 1:
        raise ValueError("No animation keys found.")

    return reference_length, reference_keys


def compare_postprocess_transforms(
    reference_animation,
    input_animation,
    skeletal_mesh,
    postprocess_abp,
    settings_path,
    translation_tolerance=0.001,
    rotation_tolerance=0.01,
    scale_tolerance=0.0001,
):
    """
    Mayaでベイクされた補助骨のTransformと、
    UEのPostprocessによる計算結果を比較する。

    Reference:
        補助骨のTransformを含むAnimation Sequence。

    Input:
        補助骨のアニメーショントラックを削除した
        Animation Sequence。
    """

    # --------------------------------------------------
    # Validation
    # --------------------------------------------------

    if not isinstance(reference_animation, unreal.AnimSequence):
        raise ValueError("Invalid reference animation.")

    if not isinstance(input_animation, unreal.AnimSequence):
        raise ValueError("Invalid input animation.")

    if not isinstance(skeletal_mesh, unreal.SkeletalMesh):
        raise ValueError("Invalid Skeletal Mesh.")

    if not isinstance(postprocess_abp, unreal.AnimBlueprint):
        raise ValueError("Invalid Postprocess Animation Blueprint.")

    if reference_animation == input_animation:
        raise ValueError(
            "Reference and input animations must be different."
        )

    skeleton = skeletal_mesh.get_editor_property("skeleton")

    for animation in (reference_animation, input_animation):
        if animation.get_editor_property("skeleton") != skeleton:
            raise ValueError(
                f"Skeleton mismatch: {animation.get_name()}"
            )

    if postprocess_abp.get_editor_property(
        "target_skeleton"
    ) != skeleton:
        raise ValueError("Animation Blueprint skeleton mismatch.")

    # --------------------------------------------------
    # Collect postprocess bones
    # --------------------------------------------------

    with open(settings_path, encoding="utf-8") as f:
        settings = json.load(f)

    bones = sorted(_get_postprocess_bone_names(settings))

    if not bones:
        raise ValueError("No postprocess bones found.")

    # 補助骨のアニメーションが残っていないことを確認する。
    input_tracks = {
        str(name)
        for name in unreal.AnimationLibrary.get_animation_track_names(
            input_animation
        )
    }

    remaining = set(bones) & input_tracks

    if remaining:
        raise ValueError(
            f"Postprocess tracks remain: {sorted(remaining)}"
        )

    # --------------------------------------------------
    # Animation sampling
    # --------------------------------------------------

    _, frame_count = _validate_animation_sampling(
        reference_animation,
        input_animation,
    )

    # --------------------------------------------------
    # Evaluation options
    # --------------------------------------------------

    options = unreal.AnimPoseEvaluationOptions()
    options.evaluation_type = unreal.AnimDataEvalType.RAW
    options.should_retarget = False
    options.extract_root_motion = False

    tolerances = {
        "t": translation_tolerance,
        "r": rotation_tolerance,
        "s": scale_tolerance,
    }

    errors = {
        "before": [],
        "after": [],
    }

    max_errors = {
        stage: {
            attr: (0.0, None, None)
            for attr in ("t", "r", "s")
        }
        for stage in errors
    }

    # --------------------------------------------------
    # Compare
    # --------------------------------------------------

    for frame in range(frame_count):

        reference_pose = reference_animation.get_anim_pose_at_frame(
            frame,
            options,
        )

        input_pose = input_animation.get_anim_pose_at_frame(
            frame,
            options,
        )

        if not reference_pose.is_valid():
            raise RuntimeError(
                f"Invalid reference pose: Frame {frame}"
            )

        if not input_pose.is_valid():
            raise RuntimeError(
                f"Invalid input pose: Frame {frame}"
            )

        # Postprocess Animation Blueprintを評価する。
        output_pose = (
            unreal.AnimPoseExtensions
            .evaluate_animation_blueprint_with_input_pose(
                input_pose,
                skeletal_mesh,
                postprocess_abp,
            )
        )

        if not output_pose.is_valid():
            raise RuntimeError(
                f"Invalid output pose: Frame {frame}"
            )

        # ボーンの存在を確認する。
        for pose in (
            reference_pose,
            input_pose,
            output_pose,
        ):
            pose_bones = {
                str(name)
                for name in pose.get_bone_names()
            }

            missing = set(bones) - pose_bones

            if missing:
                raise ValueError(
                    f"Bones not found: {sorted(missing)}"
                )

        for bone in bones:

            reference_transform = reference_pose.get_bone_pose(
                bone,
                unreal.AnimPoseSpaces.LOCAL,
            )

            for stage, pose in (
                ("before", input_pose),
                ("after", output_pose),
            ):
                transform = pose.get_bone_pose(
                    bone,
                    unreal.AnimPoseSpaces.LOCAL,
                )

                result = _get_transform_errors(
                    reference_transform,
                    transform,
                )

                for attr, error in result.items():

                    if error > max_errors[stage][attr][0]:
                        max_errors[stage][attr] = (
                            error,
                            frame,
                            bone,
                        )

                if any(
                    result[attr] > tolerances[attr]
                    for attr in tolerances
                ):
                    errors[stage].append({
                        "frame": frame,
                        "bone": bone,
                        **result,
                    })

    # --------------------------------------------------
    # Result
    # --------------------------------------------------

    comparison_count = frame_count * len(bones)

    print("\n=== Postprocess Comparison ===")
    print(f"Frames: {frame_count}")
    print(f"Postprocess Bones: {len(bones)}")
    print(f"Comparisons: {comparison_count}")

    for stage in ("before", "after"):

        print(f"\n=== {stage.upper()} Postprocess ===")

        print(f"Failed: {len(errors[stage])}")

        for attr, result in max_errors[stage].items():
            error, frame, bone = result

            print(
                f"{attr.upper()}: {error:.8f} "
                f"| Frame: {frame} "
                f"| Bone: {bone}"
            )

    if errors["after"]:

        print("\n=== Error Details (First 20) ===")

        for error in errors["after"][:20]:
            print(
                f"Frame: {error['frame']} "
                f"| {error['bone']} "
                f"| T: {error['t']:.8f} "
                f"| R: {error['r']:.8f} "
                f"| S: {error['s']:.8f}"
            )

    # --------------------------------------------------
    # Final judgement
    # --------------------------------------------------

    if errors["after"]:
        print("\nFAIL")

    elif not errors["before"]:
        print("\nINCONCLUSIVE")
        unreal.log_warning(
            "Reference and input poses already match. "
            "Postprocess calculation could not be verified."
        )

    else:
        print("\nPASS")

    # 実際に補正の必要があったボーン数を確認する。
    tested_bones = {
        error["bone"]
        for error in errors["before"]
    }

    untested_bones = set(bones) - tested_bones

    print(
        f"Correction Required: "
        f"{len(tested_bones)} / {len(bones)} bones"
    )

    if untested_bones:
        print("\n=== Bones Without Observable Correction ===")

        for bone in sorted(untested_bones):
            print(bone)

    return errors


def compare_postprocess_animations(
    reference_animation,
    input_animation,
    output_animation,
    settings_path,
    translation_tolerance=0.001,
    rotation_tolerance=0.01,
    scale_tolerance=0.0001,
):
    """
    Mayaでベイクした補助骨のTransformと、
    UEのPostprocess適用後にベイクした結果を比較する。
    """

    # --------------------------------------------------
    # Collect postprocess bones
    # --------------------------------------------------

    with open(settings_path, encoding="utf-8") as f:
        settings = json.load(f)

    bones = sorted(_get_postprocess_bone_names(settings))

    if not bones:
        raise ValueError("No postprocess bones found.")

    # --------------------------------------------------
    # Validate animations
    # --------------------------------------------------

    animations = {
        "reference": reference_animation,
        "before": input_animation,
        "after": output_animation,
    }

    for name, animation in animations.items():
        if not isinstance(animation, unreal.AnimSequence):
            raise ValueError(f"Invalid animation: {name}")

    skeleton = reference_animation.get_editor_property(
        "skeleton"
    )

    print("\n=== Animation Information ===")

    for name, animation in animations.items():

        anim_length = animation.get_editor_property(
            "sequence_length"
        )

        anim_keys = (
            animation.controller.get_model_interface().get_number_of_keys()
        )

        print(
            f"{name}: "
            f"Length={anim_length:.8f} "
            f"| Keys={anim_keys}"
        )

        if animation.get_editor_property("skeleton") != skeleton:
            raise ValueError(
                f"Skeleton mismatch: {name}"
            )

    _, key_count = _validate_animation_sampling(
        reference_animation,
        input_animation,
    )
    _validate_animation_sampling(reference_animation, output_animation)

    # --------------------------------------------------
    # Evaluation options
    # --------------------------------------------------

    options = unreal.AnimPoseEvaluationOptions()
    options.evaluation_type = unreal.AnimDataEvalType.RAW
    options.should_retarget = False
    options.extract_root_motion = False

    tolerances = {
        "t": translation_tolerance,
        "r": rotation_tolerance,
        "s": scale_tolerance,
    }

    errors = {
        "before": [],
        "after": [],
    }

    max_errors = {
        stage: {
            attr: (0.0, None, None)
            for attr in ("t", "r", "s")
        }
        for stage in errors
    }

    # --------------------------------------------------
    # Compare
    # --------------------------------------------------

    for frame in range(key_count):

        poses = {}

        for name, animation in animations.items():

            pose = animation.get_anim_pose_at_frame(
                frame,
                options,
            )

            if not pose.is_valid():
                raise RuntimeError(
                    f"Invalid pose: {name}, Frame={frame}"
                )

            pose_bones = {
                str(name)
                for name in pose.get_bone_names()
            }

            missing = set(bones) - pose_bones

            if missing:
                raise ValueError(
                    f"Missing bones: {name}: {sorted(missing)}"
                )

            poses[name] = pose

        for bone in bones:

            reference_transform = poses["reference"].get_bone_pose(
                bone,
                unreal.AnimPoseSpaces.LOCAL,
            )

            for stage in ("before", "after"):

                transform = poses[stage].get_bone_pose(
                    bone,
                    unreal.AnimPoseSpaces.LOCAL,
                )

                result = _get_transform_errors(
                    reference_transform,
                    transform,
                )

                for attr, error in result.items():

                    if error > max_errors[stage][attr][0]:

                        max_errors[stage][attr] = (
                            error,
                            frame,
                            bone,
                        )

                if any(
                    result[attr] > tolerances[attr]
                    for attr in tolerances
                ):
                    errors[stage].append({
                        "frame": frame,
                        "bone": bone,
                        **result,
                    })

    # --------------------------------------------------
    # Result
    # --------------------------------------------------

    print("\n=== Postprocess Comparison ===")
    print(f"Frames: {key_count}")
    print(f"Postprocess Bones: {len(bones)}")
    print(f"Comparisons: {key_count * len(bones)}")

    for stage in ("before", "after"):

        print(f"\n=== {stage.upper()} Postprocess ===")
        print(f"Failed: {len(errors[stage])}")

        for attr, result in max_errors[stage].items():

            error, frame, bone = result

            print(
                f"{attr.upper()}: {error:.8f} "
                f"| Frame: {frame} "
                f"| Bone: {bone}"
            )

    # --------------------------------------------------
    # Errors by bone
    # --------------------------------------------------

    print("\n=== Failed Samples Per Bone ===")

    for bone in bones:

        before_count = sum(
            error["bone"] == bone
            for error in errors["before"]
        )

        after_count = sum(
            error["bone"] == bone
            for error in errors["after"]
        )

        print(
            f"{bone}: "
            f"{before_count} -> {after_count}"
        )

    if errors["after"]:

        print("\n=== Error Details (First 20) ===")

        for error in errors["after"][:20]:

            print(
                f"Frame: {error['frame']} "
                f"| {error['bone']} "
                f"| T: {error['t']:.8f} "
                f"| R: {error['r']:.8f} "
                f"| S: {error['s']:.8f}"
            )

    # --------------------------------------------------
    # Final judgement
    # --------------------------------------------------

    if errors["after"]:
        print("\nFAIL")

    elif not errors["before"]:
        print("\nINCONCLUSIVE")

    else:
        print("\nPASS")

    tested_bones = {
        error["bone"]
        for error in errors["before"]
    }

    print(
        f"Correction Required: "
        f"{len(tested_bones)} / {len(bones)} bones"
    )

    return errors


def get_or_create_level_sequence(sequence_path):
    """テスト専用のLevel Sequenceを取得する。存在しなければ生成する。"""
    sequence_path = sequence_path.split(".")[0]

    if unreal.EditorAssetLibrary.does_asset_exist(sequence_path):
        sequence = unreal.load_asset(sequence_path)
    else:
        package_path, asset_name = sequence_path.rsplit("/", 1)
        sequence = unreal.AssetToolsHelpers.get_asset_tools().create_asset(
            asset_name,
            package_path,
            unreal.LevelSequence,
            unreal.LevelSequenceFactoryNew(),
        )

    if not isinstance(sequence, unreal.LevelSequence):
        raise RuntimeError(f"Invalid Level Sequence: {sequence_path}")

    return sequence


def _validate_test_actor(actor, animation, mesh):
    """Spawnableのテンプレートを含むテスト対象Actorを検証する。"""
    if not isinstance(actor, unreal.SkeletalMeshActor):
        raise ValueError("Expected a SkeletalMeshActor.")

    # SpawnableのActor TemplateではComponent一覧を取得できない場合がある。
    # SkeletalMeshActor固有のプロパティから直接取得する。
    component = actor.skeletal_mesh_component
    if not isinstance(component, unreal.SkeletalMeshComponent):
        raise ValueError("SkeletalMeshActor has no SkeletalMeshComponent.")

    if component.get_skeletal_mesh_asset() != mesh:
        raise ValueError("Actor skeletal mesh mismatch.")
    if mesh.get_editor_property("skeleton") != animation.get_editor_property("skeleton"):
        raise ValueError("Actor and animation skeleton mismatch.")
    if mesh.get_editor_property("post_process_anim_blueprint") is None:
        raise ValueError("Skeletal Mesh has no Postprocess Animation Blueprint.")
    if component.get_editor_property("disable_post_process_blueprint"):
        raise ValueError("Postprocess Animation Blueprint is disabled.")


def _get_spawnable_template(subsystem, binding):
    """UE 5.5のCustom Bindingと旧形式のSpawnableを取得する。"""
    custom_bindings = subsystem.get_custom_binding_objects(binding)
    if custom_bindings:
        if len(custom_bindings) != 1:
            raise ValueError("Multiple custom bindings on test actor.")
        custom = custom_bindings[0]
        if not isinstance(custom, unreal.MovieSceneSpawnableActorBinding):
            raise ValueError("Unsupported custom binding on test actor.")
        template = custom.get_editor_property("actor_template")
        if template is None:
            raise RuntimeError("Spawnable has no actor template.")
        return template

    return binding.get_object_template()


def get_or_create_spawnable(sequence, binding_name, animation, skeletal_mesh_path):
    """Spawnableを再利用、変換、または一時Actorから生成する。"""
    mesh = unreal.load_asset(skeletal_mesh_path)
    if not isinstance(mesh, unreal.SkeletalMesh):
        raise ValueError(f"Invalid Skeletal Mesh: {skeletal_mesh_path}")
    if mesh.get_editor_property("skeleton") != animation.get_editor_property("skeleton"):
        raise ValueError("Mesh and animation skeleton mismatch.")
    if mesh.get_editor_property("post_process_anim_blueprint") is None:
        raise ValueError("Skeletal Mesh has no Postprocess Animation Blueprint.")

    editor = unreal.LevelSequenceEditorBlueprintLibrary
    # convert_to_spawnableはSequencerで開いているSequenceを対象にする。
    if editor.get_current_level_sequence() != sequence or editor.get_focused_level_sequence() != sequence:
        if not editor.open_level_sequence(sequence):
            raise RuntimeError("Failed to open test Level Sequence.")
    if editor.get_focused_level_sequence() != sequence:
        raise RuntimeError("Test Level Sequence is not focused.")

    subsystem = unreal.get_editor_subsystem(unreal.LevelSequenceEditorSubsystem)
    actor_subsystem = unreal.get_editor_subsystem(unreal.EditorActorSubsystem)
    world = unreal.get_editor_subsystem(unreal.UnrealEditorSubsystem).get_editor_world()

    # UE 5.5のSpawnableはCustom Bindingとして格納されるため、
    # get_spawnables()だけでなくget_bindings()から検索する。
    matches = [
        binding for binding in sequence.get_bindings()
        if not binding.get_parent().is_valid()
        and binding_name in (binding.get_name(), str(binding.get_display_name()))
    ]
    if len(matches) > 1:
        raise ValueError(f"Multiple bindings named {binding_name}.")

    temporary_actor = None
    temporary_binding = None
    if matches:
        binding = matches[0]
        template = _get_spawnable_template(subsystem, binding)
        if template is not None:
            _validate_test_actor(template, animation, mesh)
            print(f"Spawnable reused: {binding_name}")
            return binding

        # 旧テスト用Possessableを変換する。元のレベルActorは
        # UEの変換処理によってレベルから取り除かれることがある。
        actors = sequence.locate_bound_objects(binding, world)
        if len(actors) != 1:
            raise ValueError(f"Expected one bound actor: {binding_name}")
        _validate_test_actor(actors[0], animation, mesh)
        mode = "converted"
    else:
        mode = "created"

    try:
        if not matches:
            # UE-231316: UE 5.5ではMesh Assetから直接Spawnableを
            # 作成できない場合があるため、Actorを経由する。
            temporary_actor = actor_subsystem.spawn_actor_from_class(
                unreal.SkeletalMeshActor,
                unreal.Vector(0, 0, 0),
                unreal.Rotator(0, 0, 0),
            )
            if temporary_actor is None:
                raise RuntimeError("Failed to spawn temporary SkeletalMeshActor.")
            temporary_actor.set_actor_label(binding_name)
            component = temporary_actor.get_component_by_class(unreal.SkeletalMeshComponent)
            component.set_skeletal_mesh(mesh)
            _validate_test_actor(temporary_actor, animation, mesh)

            bindings = subsystem.add_actors([temporary_actor])
            if len(bindings) != 1 or not bindings[0].is_valid():
                raise RuntimeError("Failed to bind temporary actor.")
            binding = temporary_binding = bindings[0]

        converted = subsystem.convert_to_spawnable(binding)
        if len(converted) != 1 or not converted[0].is_valid():
            raise RuntimeError(f"Failed to create Spawnable: {binding_name}")
        binding = converted[0]
        template = _get_spawnable_template(subsystem, binding)
        if template is None:
            raise RuntimeError("Converted binding is not a Spawnable.")
        _validate_test_actor(template, animation, mesh)
        binding.set_name(binding_name)
        binding.set_display_name(binding_name)
        print(f"Spawnable {mode}: {binding_name}")
        return binding
    finally:
        # 変換後に元Actorが残った場合のみ、一時Actorを片付ける。
        # 既存のレベルActorはこのcleanupの対象にしない。
        if temporary_actor is not None and unreal.SystemLibrary.is_valid(temporary_actor):
            if temporary_binding is not None and temporary_binding.is_valid():
                if _get_spawnable_template(subsystem, temporary_binding) is None:
                    temporary_binding.remove()
            if not actor_subsystem.destroy_actor(temporary_actor):
                unreal.log_warning("Failed to remove temporary test actor.")


def _set_spawnable_range(binding, num_keys):
    """ベイクの最終サンプルまでSpawnableを有効にする。"""
    # UE 5.5の変換処理が作成するSpawn / Binding Lifetime Trackを利用。
    # テスト専用Sequenceのため、Spawnの有効範囲を入力長に揃える。
    for track in binding.get_tracks():
        track_type = track.get_class().get_name()
        if track_type not in ("MovieSceneSpawnTrack", "MovieSceneBindingLifetimeTrack"):
            continue
        sections = track.get_sections()
        if len(sections) != 1:
            raise ValueError(f"Expected one section on {track_type}.")
        section = sections[0]
        section.set_range(0, num_keys)
        section.set_editor_property("is_active", True)
        if track_type == "MovieSceneSpawnTrack":
            for channel in section.get_all_channels():
                if isinstance(channel, unreal.MovieSceneScriptingBoolChannel):
                    for key in channel.get_keys():
                        channel.remove_key(key)
                    channel.set_default(True)


def set_sequence_animation(sequence, binding, animation, playback_end=None):
    """入力Animationを設定し、FPSと再生範囲を更新する。"""
    model = animation.controller.get_model_interface()
    frame_rate = model.get_frame_rate()
    num_keys = model.get_number_of_keys()

    if num_keys < 2:
        raise ValueError("Insufficient animation keys.")

    if playback_end is None:
        playback_end = num_keys - 1
    if not 0 < playback_end < num_keys:
        raise ValueError("Invalid playback end.")

    # Actor直下、またはComponentのBindingにある既存Trackを再利用する。
    tracks = [
        track
        for owner in [binding, *binding.get_child_possessables()]
        for track in owner.get_tracks()
        if isinstance(track, unreal.MovieSceneSkeletalAnimationTrack)
    ]

    # テスト用Sequenceは単一のAnimation Track/Sectionを前提とする。
    # 既存データを勝手に削除しない。
    if len(tracks) > 1:
        raise ValueError("Multiple skeletal animation tracks in test sequence.")

    track = tracks[0] if tracks else binding.add_track(
        unreal.MovieSceneSkeletalAnimationTrack
    )
    if track is None:
        raise RuntimeError("Failed to create animation track.")

    sections = track.get_sections()
    if len(sections) > 1:
        raise ValueError("Multiple animation sections in test sequence.")

    section = sections[0] if sections else track.add_section()
    if section is None:
        raise RuntimeError("Failed to create animation section.")

    # 既存クリップのオフセットや逆再生設定を引き継がない。
    params = section.get_editor_property("params")
    params.set_editor_property("animation", animation)
    params.set_editor_property("start_frame_offset", unreal.FrameNumber(0))
    params.set_editor_property("end_frame_offset", unreal.FrameNumber(0))
    params.set_editor_property("first_loop_start_frame_offset", unreal.FrameNumber(0))
    params.set_editor_property("reverse", False)
    # Play Rateは新規Sectionの既定値を使用する。
    section.set_editor_property("params", params)

    sequence.set_display_rate(frame_rate)

    # 入力をパディングした場合、比較対象の終端はSectionの内側になる。
    section_end = num_keys - 1 if playback_end < num_keys - 1 else num_keys
    section.set_range(0, section_end)

    # ベイクする時間範囲はAnimation Sequenceの長さに合わせる。
    sequence.set_playback_start(0)
    sequence.set_playback_end(playback_end)
    _set_spawnable_range(binding, num_keys)

    unreal.LevelSequenceEditorBlueprintLibrary.refresh_current_level_sequence()

    if not unreal.EditorAssetLibrary.save_loaded_asset(sequence):
        raise RuntimeError("Failed to save test Level Sequence.")

    print("\n=== Test Level Sequence ===")
    print(f"Sequence: {sequence.get_path_name()}")
    print(f"Binding: {binding.get_name()}")
    print(f"Animation: {animation.get_path_name()}")
    print(f"Section Range: 0 - {section_end}")
    print(f"Playback Range: 0 - {playback_end}")

    return section


def bake_animation(
    sequence,
    binding_name,
    output_animation,
    binding=None,
):
    world = unreal.get_editor_subsystem(
        unreal.UnrealEditorSubsystem
    ).get_editor_world()

    if binding is None:
        binding = sequence.find_binding_by_name(binding_name)

    if not binding.is_valid():
        raise ValueError(
            f"Binding not found: {binding_name}"
        )

    options = unreal.AnimSeqExportOption()

    options.export_transforms = True
    options.export_morph_targets = False
    options.export_attribute_curves = False
    options.export_material_curves = False
    options.record_in_world_space = False
    options.evaluate_all_skeletal_mesh_components = True
    options.delay_before_start = unreal.FrameNumber(1)
    success = unreal.SequencerTools.export_anim_sequence(
        world,
        sequence,
        output_animation,
        options,
        binding,
        False,
    )

    if not success:
        raise RuntimeError("Animation bake failed.")

    unreal.EditorAssetLibrary.save_loaded_asset(
        output_animation
    )

    return output_animation


def get_or_create_animation(
    reference_animation,
    suffix,
):
    asset_path = reference_animation.get_path_name()
    package_path = asset_path.split(".")[0]
    output_path = package_path + suffix

    if output_path == package_path:
        raise ValueError("Source and output paths are identical.")

    if unreal.EditorAssetLibrary.does_asset_exist(
        output_path
    ):
        animation = unreal.load_asset(output_path)

    else:
        animation = unreal.EditorAssetLibrary.duplicate_asset(
            asset_path,
            output_path,
        )

    if not isinstance(animation, unreal.AnimSequence):
        raise RuntimeError(
            f"Invalid animation: {output_path}"
        )

    if (
        animation.get_editor_property("skeleton")
        != reference_animation.get_editor_property("skeleton")
    ):
        raise ValueError("Skeleton mismatch.")

    return animation


def bake_current_sequence(
    binding_name,
    reference_animation,
    suffix="_output_auto",
):
    sequence = (
        unreal.LevelSequenceEditorBlueprintLibrary
        .get_current_level_sequence()
    )

    if sequence is None:
        raise RuntimeError("No Level Sequence is open.")

    output_animation = get_or_create_animation(
        reference_animation,
        suffix,
    )

    return bake_animation(
        sequence=sequence,
        binding_name=binding_name,
        output_animation=output_animation,
    )


def run_postprocess_test(
    binding_name="pp_test",
    reference_path="/Game/pp_test_anim",
    settings_path="C:/Users/test_/Desktop/aaa.json",
    sequence_path="/Game/LS_pp_test",
    skeletal_mesh_path="/Game/pp_test",
):
    reference = unreal.load_asset(reference_path)

    if not isinstance(reference, unreal.AnimSequence):
        raise ValueError(f"Invalid reference animation: {reference_path}")

    input_animation = create_postprocess_input_animation(
        animation=reference,
        settings_path=settings_path,
    )

    # 比較用の入力は変更せず、ベイク専用の入力に1フレーム追加する。
    bake_input = create_postprocess_input_animation(
        animation=reference,
        settings_path=settings_path,
        suffix="_bake_input",
        padding_frames=1,
    )
    expected_keys = reference.controller.get_model_interface().get_number_of_keys()

    sequence = get_or_create_level_sequence(sequence_path)
    binding = get_or_create_spawnable(
        sequence,
        binding_name,
        input_animation,
        skeletal_mesh_path,
    )
    set_sequence_animation(
        sequence, binding, bake_input, playback_end=expected_keys - 1,
    )

    output_animation = get_or_create_animation(
        reference,
        suffix="_output_auto",
    )

    output_animation = bake_animation(
        sequence=sequence,
        binding_name=binding_name,
        output_animation=output_animation,
        binding=binding,
    )

    # ベイク結果のキー数を確認する。範囲の不一致を比較で隠さない。
    actual_keys = output_animation.controller.get_model_interface().get_number_of_keys()
    if actual_keys != expected_keys:
        raise RuntimeError(
            f"Baked animation key count mismatch: "
            f"expected={expected_keys}, actual={actual_keys}"
        )

    return compare_postprocess_animations(
        reference_animation=reference,
        input_animation=input_animation,
        output_animation=output_animation,
        settings_path=settings_path,
        translation_tolerance=0.001,
        rotation_tolerance=0.03,
        scale_tolerance=0.0001,
    )


def create_animation_from_json(
    template_animation,
    file_path,
    suffix="_json",
):
    from fractions import Fraction

    with open(file_path, encoding="utf-8") as f:
        data = json.load(f)

    frames = data["frames"]
    num_keys = len(frames)

    if num_keys < 2:
        raise ValueError("Insufficient animation keys.")

    fps = Fraction(
        str(data["fps"])
    ).limit_denominator(100000)

    if fps <= 0:
        raise ValueError("Invalid frame rate.")

    frame_rate = unreal.FrameRate(
        numerator=fps.numerator,
        denominator=fps.denominator,
    )

    num_frames = num_keys - 1

    bones = list(frames[0]["bones"])

    if not bones:
        raise ValueError("No bones found in JSON.")

    bone_set = set(bones)

    # スケルトンにボーンが存在するか確認する。
    options = unreal.AnimPoseEvaluationOptions()
    options.evaluation_type = unreal.AnimDataEvalType.RAW
    options.should_retarget = False
    options.extract_root_motion = False

    pose = template_animation.get_anim_pose_at_time(
        0.0,
        options,
    )

    if not pose.is_valid():
        raise RuntimeError("Invalid template pose.")

    # 現在のテストはRootの回転がIdentityで固定されていることを前提とする。
    # FBXインポート済みのテンプレートのRoot回転で向きを合わせる。
    root_bone = data["rootBone"]

    if root_bone not in bone_set:
        raise ValueError(f"Root bone not found in JSON: {root_bone}")

    for frame_data in frames:
        root_q = frame_data["bones"][root_bone]["q"]
        if _rotation_error(root_q, (0.0, 0.0, 0.0, 1.0)) > 1e-5:
            raise ValueError(
                "Animated or non-identity root rotation is not supported."
            )

    root_rotation = pose.get_bone_pose(
        root_bone,
        unreal.AnimPoseSpaces.LOCAL,
    ).rotation

    skeleton_bones = {
        str(name)
        for name in pose.get_bone_names()
    }

    missing = bone_set - skeleton_bones

    if missing:
        raise ValueError(
            f"Missing bones: {sorted(missing)}"
        )

    # --------------------------------------------------
    # Collect transform keys
    # --------------------------------------------------

    tracks = {
        bone: {
            "t": [],
            "q": [],
            "s": [],
        }
        for bone in bones
    }

    for index, frame_data in enumerate(frames):

        frame_bones = frame_data["bones"]

        if set(frame_bones) != bone_set:
            raise ValueError(
                f"Bone mismatch: Frame {index}"
            )

        expected_time = index / float(fps)

        if abs(frame_data["time"] - expected_time) > 1e-6:
            raise ValueError(
                f"Invalid sample time: Frame {index}"
            )

        for bone, transform in frame_bones.items():

            tracks[bone]["t"].append(
                unreal.Vector(*transform["t"])
            )

            if bone == root_bone:
                rotation = root_rotation
            else:
                rotation = unreal.Quat(*transform["q"])

            tracks[bone]["q"].append(rotation)

            tracks[bone]["s"].append(
                unreal.Vector(*transform["s"])
            )

    # --------------------------------------------------
    # Create or update animation
    # --------------------------------------------------

    animation = get_or_create_animation(
        template_animation,
        suffix,
    )

    controller = animation.controller

    controller.open_bracket(
        "Create Animation From JSON"
    )

    try:
        controller.remove_all_bone_tracks()

        controller.set_frame_rate(frame_rate)

        controller.set_number_of_frames(
            unreal.FrameNumber(num_frames)
        )

        for bone, keys in tracks.items():

            if not controller.add_bone_curve(bone):
                raise RuntimeError(
                    f"Failed to add track: {bone}"
                )

            if not controller.set_bone_track_keys(
                bone,
                keys["t"],
                keys["q"],
                keys["s"],
            ):
                raise RuntimeError(
                    f"Failed to set keys: {bone}"
                )

    finally:
        controller.close_bracket()

    # --------------------------------------------------
    # Validation
    # --------------------------------------------------

    model = controller.get_model_interface()

    output_bones = {
        str(name)
        for name in model.get_bone_track_names()
    }

    if output_bones != bone_set:
        raise RuntimeError("Bone track mismatch.")

    if model.get_number_of_keys() != num_keys:
        raise RuntimeError("Animation key count mismatch.")

    unreal.EditorAssetLibrary.save_loaded_asset(
        animation
    )

    print("\n=== Animation Created From JSON ===")
    print(f"FPS: {float(fps)}")
    print(f"Frames: {num_frames}")
    print(f"Keys: {num_keys}")
    print(f"Bones: {len(bones)}")
    print(f"Asset: {animation.get_path_name()}")

    return animation


def run_postprocess_test_from_json(
    binding_name="pp_test",
    template_path="/Game/pp_test_anim",
    file_path=(
        "D:/github/mue/tests/postprocess_basic/"
        "maya_animation_transforms.json"
    ),
    settings_path="C:/Users/test_/Desktop/aaa.json",
    sequence_path="/Game/LS_pp_test",
    skeletal_mesh_path="/Game/pp_test",
):
    """MayaのJSONからPostprocessの自動比較テストを実行する。

    初回のみ手動で準備するもの:
    - Skeletal MeshのFBXエクスポート・インポート
    - テンプレートとなるAnimation Sequence
    - Skeletal Meshに設定済みのPostprocess Control Rig・ABP

    Level Sequence、Spawnable、Animation Track/Sectionは自動で準備する。
    既存のテスト用PossessableはSpawnableに変換する。
    sequence_pathにはテスト専用のLevel Sequenceを指定すること。
    """
    reference = create_animation_from_json(
        template_animation=unreal.load_asset(
            template_path
        ),
        file_path=file_path,
    )

    return run_postprocess_test(
        binding_name=binding_name,
        reference_path=reference.get_path_name(),
        settings_path=settings_path,
        sequence_path=sequence_path,
        skeletal_mesh_path=skeletal_mesh_path,
    )
