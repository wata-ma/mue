import maya.cmds as cmds

from ....dependencies import cymel as cm

from .... import control
from .... import control_shape
from ....constants import XYZ, PrimaryAxis
from ....rigutils import transform


from maya import cmds

from ....dependencies import cymel as cm
from ....constants import XYZ

from .... import control as control
from .... import control_shape
from ....rigutils import transform


def create(
    eyeball_target,
    target_parent,
    primary_axis: XYZ,
    primary_axis_is_negative=False
):
    ctrl_root = control.Control.createNode(
        eyeball_target,
        "_ctrl",
        target_parent,
        rotated_by_target=True
    )

    target_end = cm.O(cmds.createNode("joint", name=eyeball_target.name() + "_aim"))

    direction = -1 if primary_axis_is_negative else 1
    end_vec = (
        transform.get_world_axis(eyeball_target, primary_axis) * 20 * direction
    )

    root_vec = ctrl_root.worldMatrix.get().asT()
    end_pos = root_vec + end_vec

    target_end.t.set(end_pos)

    ctrl_end = control.Control.createNode(
        target_end,
        "_ctrl",
        target_parent
    )

    cmds.delete(target_end)

    return ctrl_root, ctrl_end


def apply_curves(
    ctrl_root,
    ctrl_end,
    root_shape_name,
    end_shape_name,
    primary_axis,
    primary_axis_is_negative=False
):

    scale_value = 1.5

    if primary_axis == XYZ.X:
        offset = cm.Vector(2.5, 0, 0)
    elif primary_axis == XYZ.Y:
        offset = cm.Vector(0, 2.5, 0)
    elif primary_axis == XYZ.Z:
        offset = cm.Vector(0, 0, 2.5)

    if primary_axis_is_negative:
        offset *= -1

    root_shape = control_shape.apply_to_control(ctrl_root, root_shape_name, (scale_value, scale_value, scale_value), offset)
    end_shape = control_shape.apply_to_control(ctrl_end, end_shape_name, (scale_value, scale_value, scale_value))

    line = cmds.curve(d=1, p=((0, 0, 0), (1, 0, 0)), k=(0,1))
    line_shape = cm.O(cmds.listRelatives(line, children=True, shapes=True)[0])
    line_shape_tip_point = line_shape.plug(f".controlPoints[{1}]")

    # Visualize eyeball to end control.
    cmds.parent(line_shape, ctrl_end, shape=True, relative=True)
    cmds.delete(line)
    cmds.setAttr(line_shape + ".template", 1)
    mm = cm.O(cmds.createNode("multMatrix"))
    dm = cm.O(cmds.createNode("decomposeMatrix"))
    im = cm.O(cmds.createNode("inverseMatrix"))
    
    ctrl_root.matrixSum.connectTo(mm.matrixIn[0])
    ctrl_end.matrixSum.connectTo(im.inputMatrix)
    im.outputMatrix.connectTo(mm.matrixIn[1])
    mm.matrixSum.connectTo(dm.inputMatrix)
    dm.outputTranslate.connectTo(line_shape_tip_point)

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