import math

import unreal

from animation_validation import _get_transform_errors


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