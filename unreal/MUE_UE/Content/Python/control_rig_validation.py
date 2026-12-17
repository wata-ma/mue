import math

import unreal

from animation_validation import _get_transform_errors
import animation_validation as av
import MUE_tools

def _get_reference_transforms(skeletal_mesh):
    """Skeletal MeshのReference Poseを取得する。"""
    component = unreal.SkeletalMeshComponent()
    component.set_skeletal_mesh_asset(skeletal_mesh)

    transforms = {
        str(component.get_bone_name(index)):
        component.get_ref_pose_transform(index)
        for index in range(component.get_num_bones())
    }

    if not transforms:
        raise RuntimeError("No reference bones found.")

    return transforms


def _get_rig_transforms(hierarchy, initial):
    """Control RigのボーンのLocal Transformを取得する。"""
    return {
        str(key.name): hierarchy.get_local_transform(
            key, initial=initial
        )
        for key in hierarchy.get_bones()
    }


def _compare_transforms(reference, target, tolerances, label):
    missing = set(reference) - set(target)

    if missing:
        raise ValueError(f"Missing bones: {sorted(missing)}")

    errors = []
    max_errors = {
        attr: (0.0, None)
        for attr in ("t", "r", "s")
    }

    for bone, transform in reference.items():
        result = _get_transform_errors(transform, target[bone])

        for attr, error in result.items():
            if not math.isfinite(error):
                raise RuntimeError(
                    f"Invalid transform error: {bone} | {attr}"
                )

            if error > max_errors[attr][0]:
                max_errors[attr] = (error, bone)

        if any(result[a] > tolerances[a] for a in tolerances):
            errors.append({"bone": bone, **result})

    print(f"\n=== {label} ===")
    print(f"Comparisons: {len(reference)}")
    print(f"Failed: {len(errors)}")

    for attr, (error, bone) in max_errors.items():
        print(f"{attr.upper()}: {error:.8f} | Bone: {bone}")

    for error in errors[:20]:
        print(
            f"Bone: {error['bone']} "
            f"| T: {error['t']:.8f} "
            f"| R: {error['r']:.8f} "
            f"| S: {error['s']:.8f}"
        )

    print("FAIL" if errors else "PASS")

    return errors


def run_initial_pose_test(
    skeletal_mesh_path,
    control_rig_path,
    translation_tolerance=0.001,
    rotation_tolerance=0.01,
    scale_tolerance=0.0001,
):
    """Control Rigの初期姿勢とForwards Solveの結果を検証する。"""
    skeletal_mesh = unreal.load_asset(skeletal_mesh_path)
    rig_blueprint = unreal.load_asset(control_rig_path)

    if not isinstance(skeletal_mesh, unreal.SkeletalMesh):
        raise ValueError("Invalid Skeletal Mesh.")

    if not isinstance(rig_blueprint, unreal.ControlRigBlueprint):
        raise ValueError("Invalid Control Rig Blueprint.")

    tolerances = {
        "t": translation_tolerance,
        "r": rotation_tolerance,
        "s": scale_tolerance,
    }

    reference = _get_reference_transforms(skeletal_mesh)

    rig = rig_blueprint.create_control_rig()

    if rig is None:
        raise RuntimeError("Failed to create Control Rig instance.")

    rig.request_init()
    rig.request_construction()

    if not rig.execute_event("Forwards Solve"):
        raise RuntimeError("Forwards Solve failed.")

    hierarchy = rig.get_hierarchy()
    controls = hierarchy.get_controls()

    if not controls:
        raise RuntimeError("No controls found.")

    initial = _get_rig_transforms(hierarchy, initial=True)
    current = _get_rig_transforms(hierarchy, initial=False)

    print("\n=== Initial Pose Test ===")
    print(f"Skeletal Mesh: {skeletal_mesh.get_name()}")
    print(f"Control Rig: {rig_blueprint.get_name()}")
    print(f"Reference Bones: {len(reference)}")
    print(f"Control Rig Bones: {len(initial)}")
    print(f"Controls: {len(controls)}")

    extra_bones = set(initial) - set(reference)

    if extra_bones:
        print(f"Extra Bones: {sorted(extra_bones)}")

    errors = {
        "initial": _compare_transforms(
            reference,
            initial,
            tolerances,
            "Initial Transform Comparison",
        ),
        "current": _compare_transforms(
            reference,
            current,
            tolerances,
            "Forwards Solve Comparison",
        ),
    }

    print("\n=== Initial Pose Test Result ===")
    print("FAIL" if any(errors.values()) else "PASS")

    return errors


