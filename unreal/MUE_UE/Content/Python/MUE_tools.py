import math
import unreal
# package path
#/Game/Characters/Mannequins/Meshes/SK_Mannequin

# object path
#/Game/Characters/Mannequins/Meshes/SK_Mannequin.SK_Mannequin


def get_all_bone_names(SKM_asset) -> list[str]:
    #SKM_asset = get_asset_by_name(SKM_name, "SkeletalMesh")
    modifier = unreal.SkeletonModifier()
    modifier.set_skeletal_mesh(SKM_asset)

    return modifier.get_all_bone_names()


def bake_anim_from_level_sequence(
    LS_name: str,
    SK_asset: unreal.Skeleton,
    AS_name_baked: str,
    AS_end_frame_MAYA: unreal.FrameNumber
    ) -> unreal.AnimSequence:
    LS_asset = load_asset_by_name(LS_name, "LevelSequence")
    editor_subsystem = unreal.get_editor_subsystem(unreal.UnrealEditorSubsystem)
    world = editor_subsystem.get_editor_world()

    bindings = LS_asset.get_bindings()
    
    factory = unreal.AnimSequenceFactory()
    #SK_asset = get_asset_by_name(SK_name, "Skeleton")
    factory.target_skeleton = SK_asset
    anim_sequence = unreal.AssetToolsHelpers.get_asset_tools().create_asset(
        asset_name=AS_name_baked,
        package_path=get_asset_package_path_by_name(LS_name, "LevelSequence"),
        asset_class=unreal.AnimSequence,
        factory=factory
    )

    opt = unreal.AnimSeqExportOption()
    opt.export_attribute_curves = True
    opt.export_transforms = True
    opt.use_custom_time_range = True 
    opt.custom_end_frame = AS_end_frame_MAYA
    
    # Bake 実行（= Bake Animation Sequence）
    unreal.SequencerTools.export_anim_sequence(world, LS_asset, anim_sequence, opt, bindings[0], False)
    return anim_sequence


def quat_dot(a: unreal.Quat, b: unreal.Quat) -> float:
    a_n = a.normalized()
    b_n = b.normalized()
    return a_n.x*b_n.x + a_n.y*b_n.y + a_n.z*b_n.z + a_n.w*b_n.w


def log_error_bones_and_frames(bones, AS_asset_MAYA, AS_asset_UE, end_frame: int, scale=True, translation=True):
    # errors が大きくなりすぎると実行に時間がかかりすぎる
    # 一定以上ループしたらエラーをraiseする
    errors_scale = []
    errors_rotation = []
    errors_translation = []
    for frame in range(end_frame + 1):
        for bone in bones:
            pose_maya = unreal.AnimationLibrary.get_bone_pose_for_frame(
                AS_asset_MAYA,
                bone,
                frame,
                False)
            pose_ue = unreal.AnimationLibrary.get_bone_pose_for_frame(
                AS_asset_UE,
                bone,
                frame,
                False)

            if scale==True:
                if not pose_maya.scale3d.is_near_equal(pose_ue.scale3d, 0.0001):
                    errors_scale.append((frame, bone))

            abs_dot = abs(quat_dot(pose_maya.rotation, pose_ue.rotation))
            if not math.isclose(1, abs_dot, rel_tol = 0.0001):
                errors_rotation.append((frame, bone, abs_dot))

            if translation==True:
                if not pose_maya.translation.is_near_equal(pose_ue.translation, 0.001):
                    errors_translation.append((frame, bone, pose_ue.translation))

    if errors_scale or errors_rotation or errors_translation:
        print("SCALE: ", "\n", *errors_scale, sep="\n")
        print("ROTATION): ", "\n", *errors_rotation, sep="\n")
        print("TRANSLATION: ", "\n", *errors_translation, sep="\n")
        return

    print("Correct!!")


def get_asset_package_path_by_name(asset_name: str, class_name: str):
    asset_registry = unreal.AssetRegistryHelpers.get_asset_registry()
    filter = unreal.ARFilter(
        class_names=[f"{class_name}"],
        recursive_paths=True,
        include_only_on_disk_assets=False
    )

    assets = asset_registry.get_assets(filter)

    for asset in assets:
        if asset.asset_name == asset_name:
            return asset.package_path


def load_asset_by_name(asset_name, class_name):
    # パスが異なり、名前が同じアセットだとバグる。とおもう。
    package_path = get_asset_package_path_by_name(asset_name, class_name)
    object_path = str(package_path) + f"/{asset_name}.{asset_name}"
    return unreal.load_asset(object_path)

# execute
#importlib.reload(MUE_tools)
"""SKM_name = "SKM_Miku1"
SK_name = "SK_Miku1"
AS_name_MAYA = "AS_Miku1_MAYA"
AS_name_UE = AS_name_MAYA.replace("_MAYA", "_UE")
LS_name = "LS_Miku1"



SKM_asset=load_asset_by_name("SKM_Miku1", "SkeletalMesh")
SK_asset=load_asset_by_name("SK_Miku1", "Skeleton")
AS_asset_MAYA=load_asset_by_name("AS_Miku1_MAYA", "AnimSequence")
bones = get_all_bone_names(SKM_asset)
end_frame =  AS_asset_MAYA.get_editor_property("number_of_sampled_frames")

AS_asset_UE = bake_anim_from_level_sequence(LS_name, SK_asset, AS_name_UE, unreal.FrameNumber(end_frame))
log_error_bones_and_frames(bones, AS_asset_MAYA, AS_asset_UE, end_frame)
"""