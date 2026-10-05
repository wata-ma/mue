from __future__ import annotations

from maya import cmds

import cymel.main as cm

from . rigutils import transform as mue_transform
from . rigutils import nurbsCurve

# riggimmicks, rigmodules と同階層に置いているのは、
# それらがどちらもcontrol.py に依存しているから。
# control.py は、riggimmicks, rigmodules のための機能を持っているから。
# 今後、rigrigutils に置くかも。
from maya import cmds


def reset_attributes_to_default(node: str):
    attrs = set()

    attrs.update(cmds.listAttr(node, keyable=True) or [])
    attrs.update(cmds.listAttr(node, channelBox=True) or [])

    for attr in attrs:
        plug = f"{node}.{attr}"
        if cmds.getAttr(plug, lock=True):
            continue
        if not cmds.getAttr(plug, settable=True):
            continue

        default_values = cmds.attributeQuery(
            attr,
            node=node,
            listDefault=True,
        )

        if default_values is None:
            continue

        try:
            if len(default_values) == 1:
                cmds.setAttr(plug, default_values[0])
            else:
                cmds.setAttr(plug, *default_values)

        except (RuntimeError, TypeError):
            # message, string, 特殊attributeなど
            continue
    try:
        cmds.setAttr(node + ".scalePivot", 0, 0, 0)
    except:
        pass


TAGS = ["mueControlTag", "mueControlsRootTag", "mueControlSDKTag"]


def is_mue_control(node):
    return any(
        cmds.attributeQuery(tag, node=node, exists=True)
        for tag in TAGS
    )

def reset_all_controls():
    all_nodes = cmds.ls(type="transform")
    all_controls = [node for node in all_nodes if is_mue_control(node)]

    # Auto Keyによる意図しないキー作成を防ぐ
    auto_key_state = cmds.autoKeyframe(query=True, state=True)
    try:
        if auto_key_state:
            cmds.autoKeyframe(state=False)

        for node in all_controls:
            reset_attributes_to_default(node)
    finally:
        cmds.autoKeyframe(state=auto_key_state)


class Control(cm.nt.Transform):
    @staticmethod
    def _verifyNode(mfn, name):
        return mfn.hasAttribute('mueControlTag')

    @classmethod
    def createNode(
            cls,
            target,
            suffix: str,
            parent,
            rotated_by_target=False,
            rotate_pivot=False,
            scale_pivot=False,
            **kwargs):
        # create
        nodename = super(Control, cls).createNode(**kwargs)
        name = target.name() + suffix
        ctrl = cm.O(cmds.rename(nodename, name))
        dst_node = cm.O(cmds.createNode("joint", name=ctrl + "_dst"))
        dst_node.drawStyle.set(2)
        offset_node = cm.O(cmds.createNode("joint", name=ctrl + "_offset"))        
        offset_node.drawStyle.set(2)

        # hierarchy
        cmds.parent(ctrl, dst_node)
        cmds.parent(dst_node, offset_node)
        cmds.parent(offset_node, parent)

        # position
        cmds.matchTransform(offset_node, target)
        cmds.makeIdentity(offset_node, apply=True)

        # add attr
        cmds.addAttr(ctrl, ln='mueControlTag', at='message', hidden=True)
        cmds.addAttr(ctrl, ln='matrixSum', dt='matrix', keyable=False)
        cmds.addAttr(ctrl, ln="suffix", dt="string", keyable=False)
        ctrl.suffix.set(suffix)
        # connect
        mm = cm.O(cmds.createNode("multMatrix", name=ctrl + "_matrixSum"))
        if rotated_by_target:
            cm_t = cm.O(cmds.createNode("composeMatrix"))
            ctrl.t.connectTo(cm_t.inputTranslate)
            cm_t.outputMatrix.connectTo(mm.matrixIn[0])
            target.rx.connectTo(ctrl.rx)
            target.ry.connectTo(ctrl.ry)
            target.rz.connectTo(ctrl.rz)
        else:
            ctrl.matrix.connectTo(mm.matrixIn[0])
        dst_node.matrix.connectTo(mm.matrixIn[1])
        offset_node.matrix.connectTo(mm.matrixIn[2])
        mm.matrixSum.connectTo(ctrl.matrixSum)
        
        # pivot
        ctrl.rotatePivotTranslate.lock()
        ctrl.scalePivotTranslate.lock()
        if rotate_pivot:
            ctrl.rotatePivotX.setKeyable(True)
            ctrl.rotatePivotY.setKeyable(True)
            ctrl.rotatePivotZ.setKeyable(True)
        elif not rotate_pivot:
            ctrl.rotatePivot.lock()
        if scale_pivot:
            ctrl.scalePivotX.setKeyable(True)
            ctrl.scalePivotY.setKeyable(True)
            ctrl.scalePivotZ.setKeyable(True)
        if not rotate_pivot and not scale_pivot:
            ctrl.rotatePivot.lock()
            ctrl.scalePivot.lock()
        # D キーを押したときにピボットを動かせなくなるからロックはしない。
        return cls(ctrl)
    
    @property
    def dst(self):
        return cm.O(cmds.listRelatives(self, parent=True)[0])
    
    @property
    def offset(self):
        return cm.O(cmds.listRelatives(self.dst, parent=True)[0])

    @property
    def suffix(self):
        return self.attr("suffix").get()

    @property
    def target(self):
        return cm.O(self.name().replace(self.suffix.get(), ""))

        
    def decompose_matrix_sum(self):
        dm = cm.O(cmds.createNode("decomposeMatrix"))
        self.matrixSum.connectTo(dm.inputMatrix)
        return dm


