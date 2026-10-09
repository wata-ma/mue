from dataclasses import dataclass, fields

try:
  from PySide6 import QtWidgets
except ImportError:
  from PySide2 import QtWidgets

import maya.cmds as cmds
import maya.api.OpenMaya as om2

import cymel.main as cm

from ..rigutils import rotation
from ..gui import widget as gui_widget

def build(src, twist_joints):
    dr = rotation.decompose(src)
    dr.to_twists(twist_joints)


def create(src, src_end, num_twist_joints, parent, reverse_order=False):
    """
     reverse_order=True のとき、src から src_end にかけて twist_1, 2, 3... と配置される。
     src = hand, src_end = lowerArm のとき、
     hand から twist_1, 2, 3, lowerArm となる。

    Args:
        src (_type_): _description_
        src_end (_type_): _description_
        num_twist_joints (_type_): _description_
        parent (_type_): _description_
        reverse_order (bool, optional): _description_. Defaults to False.

    Returns:
        _type_: _description_
    """
    num_ls = [f"{num:02}" for num in range(1, num_twist_joints + 1)]
    twist_joints = [cm.O(cmds.createNode("joint", name=src.name() + "_" + num + "_twist")) for num in num_ls]
    cmds.parent(twist_joints, parent)
    
    _distributeTransformsBetween(src.name(), src_end.name(), twist_joints)

    
    if reverse_order:
        for twist in twist_joints:
            cmds.matchTransform(twist, src ,position=False, rotation=True)
            cmds.makeIdentity(twist, apply=True)
        settings = Settings()
        twist_joints = twist_joints[::-1]
        settings.add_attr(twist_joints[0])
        settings.set_attr(twist_joints, src)
        return twist_joints
    [jnt.jointOrient.set((0, 0, 0)) for jnt in twist_joints]
    [jnt.segmentScaleCompensate.set(0) for jnt in twist_joints]

    settings = Settings()
    settings.add_attr(twist_joints)
    settings.set_attr(twist_joints, src)
    return twist_joints


def _distributeTransformsBetween(from_node, to_node, twist_joints):
    srcWorldPos = cmds.xform(from_node, translation=True, query=True, worldSpace=True)
    srcVec = om2.MVector(srcWorldPos)

    dstWorldPos = cmds.xform(to_node, translation=True, query=True, worldSpace=True)
    dstVec = om2.MVector(dstWorldPos)
    
    numNodes = len(twist_joints)
    i = 1
    
    srcToDstVec = (dstVec - srcVec) 
    for node_ in twist_joints:
        posVec = srcVec + srcToDstVec * i/(numNodes + 1)
        cmds.xform(
            node_,
            translation=(posVec.x, posVec.y, posVec.z),
            worldSpace=True)
        i += 1

@dataclass
class Settings:
    postprocess: str = "postprocess"
    twistJoints: str = "twistJoints"
    sourceJoint: str = "sourceJoint"

    def add_attr(self, twist_joints):
        for twist_jnt in twist_joints:
            twist_jnt.addAttr(self.postprocess, type="message")
        twist_joints[0].addAttr(self.twistJoints, type="string")
        twist_joints[0].addAttr(self.sourceJoint, type="string")

    def set_attr(self, twist_joints, source_joint):
        twist_joints[0].plug(self.twistJoints).set(",".join([jnt.name() for jnt in twist_joints]))
        twist_joints[0].plug(self.sourceJoint).set(source_joint.name())

    def delete_attr(self, twist_joints):
        for field in fields(self):
            attr_name = getattr(self, field.name)
            for twist_jnt in twist_joints:
                if cmds.attributeQuery(attr_name, node=twist_jnt.name(), exists=True):
                    cmds.deleteAttr(twist_jnt.name() + f".{attr_name}")


    def get_data(self, first_twist_joint):
        data = {}
        twist_joints_str = first_twist_joint.plug(self.twistJoints).get()
        if "," in twist_joints_str:
            twist_joints = twist_joints_str.split(",")
        else:
            twist_joints = [twist_joints_str]
        
        data["twistJoints"] = twist_joints
        data["sourceJoint"] = first_twist_joint.plug(self.sourceJoint).get()
        return data


class BuilderWidget(QtWidgets.QWidget):
    def __init__(self, *args, **kwargs):
        super(BuilderWidget, self).__init__(*args, **kwargs)

        form_layout = QtWidgets.QFormLayout()
        
        self.src_target_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("Source Joint", self.src_target_line_edit)

        self.end_src_target_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("Source End Joint", self.end_src_target_line_edit)

        self.twist_joints_parent_line_edit = QtWidgets.QLineEdit()
        form_layout.addRow("Twist Joints Parent", self.twist_joints_parent_line_edit)

        self.num_twist_jnt_spinbox = QtWidgets.QSpinBox()
        self.num_twist_jnt_spinbox.setMinimum(1)
        self.num_twist_jnt_spinbox.setMaximum(100)
        self.num_twist_jnt_spinbox.setValue(1)
        form_layout.addRow("Num Twist Joints", self.num_twist_jnt_spinbox)

        self.reverse_order_box = QtWidgets.QCheckBox()
        form_layout.addRow("Reverse Order",self.reverse_order_box)    

        gui_widget.build_module_base_layout(
            self,
            form_layout,
            self.on_set_clicked,
            self.on_build_clicked,
            set_button_name="Set Joint And Parent")


    def on_set_clicked(self):
        sl = cmds.ls(selection=True)
        self.src_target_line_edit.setText(sl[0])
        self.end_src_target_line_edit.setText(sl[1])
        self.twist_joints_parent_line_edit.setText(sl[2])

    def on_build_clicked(self):
        src_target = cm.nt.Joint(self.src_target_line_edit.text())
        end_src_target = cm.nt.Joint(self.end_src_target_line_edit.text())
        parent = cm.O(self.twist_joints_parent_line_edit.text())
                
        num_twist_jnt = self.num_twist_jnt_spinbox.value()
        reverse_order = self.reverse_order_box.isChecked()
        twist_joints = create(
            src_target,
            end_src_target,
            num_twist_jnt,
            parent,
            reverse_order)
        build(src_target, twist_joints)