def _get_binding_tracks(binding, track_type):
    """ActorとComponentのBindingから指定Trackを取得する。"""
    return [
        (owner, track)
        for owner in [binding, *binding.get_child_possessables()]
        for track in owner.get_tracks()
        if isinstance(track, track_type)
    ]


def _remove_binding_tracks(binding, track_type):
    """指定された種類のTrackを削除する。"""
    for owner, track in _get_binding_tracks(binding, track_type):
        owner.remove_track(track)


def run_animation_roundtrip_test(
    reference_path,
    control_rig_path,
    sequence_path,
    binding_name,
    translation_tolerance=0.001,
    rotation_tolerance=0.01,
    scale_tolerance=0.0001,
):
    """Control RigのBackwards / Forwards Solveを検証する。

    テスト専用のLevel Sequenceを使用すること。
    既存のAnimation TrackとControl Rig Trackは再生成する。
    """
    reference = unreal.load_asset(reference_path)
    rig = unreal.load_asset(control_rig_path)
    sequence = unreal.load_asset(sequence_path)

    if not isinstance(reference, unreal.AnimSequence):
        raise ValueError("Invalid reference animation.")

    if not isinstance(rig, unreal.ControlRigBlueprint):
        raise ValueError("Invalid Control Rig.")

    if not isinstance(sequence, unreal.LevelSequence):
        raise ValueError("Invalid Level Sequence.")

    binding = sequence.find_binding_by_name(binding_name)

    if not binding.is_valid():
        raise ValueError(f"Binding not found: {binding_name}")

    # --------------------------------------------------
    # Compile Control Rig
    # --------------------------------------------------

    rig.recompile_vm()
    rig.request_rig_vm_init()
    unreal.BlueprintEditorLibrary.compile_blueprint(rig)

    rig_class = rig.get_control_rig_class()

    if rig_class is None:
        raise RuntimeError("Invalid Control Rig class.")

    # --------------------------------------------------
    # Open Level Sequence
    # --------------------------------------------------

    editor = unreal.LevelSequenceEditorBlueprintLibrary

    if not editor.open_level_sequence(sequence):
        raise RuntimeError("Failed to open Level Sequence.")

    if editor.get_focused_level_sequence() != sequence:
        raise RuntimeError("Test Level Sequence is not focused.")

    # --------------------------------------------------
    # Reset Tracks
    # --------------------------------------------------

    _remove_binding_tracks(
        binding,
        unreal.MovieSceneControlRigParameterTrack,
    )

    _remove_binding_tracks(
        binding,
        unreal.MovieSceneSkeletalAnimationTrack,
    )

    # 元のAnimation Sequenceを再設定する。
    # 最終姿勢を1フレーム複製した入力Animationを生成する。
    bake_input = av.create_postprocess_input_animation(
        animation=reference,
        suffix="_roundtrip_input",
        padding_frames=1,
    )

    expected_keys = (
        reference.controller
        .get_model_interface()
        .get_number_of_keys()
    )

    av.set_sequence_animation(
        sequence=sequence,
        binding=binding,
        animation=bake_input,
        playback_end=expected_keys - 1,
    )

    editor.refresh_current_level_sequence()

    # --------------------------------------------------
    # Bake To Control Rig (Backwards Solve)
    # --------------------------------------------------

    world = unreal.get_editor_subsystem(
        unreal.UnrealEditorSubsystem
    ).get_editor_world()

    options = unreal.AnimSeqExportOption()
    options.export_transforms = True
    options.export_morph_targets = False
    options.export_attribute_curves = False
    options.export_material_curves = False
    options.record_in_world_space = False
    options.delay_before_start = unreal.FrameNumber(1)

    print("\n=== Bake To Control Rig ===")

    success = unreal.ControlRigSequencerLibrary.bake_to_control_rig(
        world,
        sequence,
        rig_class,
        options,
        False,      # Reduce Keys
        0.001,      # Key Reduction Tolerance
        binding,
        True,       # Reset Controls
    )

    if not success:
        raise RuntimeError("Bake To Control Rig failed.")

    rig_tracks = _get_binding_tracks(
        binding,
        unreal.MovieSceneControlRigParameterTrack,
    )

    if not rig_tracks:
        raise RuntimeError("No Control Rig Track found.")

    # 元のアニメーションが評価結果に影響しないようにする。
    _remove_binding_tracks(
        binding,
        unreal.MovieSceneSkeletalAnimationTrack,
    )

    editor.refresh_current_level_sequence()

    print("Bake To Control Rig: SUCCESS")

    # --------------------------------------------------
    # Bake Animation Sequence (Forwards Solve)
    # --------------------------------------------------

    print("\n=== Bake Animation Sequence ===")

    target = MUE_tools.bake_anim_from_level_sequence(
        sequence=sequence,
        reference_animation=reference,
        binding_name=binding_name,
        suffix="_roundtrip",
    )

    print("Bake Animation Sequence: SUCCESS")

    unreal.EditorAssetLibrary.save_loaded_asset(sequence)

    # --------------------------------------------------
    # Compare Animations
    # --------------------------------------------------

    return MUE_tools.compare_animations(
        reference_animation=reference,
        target_animation=target,
        translation_tolerance=translation_tolerance,
        rotation_tolerance=rotation_tolerance,
        scale_tolerance=scale_tolerance,
    )