cm.nt.registerNodeClass(Control, 'transform')


class ControlRoot(cm.nt.Transform):

    @staticmethod
    def _verifyNode(mfn, name):
        return mfn.hasAttribute("mueControlsRootTag")

    @property
    def suffix(self):
        return self.attr("suffix").get()


def create_controls_root(**kwargs):
    """
    root_ctrl
    
    └global_ctrl

        └local_ctrl


    Returns:
        _type_: _description_
    """
    root_ctrl = cm.O(cmds.createNode("transform", **kwargs))
    root_ctrl.rename("root_ctrl")
    cmds.addAttr(root_ctrl, ln="mueControlsRootTag", at="message", hidden=True)
    cmds.addAttr(root_ctrl, ln="suffix", dt="string", keyable=False)
    root_ctrl = ControlRoot(root_ctrl)

    global_ctrl = cm.O(cmds.createNode("transform", **kwargs))
    global_ctrl.rename("global_ctrl")
    global_ctrl.setParent(root_ctrl)
    cmds.addAttr(global_ctrl, ln="mueControlsRootTag", at="message", hidden=True)
    cmds.addAttr(global_ctrl, ln="suffix", dt="string", keyable=False)
    global_ctrl = ControlRoot(global_ctrl)

    local_ctrl = cm.O(cmds.createNode("transform", **kwargs))
    local_ctrl.rename("local_ctrl")
    local_ctrl.setParent(global_ctrl)
    cmds.addAttr(local_ctrl, ln="mueControlsRootTag", at="message", hidden=True)
    cmds.addAttr(local_ctrl, ln="suffix", dt="string", keyable=False)
    local_ctrl = ControlRoot(local_ctrl)

    return root_ctrl, global_ctrl, local_ctrl



cm.nt.registerNodeClass(ControlRoot, 'transform')


class ControlSDK(cm.nt.Transform):
    @staticmethod
    def _verifyNode(mfn, name):
        return mfn.hasAttribute('mueControlSDKTag')

    @classmethod
    def createNode(cls, name, target, parent, **kwargs):
        # create
        nodename = super(ControlSDK, cls).createNode(**kwargs)
        ctrl = cm.O(cmds.rename(nodename, name))
        dst_node = cm.O(cmds.createNode("joint", name=ctrl + "_dst"))        
        offset_node = cm.O(cmds.createNode("joint", name=ctrl + "_offset"))        
        offset_node.drawStyle.set(2)

        # hierarchy
        cmds.parent(ctrl, dst_node)
        cmds.parent(dst_node, offset_node)
        cmds.parent(offset_node, parent)

        # position
        cmds.matchTransform(offset_node, target)
        cmds.makeIdentity(offset_node, apply=True)

        # add attr
        cmds.addAttr(ctrl, ln='mueControlSDKTag', at='message', hidden=True)
        cmds.addAttr(ctrl, ln='matrixSum', dt='matrix', keyable=False)
        cmds.addAttr(ctrl, ln='matrixSumInverse', dt='matrix', keyable=False)
        # connect
        mm = cm.O(cmds.createNode("multMatrix", name=ctrl + "_matrixSum"))
        ctrl.matrix.connectTo(mm.matrixIn[0])
        dst_node.matrix.connectTo(mm.matrixIn[1])
        offset_node.matrix.connectTo(mm.matrixIn[2])
        mm.matrixSum.connectTo(ctrl.matrixSum)
        
        mm_inv = cm.O(cmds.createNode("multMatrix", name=ctrl + "_matrixSumInverse"))
        offset_node.inverseMatrix.connectTo(mm_inv.matrixIn[0])
        dst_node.inverseMatrix.connectTo(mm_inv.inverseMatrixIn[1])
        ctrl.inverseMatrix.connectTo(mm_inv.inverseMatrixIn[2])
        mm_inv.matrixSum.connectTo(ctrl.matrixSumInverse)
        
        
        return cls(ctrl)
    
    @property
    def dst(self):
        return cm.O(cmds.listRelatives(self, parent=True)[0])
    
    @property
    def offset(self):
        return cm.O(cmds.listRelatives(self.dst, parent=True)[0])
    
    def apply_shapes(self, shape_name="hexagon_plane"):
        CURVE_INFO_PATH = "C:\\Users\\test_\\Documents\\maya\\scripts\\curveInfo"
    
        curve_info_dir = CURVE_INFO_PATH + "\\" + shape_name
        curve_json_ls = nurbsCurve.get_curve_info_json_files(curve_info_dir)
        for curve_json in curve_json_ls:
            mue_transform.create_transform_curve_from_json(curve_json)
        shapes = cmds.listRelatives(shape_name, children=True, shapes=True)
        cmds.parent(shapes, self, s=True, r=True)
        for s in shapes:
            cmds.rename(s, self + "Shape")
        cmds.delete(shape_name)
            

cm.nt.registerNodeClass(ControlSDK, 'transform')


def create_controller_chain(jnt_ls, suffix, parent):
    ctrl_chain = []
    for i, jnt in enumerate(jnt_ls):
        if i == 0:
            parent_=parent
        else:
            parent_name = jnt_ls[i-1]
            parent_ = cm.O(parent_name)
        ctrl = Control.createNode(jnt, suffix, parent_)
        ctrl_chain.append(ctrl)
        if not "joint" == cmds.nodeType(parent_):
            parent_.scale.connectTo(ctrl.offset.inverseScale)
    return ctrl_chain