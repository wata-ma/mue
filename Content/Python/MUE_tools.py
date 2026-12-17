import math

import unreal

import animation_validation as av


def get_all_bone_names(skeletal_mesh) -> list[str]:
    """Skeletal Meshの全ボーン名を取得する。"""
    if not isinstance(skeletal_mesh, unreal.SkeletalMesh):
        raise ValueError("Invalid Skeletal Mesh.")

    modifier = unreal.SkeletonModifier()
    modifier.set_skeletal_mesh(skeletal_mesh)

    return [
        str(name)
        for name in modifier.get_all_bone_names()
    ]


def bake_anim_from_level_sequence(
    sequence,
    reference_animation,
    binding_name,
    suffix="_baked",
):
    """Level SequenceからAnimation Sequenceをベイクする。"""
    if not isinstance(sequence, unreal.LevelSequence):
        raise ValueError("Invalid Level Sequence.")

    if not isinstance(reference_animation, unreal.AnimSequence):
        raise ValueError("Invalid reference animation.")

    binding = sequence.find_binding_by_name(binding_name)

    if not binding.is_valid():
        raise ValueError(f"Binding not found: {binding_name}")

    output_animation = av.get_or_create_animation(
        reference_animation,
        suffix,
    )

    return av.bake_animation(
        sequence=sequence,
        binding_name=binding_name,
        output_animation=output_animation,
        binding=binding,
    )


def compare_animations(
    reference_animation,
    target_animation,
    bones=None,
    translation_tolerance=0.001,
    rotation_tolerance=0.01,
    scale_tolerance=0.0001,
    end_frame=None,
):
    """2つのAnimation SequenceのLocal Transformを比較する。"""
    if not isinstance(reference_animation, unreal.AnimSequence):
        raise ValueError("Invalid reference animation.")

    if not isinstance(target_animation, unreal.AnimSequence):
        raise ValueError("Invalid target animation.")

    if (
        reference_animation.get_editor_property("skeleton")
        != target_animation.get_editor_property("skeleton")
    ):
        raise ValueError("Skeleton mismatch.")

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
    if (
        reference_rate.numerator * target_rate.denominator
        != target_rate.numerator * reference_rate.denominator
    ):
        raise ValueError("Animation frame rate mismatch.")

    reference_keys = reference_model.get_number_of_keys()
    target_keys = target_model.get_number_of_keys()

    if abs(reference_length - target_length) > 1e-6:
        raise ValueError(
            f"Animation length mismatch: "
            f"{reference_length} != {target_length}"
        )

    if reference_keys != target_keys:
        raise ValueError(
            f"Animation key count mismatch: "
            f"{reference_keys} != {target_keys}"
        )

    if reference_keys < 1:
        raise ValueError("No animation keys found.")

    if end_frame is None:
        end_frame = reference_keys - 1

    if not 0 <= end_frame < reference_keys:
        raise ValueError("Invalid end frame.")

    options = unreal.AnimPoseEvaluationOptions()
    options.evaluation_type = unreal.AnimDataEvalType.RAW
    options.should_retarget = False
    options.extract_root_motion = False

    tolerances = {
        "t": translation_tolerance,
        "r": rotation_tolerance,
        "s": scale_tolerance,
    }

    errors = []
    max_errors = {
        attr: (0.0, None, None)
        for attr in tolerances
    }

    if bones is not None:
        bones = list(dict.fromkeys(str(bone) for bone in bones))

    # --------------------------------------------------
    # Compare
    # --------------------------------------------------

    for frame in range(end_frame + 1):
        reference_pose = reference_animation.get_anim_pose_at_frame(
            frame, options
        )
        target_pose = target_animation.get_anim_pose_at_frame(
            frame, options
        )

        if not reference_pose.is_valid():
            raise RuntimeError(f"Invalid reference pose: {frame}")

        if not target_pose.is_valid():
            raise RuntimeError(f"Invalid target pose: {frame}")

        reference_bones = [
            str(name) for name in reference_pose.get_bone_names()
        ]

        if bones is None:
            bones = reference_bones

        if not bones:
            raise ValueError("No bones to compare.")

        missing = set(bones) - set(reference_bones)
        missing |= set(bones) - {
            str(name) for name in target_pose.get_bone_names()
        }

        if missing:
            raise ValueError(f"Missing bones: {sorted(missing)}")

        for bone in bones:
            reference_transform = reference_pose.get_bone_pose(
                bone, unreal.AnimPoseSpaces.LOCAL
            )
            target_transform = target_pose.get_bone_pose(
                bone, unreal.AnimPoseSpaces.LOCAL
            )

            result = av._get_transform_errors(
                reference_transform,
                target_transform,
            )

            for attr, error in result.items():
                if not math.isfinite(error):
                    raise RuntimeError(
                        f"Invalid error: Frame={frame}, Bone={bone}"
                    )

                if error > max_errors[attr][0]:
                    max_errors[attr] = (error, frame, bone)

            if any(
                tolerance is not None
                and result[attr] > tolerance
                for attr, tolerance in tolerances.items()
            ):
                errors.append({
                    "frame": frame,
                    "bone": bone,
                    **result,
                })

    # --------------------------------------------------
    # Result
    # --------------------------------------------------

    print("\n=== Animation Comparison ===")
    print(f"Reference: {reference_animation.get_name()}")
    print(f"Target: {target_animation.get_name()}")
    print(f"Length: {reference_length:.8f}")
    print(f"Frames: {end_frame + 1}")
    print(f"Bones: {len(bones)}")
    print(f"Comparisons: {(end_frame + 1) * len(bones)}")
    print(f"Failed: {len(errors)}")

    print("\n=== Maximum Errors ===")

    for attr, (error, frame, bone) in max_errors.items():
        print(
            f"{attr.upper()}: {error:.8f} "
            f"| Frame: {frame} | Bone: {bone}"
        )

    if errors:
        print("\n=== Failed Samples Per Bone ===")

        counts = {}

        for error in errors:
            bone = error["bone"]
            counts[bone] = counts.get(bone, 0) + 1

        for bone, count in sorted(
            counts.items(),
            key=lambda item: item[1],
            reverse=True,
        ):
            print(f"{bone}: {count}")

        print("\n=== Error Details (First 20) ===")

        for error in errors[:20]:
            print(
                f"Frame: {error['frame']} "
                f"| Bone: {error['bone']} "
                f"| T: {error['t']:.8f} "
                f"| R: {error['r']:.8f} "
                f"| S: {error['s']:.8f}"
            )

    print("\nFAIL" if errors else "\nPASS")

    return errors


def log_error_bones_and_frames(
    bones,
    AS_asset_MAYA,
    AS_asset_UE,
    end_frame,
    scale=True,
    translation=True,
):
    """旧比較関数との互換用。"""
    return compare_animations(
        reference_animation=AS_asset_MAYA,
        target_animation=AS_asset_UE,
        bones=bones,
        end_frame=end_frame,
        translation_tolerance=0.001 if translation else None,
        scale_tolerance=0.0001 if scale else None,
    )