def run_direct_roundtrip_test(
    reference_path,
    control_rig_path,
    translation_tolerance=0.001,
    rotation_tolerance=0.01,
    scale_tolerance=0.0001,
    excluded_frames=None,
):
    """Sequencerを介さずBackwards / Forwards Solveを検証する。

    RAWのLocal Transformを独立したControl Rigインスタンスへ入力し、
    入力姿勢の一致を確認してからSolve後の姿勢を比較する。
    入力ボーン姿勢を保持してSolveするため、コントロールのみからの
    独立した再構築を検証するものではない。

    excluded_frames: 比較対象外のUEフレーム番号（0始まり）。
    指定しなければ全キーを比較する。アセットは変更・保存しない。
    """
    reference = unreal.load_asset(reference_path)
    blueprint = unreal.load_asset(control_rig_path)

    if not isinstance(reference, unreal.AnimSequence):
        raise ValueError("Invalid reference animation.")

    if not isinstance(blueprint, unreal.ControlRigBlueprint):
        raise ValueError("Invalid Control Rig.")

    tolerances = {
        "t": translation_tolerance,
        "r": rotation_tolerance,
        "s": scale_tolerance,
    }

    for attr, tolerance in tolerances.items():
        if not math.isfinite(tolerance) or tolerance < 0:
            raise ValueError(f"Invalid tolerance: {attr}={tolerance}")

    num_keys = (
        reference.controller
        .get_model_interface()
        .get_number_of_keys()
    )

    if num_keys < 1:
        raise ValueError("No animation keys found.")

    excluded = set()

    if excluded_frames is not None:
        for frame in excluded_frames:
            if (
                not isinstance(frame, int)
                or isinstance(frame, bool)
                or not 0 <= frame < num_keys
            ):
                raise ValueError(f"Invalid excluded frame: {frame}")
            excluded.add(frame)

    if len(excluded) == num_keys:
        raise ValueError("All animation frames are excluded.")

    options = unreal.AnimPoseEvaluationOptions()
    options.evaluation_type = unreal.AnimDataEvalType.RAW
    options.should_retarget = False
    options.extract_root_motion = False

    rig = blueprint.create_control_rig()

    if rig is None:
        raise RuntimeError("Failed to create Control Rig instance.")

    rig.request_init()
    rig.request_construction()

    if not rig.execute_event("Forwards Solve"):
        raise RuntimeError("Initial Forwards Solve failed.")

    hierarchy = rig.get_hierarchy()

    if not hierarchy.get_controls():
        raise RuntimeError("No controls found.")

    keys = {
        str(key.name).casefold(): key
        for key in hierarchy.get_bones()
    }

    if not keys:
        raise RuntimeError("No Control Rig bones found.")

    input_errors = []
    roundtrip_errors = []
    input_max_errors = {
        attr: (0.0, None, None)
        for attr in tolerances
    }
    max_errors = {
        attr: (0.0, None, None)
        for attr in tolerances
    }

    bone_names = None
    input_comparisons = 0
    invalid_input_frames = 0
    compared_frames = 0
    comparisons = 0

    def compare_pose(frame, transforms, maxima):
        errors = []

        for bone, transform in transforms.items():
            actual = hierarchy.get_local_transform(
                keys[bone.casefold()], initial=False
            )
            result = _get_transform_errors(transform, actual)

            for attr, error in result.items():
                if not math.isfinite(error):
                    raise RuntimeError(
                        f"Invalid transform error: "
                        f"Frame={frame}, Bone={bone}, Attribute={attr}"
                    )

                if error > maxima[attr][0]:
                    maxima[attr] = (error, frame, bone)

            if any(result[a] > tolerances[a] for a in tolerances):
                errors.append({
                    "frame": frame,
                    "bone": bone,
                    **result,
                })

        return errors

    print("\n=== Direct Control Rig Roundtrip Test ===")
    print("Reference:", reference.get_name())
    print("Control Rig:", blueprint.get_name())
    print("Expected Frames:", num_keys)
    print("Excluded Frames:", len(excluded))

    # --------------------------------------------------
    # Direct Roundtrip
    # --------------------------------------------------

    for frame in range(num_keys):
        if frame in excluded:
            continue

        pose = reference.get_anim_pose_at_frame(frame, options)

        if not pose.is_valid():
            raise RuntimeError(f"Invalid reference pose: {frame}")

        names = [str(name) for name in pose.get_bone_names()]

        if not names:
            raise ValueError(f"No reference bones found: {frame}")

        normalized = {name.casefold() for name in names}

        if len(normalized) != len(names):
            raise ValueError(f"Duplicate reference bone names: {frame}")

        missing = normalized - set(keys)

        if missing:
            raise ValueError(f"Missing bones: {sorted(missing)}")

        if bone_names is None:
            bone_names = normalized
            print("Bones:", len(bone_names))
        elif normalized != bone_names:
            raise ValueError(f"Reference bone set changed: {frame}")

        transforms = {
            bone: pose.get_bone_pose(
                bone, unreal.AnimPoseSpaces.LOCAL
            )
            for bone in names
        }

        # 同じインスタンスを再利用し、フレームごとに姿勢を初期化する。
        hierarchy.reset_pose_to_initial(unreal.RigElementType.ALL)

        for bone, transform in transforms.items():
            hierarchy.set_local_transform(
                keys[bone.casefold()],
                transform,
                initial=False,
                affect_children=True,
            )

        # 入力が一致しないフレームはSolveの比較と区別してFAILとする。
        errors = compare_pose(frame, transforms, input_max_errors)
        input_comparisons += len(transforms)

        if errors:
            input_errors.extend(errors)
            invalid_input_frames += 1
            continue

        if not rig.execute_event("Backwards Solve"):
            raise RuntimeError(f"Backwards Solve failed: {frame}")

        if not rig.execute_event("Forwards Solve"):
            raise RuntimeError(f"Forwards Solve failed: {frame}")

        roundtrip_errors.extend(
            compare_pose(frame, transforms, max_errors)
        )
        comparisons += len(transforms)
        compared_frames += 1

        if compared_frames % 500 == 0:
            print(
                f"Compared: {compared_frames}"
                f" | Frame: {frame}"
                f" | Failed: {len(roundtrip_errors)}"
            )

    # --------------------------------------------------
    # Result
    # --------------------------------------------------

    passed = not input_errors and not roundtrip_errors

    print("\n=== Direct Roundtrip Result ===")
    print("Expected Frames:", num_keys)
    print("Excluded Frames:", len(excluded))
    print("Invalid Input Frames:", invalid_input_frames)
    print("Compared Frames:", compared_frames)
    print("Input Comparisons:", input_comparisons)
    print("Comparisons:", comparisons)
    print("Input Failed:", len(input_errors))
    print("Roundtrip Failed:", len(roundtrip_errors))

    for label, errors, maxima in (
        ("Input Pose", input_errors, input_max_errors),
        ("Roundtrip", roundtrip_errors, max_errors),
    ):
        print(f"\n=== {label} Maximum Errors ===")

        for attr, (error, frame, bone) in maxima.items():
            print(
                f"{attr.upper()}: {error:.8f}"
                f" | Frame: {frame}"
                f" | Bone: {bone}"
            )

        if errors:
            counts = {}

            for error in errors:
                bone = error["bone"]
                counts[bone] = counts.get(bone, 0) + 1

            print(f"\n=== {label} Failed Samples Per Bone ===")

            for bone, count in sorted(
                counts.items(), key=lambda item: item[1], reverse=True
            ):
                print(f"{bone}: {count}")

            print(f"\n=== {label} Error Details (First 20) ===")

            for error in errors[:20]:
                print(
                    f"Frame: {error['frame']} | Bone: {error['bone']} "
                    f"| T: {error['t']:.8f} | R: {error['r']:.8f} "
                    f"| S: {error['s']:.8f}"
                )

    print("\nPASS" if passed else "\nFAIL")

    return {
        "passed": passed,
        "expected_frames": num_keys,
        "excluded_frames": sorted(excluded),
        "invalid_input_frames": invalid_input_frames,
        "compared_frames": compared_frames,
        "input_comparisons": input_comparisons,
        "comparisons": comparisons,
        "input_errors": input_errors,
        "roundtrip_errors": roundtrip_errors,
        "input_max_errors": input_max_errors,
        "max_errors": max_errors,
    }
