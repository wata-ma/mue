from maya import cmds

from mue_maya_scripts.dependencies import cymel as cm

from ... import control as mue_ctrl
from ... import control_shape as ctrl_shape
from ...rigutils import transform as mue_transform
from ...rigutils import naming as mue_naming


def create(target_root, target_end, target_parent):
    ctrl_root = mue_ctrl.Control.createNode(
        name=target_root.name() + "_ctrl",
        world_matrix=target_root.worldMatrix.get(),
        parent=target_parent
    )

    world_matrix = target_root.worldMatrix.get().asRM()
    world_matrix.setTranslation(target_end.worldMatrix.get().asT())

    ctrl_end = mue_ctrl.Control.createNode(
        name=target_end.name() + "_end_ctrl",
        world_matrix=world_matrix,
        parent=target_parent,
    )

    return ctrl_root, ctrl_end


def apply_curves(ctrl_root, ctrl_end, root_shape_name, end_shape_name):

    dist_clavicle = mue_transform.get_distance(ctrl_root, ctrl_end)

    scale_multiplier = 0.3
    scale_value = dist_clavicle * scale_multiplier
    root_shape = ctrl_shape.apply_to_control(ctrl_root, root_shape_name, (scale_value, scale_value, scale_value))

    scale_multiplier = 0.8
    scale_value = dist_clavicle * scale_multiplier
    end_shape = ctrl_shape.apply_to_control(ctrl_end, end_shape_name, (scale_value, scale_value, scale_value))

    line = cmds.curve(d=1, p=((0, 0, 0), (1, 0, 0)), k=(0,1))
    line_shape = cm.O(cmds.listRelatives(line, children=True, shapes=True)[0])
    line_shape_tip_point = line_shape.plug(f".controlPoints[{1}]")

    cmds.parent(line_shape, ctrl_root, shape=True, relative=True)
    cmds.delete(line)
    cmds.setAttr(line_shape + ".template", 1)

    root_shape.plug("center").connectTo(line_shape_tip_point)
    
    cmds.move(dist_clavicle, dist_clavicle, 0, f"{root_shape.name()}.cv[*]", relative=True, worldSpace=True)
    if mue_naming.is_right(ctrl_root.name()):
        cmds.move(-dist_clavicle, -dist_clavicle, 0, f"{root_shape.name()}.cv[*]", relative=True, worldSpace=True)

    return root_shape, end_shape

def lock_and_hide_unused_attributes(ctrl_root, ctrl_end):
    ctrl_root.r.lock()

    ctrl_root.rx.setKeyable(False)
    ctrl_root.ry.setKeyable(False)
    ctrl_root.rz.setKeyable(False)

    ctrl_end.r.lock()

    ctrl_end.rx.setKeyable(False)
    ctrl_end.ry.setKeyable(False)
    ctrl_end.rz.setKeyable(False)

    ctrl_end.s.lock()

    ctrl_end.sx.setKeyable(False)
    ctrl_end.sy.setKeyable(False)
    ctrl_end.sz.setKeyable(False)