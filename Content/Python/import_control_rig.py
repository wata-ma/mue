from pathlib import Path
import json

import unreal

import constants
from rigmodules import (
    root,
    add_control,
    spine,
    clavicle,
    arm,
    finger,
    leg_foot,
    mouth,
    eyelid,
    eyeball,
    eyebrow
)


def main(
    settings_path,
    skm_object_path,
    skeletal_mesh_prefix="SKM_"
):
    settings_path = Path(settings_path.strip('"'))
    with open(settings_path, encoding="utf-8") as f:
        settings_file = json.load(f)
    
    modules = settings_file["modules"]
    # + initialize + finalize
    total_work = len(modules) + 2
    with unreal.ScopedSlowTask(
        total_work,
        "Importing Control Rig..."
    ) as slow_task:
        slow_task.make_dialog_delayed(0.1, False)
        #-------------------------------------------------------
        # Init
        #-------------------------------------------------------
        slow_task.enter_progress_frame(
            1,
            "Initializing Control Rig...",
        )

        skm_asset = unreal.load_asset(skm_object_path)
        shape_lib = unreal.load_asset("/MUE_UE/Shapes/MUEGizmoLibrary.MUEGizmoLibrary")
        rig = \
            unreal.ControlRigBlueprintFactory.create_control_rig_from_skeletal_mesh_or_skeleton(
            selected_object=skm_asset)
        rig.set_editor_property("shape_libraries", [shape_lib])
        controller = rig.get_controller()
        cons_nodes = []
        forwards_nodes = []
        backwards_nodes = []
        construction_node = "PrepareForExecution"
        controller.add_unit_node_from_struct_path(
            '/Script/ControlRig.RigUnit_PrepareForExecution',
            'Execute',
            unreal.Vector2D(0, constants.CONSTRUCTION_Y),
            construction_node)
        cons_nodes.append(construction_node)
        
        forwards_solve_node = 'BeginExecution'
        controller.add_unit_node_from_struct_path(
            '/Script/ControlRig.RigUnit_BeginExecution',
            'Execute',
            unreal.Vector2D(0, constants.FORWARDS_SOLVE_Y),
            forwards_solve_node)
        forwards_nodes.append(forwards_solve_node)
        
        backwards_solve_node ='InverseExecution'
        controller.add_unit_node_from_struct_path(
            '/Script/ControlRig.RigUnit_InverseExecution',
            'Execute',
            unreal.Vector2D(0, constants.BACKWARDS_SOLVE_Y),
            backwards_solve_node)
        backwards_nodes.append(backwards_solve_node)
        
        #-------------------------------------------------------
        # ここから、json file を読み込む。
        #-------------------------------------------------------
        # Create control rig function node.
        for i, data in enumerate(modules):
            rig_module = data["rigModule"]
            module_name = data["moduleName"]
            target = data["target"]
            slow_task.enter_progress_frame(
                1,
                f"Building {module_name}...",
            )
            try:
                rgb = data["control_shape_rgb"]
            except:
                rgb = data["fk_control_shape_rgb"]
            if i > 0:
                # i == 0 のときは root だから、parent は無い。
                parent_target = data["parentTarget"]
                parent_control = data["parentControl"]
            column_index = i+1
            if rig_module == "root":
                ctrl = data["control"]
                control_shape = data["controlShapeName"]
                control_scale = data["control_shape_size"]
                control_offset = data["control_shape_offset"]      

                cons, forwards, backwards = root.build(
                    target,
                    ctrl,
                    control_shape,
                    control_scale,
                    control_offset,
                    rgb,
                    controller,
                    column_index
                )
            elif rig_module == "addControl" or rig_module == "head":
                control_name = data["control"]
                parent_control = data["parentControl"]
                control_shape = data["controlShapeName"]
                control_scale = data["control_shape_size"]
                control_offset = data["control_shape_offset"]
                cons, forwards, backwards = add_control.build(
                    module_name,
                    control_name,
                    target,
                    parent_control,
                    controller,
                    column_index,
                    control_shape,
                    control_scale,
                    control_offset,
                    rgb
                )
            elif rig_module == "spine":
                shape = data["fkControlShapeName"]
                scale = data["fk_control_shape_size"]
                offset = data["fk_control_shape_offset"]
                ctrl = data["fkControl"]
                cons, forwards, backwards = spine.build(
                    module_name=module_name,
                    root_target_name=target[0],
                    end_target_name=target[-1],
                    parent_control_name=parent_control,
                    control_shape_name=shape,
                    control_shape_scale_array=scale,
                    control_shape_offset_array=offset,
                    control_shape_rgb=rgb,
                    control_name_array=ctrl,
                    column_index=column_index,
                    controller=controller
                )
            elif rig_module == "clavicle":
                control = data["control"]
                scale = data["control_shape_size"]
                offset = data["control_shape_offset"]
                cons, forwards, backwards = clavicle.build(
                    module_name=module_name,

                    parent_control_name=parent_control,
                    parent_target_name=parent_target,

                    target_name=target,
                    root_control_name=control[0],
                    control_shape_name=data["controlShapeName"],
                    control_shape_scale=scale[0],
                    control_shape_offset=offset[0],


                    end_target_name=data["endTarget"],
                    end_control_name=control[1],
                    end_control_shape_name=data["endControlShapeName"],
                    end_control_shape_scale=scale[1],
                    end_control_shape_offset=offset[1],
                    
                    control_shape_rgb=rgb,
                    controller=controller,
                    column_index=column_index                
                )
            elif rig_module == "arm":
                shape = data["fkControlShapeName"]
                scale = data["fk_control_shape_size"]
                offset = data["fk_control_shape_offset"]
                ctrl = data["fkControl"]
                target_parent = data["parent_target"]
                cons, forwards, backwards = arm.build(
                    module_name,
                    target[0],
                    target[-1],
                    parent_control,
                    shape,
                    scale,
                    offset,
                    rgb,
                    ctrl,
                    column_index,
                    controller,
                    target_parent
                )

            elif rig_module == "hand":
                end_target = data["endTarget"]
                shape = data["controlShapeName"]
                scale = data["control_shape_size"]
                offset = data["control_shape_offset"]
                ctrl = data["controls"]
                            
                cons, forwards, backwards = finger.build(
                    module_name,
                    target,
                    end_target,
                    parent_control,
                    shape,
                    scale,
                    offset,
                    rgb,
                    ctrl,
                    column_index,
                    controller
                    )
            elif rig_module == "legFoot" or rig_module == "legRevFoot":
                shape = data["fkControlShapeName"]
                scale = data["fk_control_shape_size"]
                offset = data["fk_control_shape_offset"]
                ctrl = data["fkControl"]
                cons, forwards, backwards = leg_foot.build(
                    module_name,
                    target[0],
                    target[2],
                    parent_control,
                    shape,
                    scale[0:3],
                    offset[0:3],
                    ctrl[0:3],
                    
                    target[3],
                    ctrl[3],
                    shape,
                    scale[3],
                    offset[3],

                    rgb,

                    column_index,
                    controller
                    )
            elif rig_module == "mouth":
                cons, forwards, backwards = mouth.build(
                    module_name,
                    target,
                    data["control"],
                    parent_control,
                    data["controlShapeName"],
                    data["control_shape_size"],
                    data["control_shape_offset"],
                    data["control_shape_rgb"],
                    column_index,
                    controller)

            elif rig_module == "eyelid":
                cons, forwards, backwards = eyelid.build(
                    module_name,
                    target,
                    data["control"],
                    parent_control,
                    data["controlShapeName"],
                    data["control_shape_size"],
                    data["control_shape_offset"],
                    data["control_shape_rgb"],
                    column_index,
                    controller)

            elif rig_module == "eyeball":
                cons, forwards, backwards = eyeball.build(
                    module_name,
                    target,
                    data["control"],
                    parent_control,
                    data["controlShapeName"],
                    data["control_shape_size"],
                    data["control_shape_offset"],
                    data["control_shape_rgb"],
                    column_index,
                    controller
                )

            elif rig_module == "eyebrow":
                cons, forwards, backwards = eyebrow.build(
                    module_name,
                    target,
                    data["control"],
                    parent_control,
                    data["controlShapeName"],
                    data["control_shape_size"],
                    data["control_shape_offset"],
                    data["control_shape_rgb"],
                    column_index,
                    controller)     
                
            cons_nodes.append(cons)
            forwards_nodes.append(forwards)
            backwards_nodes.append(backwards)
        
        # Connect
        for i, (cons, forwards, backwards) \
            in enumerate(zip(cons_nodes[:-1], forwards_nodes[:-1], backwards_nodes[:-1])):

            controller.add_link(
                f'{cons}.ExecuteContext', f'{cons_nodes[i+1]}.ExecuteContext')
            controller.add_link(
                f'{forwards}.ExecuteContext', f'{forwards_nodes[i+1]}.ExecuteContext')
            controller.add_link(
                f'{backwards}.ExecuteContext', f'{backwards_nodes[i+1]}.ExecuteContext')

        slow_task.enter_progress_frame(
            1,
            "Finalizing Control Rig...",
        )
        finalize(rig)

        old_path = rig.get_path_name()
        package_path = old_path.rsplit("/", 1)[0]

        asset_name = skm_asset.get_name()

        if asset_name.startswith(skeletal_mesh_prefix):
            asset_name = asset_name[len(skeletal_mesh_prefix):]

        new_path = f"{package_path}/CR_{asset_name}"

        if unreal.EditorAssetLibrary.does_asset_exist(new_path):
            raise RuntimeError(f"Asset already exists: {new_path}")

        if not unreal.EditorAssetLibrary.rename_asset(old_path, new_path):
            raise RuntimeError(f"Failed to rename Control Rig: {new_path}")


def finalize(rig):
    # Compile / Init / Blueprint Compile
    rig.recompile_vm()
    rig.request_rig_vm_init()
    unreal.BlueprintEditorLibrary.compile_blueprint(rig)