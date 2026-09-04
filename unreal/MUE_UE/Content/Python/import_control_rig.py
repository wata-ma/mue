from pathlib import Path
import json

import unreal

import constants
from rigmodules import root, add_control, spine, clavicle, arm, finger, leg_foot

import importlib
importlib.reload(root)
importlib.reload(spine)
importlib.reload(finger)


def main(
    settings_dir = Path("D:/mue-maya-scripts/samples/settings"),
    file_name = "control_rig",
    skm_object_path = "/Game/Characters/Miku/SKM_Miku.SKM_Miku"
    ):
    
    #-------------------------------------------------------
    # Init
    #-------------------------------------------------------
    skm_asset = unreal.load_asset(skm_object_path)
    shape_lib = unreal.load_asset("/MUE_UE/Shapes/MUEGizmoLibrary.MUEGizmoLibrary")
    rig = unreal.ControlRigBlueprintFactory.create_control_rig_from_skeletal_mesh_or_skeleton(
        selected_object=skm_asset
    )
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
    settings_path = settings_dir / (file_name + ".json")
    with open(settings_path, encoding="utf-8") as f:
        settings_file = json.load(f)

    for i, data in enumerate(settings_file["modules"]):
        rig_module = data["rigModule"]
        module_name = data["moduleName"]
        target = data["target"]

        if i > 0:
            parent_target = data["parentTarget"]
            parent_control = data["parentControl"]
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
                controller,
                i+1
            )
        elif rig_module == "addControl":            
            control_name = data["control"]
            control_shape = data["controlShapeName"]
            control_scale = data["control_shape_size"]
            control_offset = data["control_shape_offset"]
            cons, forwards, backwards = add_control.build(
                module_name,
                control_name,
                target,
                parent_control,
                parent_target,
                controller,
                i+1,
                control_shape,
                control_scale,
                control_offset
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
                control_name_array=ctrl,
                column_index=i+1,
                controller=controller
            )
        elif rig_module == "clavicle":
            control = data["control"][0]
            shape = data["controlShapeName"]
            scale = data["control_shape_size"][0]
            offset = data["control_shape_offset"][0]
            cons, forwards, backwards = clavicle.build(
                module_name=module_name,
                target_name=target,
                control_name=control,
                parent_control_name=parent_control,
                parent_target_name=parent_target,
                control_shape_name=shape,
                control_shape_scale=scale,
                control_shape_offset=offset,
                controller=controller,
                column_index=i+1                
            )
        elif rig_module == "arm":
            shape = data["fkControlShapeName"]
            scale = data["fk_control_shape_size"]
            offset = data["fk_control_shape_offset"]
            ctrl = data["fkControl"]
                        
            cons, forwards, backwards = arm.build(
                module_name,
                target[0],
                target[-1],
                parent_control,
                shape,
                scale,
                offset,
                ctrl,
                i+1,
                controller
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
                ctrl,
                i+1,
                controller
                )
        elif rig_module == "legFoot":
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
                i+1,
                controller
                )
        cons_nodes.append(cons)
        forwards_nodes.append(forwards)
        backwards_nodes.append(backwards)
    for i, (cons, forwards, backwards) \
        in enumerate(zip(cons_nodes[:-1], forwards_nodes[:-1], backwards_nodes[:-1])):

        controller.add_link(
            f'{cons}.ExecuteContext', f'{cons_nodes[i+1]}.ExecuteContext')
        controller.add_link(
            f'{forwards}.ExecuteContext', f'{forwards_nodes[i+1]}.ExecuteContext')
        controller.add_link(
            f'{backwards}.ExecuteContext', f'{backwards_nodes[i+1]}.ExecuteContext')


    finalize(rig)


def finalize(rig):
    # Compile / Init / Blueprint Compile
    rig.recompile_vm()
    rig.request_rig_vm_init()
    unreal.BlueprintEditorLibrary.compile_blueprint(rig)