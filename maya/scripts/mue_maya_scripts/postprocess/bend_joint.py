from dataclasses import dataclass, fields

from maya import cmds

from ..dependencies import cymel as cm

from ..constants import XYZ
from ..rigutils import rotation
from ..validator import bend_joint as bend_joint_validator
from ..validator import ssc


def create(
    src_jnt,
    bend_jnt_name=None
):
    """Bend Jointを生成・配置する。"""

    if bend_jnt_name is None:
        bend_jnt_name = src_jnt.name() + "_bend"

    if cmds.objExists(bend_jnt_name):
        raise ValueError(
            f'Joint already exists: "{bend_jnt_name}"'
        )

    parents = cmds.listRelatives(
        src_jnt.name(),
        parent=True,
        fullPath=True
    ) or []

    if len(parents) != 1:
        raise ValueError(
            "Source Joint must have a parent."
        )

    bend_jnt = cm.O(cmds.createNode(
        "joint",
        name=bend_jnt_name,
        skipSelect=True
    ))

    cmds.matchTransform(
        bend_jnt,
        src_jnt,
        position=True,
        rotation=True
    )

    cmds.makeIdentity(
        bend_jnt,
        apply=True
    )

    cmds.parent(
        bend_jnt,
        parents[0]
    )

    return bend_jnt


def build(
    src_jnt,
    bend_jnt,
    connect_to_t=True,
    connect_to_s=True,
    twist_axis=XYZ.X
):
    """配置済みJointにBend機構を構築する。"""

    bend_joint_validator.validate(
        src_jnt,
        bend_jnt,
        connect_to_t=connect_to_t,
        connect_to_s=connect_to_s
    )

    ssc.warn_if_disabled([bend_jnt.name()])

    axis_orient = (
        rotation.mapping_axis_to_axis_orient(
            twist_axis
        )
    )

    # --------------------------------------------------
    # Rotation Nodes
    # --------------------------------------------------

    dr = cm.O(cmds.createNode(
        "decomposeRotate",
        name=src_jnt.name() + "_bend"
    ))

    cr = cm.O(cmds.createNode(
        "composeRotate"
    ))

    cmds.setAttr(
        dr.axisOrient.name(),
        *axis_orient
    )

    cmds.setAttr(
        cr.axisOrient.name(),
        *axis_orient
    )

    src_jnt.r.connectTo(dr.rotate)

    dr.outBendV.connectTo(cr.bendV)
    dr.outBendH.connectTo(cr.bendH)

    cr.orx.connectTo(bend_jnt.rx)
    cr.ory.connectTo(bend_jnt.ry)
    cr.orz.connectTo(bend_jnt.rz)

    # --------------------------------------------------
    # Translate / Scale
    # --------------------------------------------------

    if connect_to_t:
        src_jnt.tx.connectTo(bend_jnt.tx)
        src_jnt.ty.connectTo(bend_jnt.ty)
        src_jnt.tz.connectTo(bend_jnt.tz)

    if connect_to_s:
        src_jnt.sx.connectTo(bend_jnt.sx)
        src_jnt.sy.connectTo(bend_jnt.sy)
        src_jnt.sz.connectTo(bend_jnt.sz)

    # --------------------------------------------------
    # Postprocess Settings
    # --------------------------------------------------

    settings = Settings()

    settings.add_attr(bend_jnt)

    settings.set_attr(
        bend_jnt,
        src_jnt,
        twist_axis
    )

    return bend_jnt


@dataclass
class Settings:
    postprocess: str = "postprocess"
    bendJoint: str = "bendJoint"
    sourceJoint: str = "sourceJoint"
    twistAxis: str = "twistAxis"

    def add_attr(self, bend_joint):
        bend_joint.addAttr(self.postprocess, type="message")
        bend_joint.addAttr(self.bendJoint, type="message")
        bend_joint.addAttr(self.sourceJoint, type="string")
        bend_joint.addAttr(self.twistAxis, type="long")

    def set_attr(self, bend_joint, source_joint, twist_axis: XYZ):
        bend_joint.plug(self.sourceJoint).set(source_joint.name())
        bend_joint.plug(self.twistAxis).set(twist_axis.value)

    def delete_attr(self, bend_joint):
        for field in fields(self):
            attr_name = getattr(self, field.name)
            if cmds.attributeQuery(attr_name, node=bend_joint.name(), exists=True):
                cmds.deleteAttr(bend_joint.name() + f".{attr_name}")

    def get_data(self, bend_joint):
        data = {}
        for field in fields(self)[2:]:
            long_name = getattr(self, field.name)
            value = bend_joint.plug(long_name).get()
            data[long_name] = value
        data["bendJoint"] = bend_joint.name()
        return data