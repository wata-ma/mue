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


def bake_animation(
    sequence,
    binding_name,
    output_animation,
):
    world = unreal.get_editor_subsystem(
        unreal.UnrealEditorSubsystem
    ).get_editor_world()

    binding = sequence.find_binding_by_name(
        binding_name
    )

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
