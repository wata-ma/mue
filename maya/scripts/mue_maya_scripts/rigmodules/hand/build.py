from maya import cmds

from mue_maya_scripts.dependencies import cymel as cm

from . import controls as hand_controls
from . import settings as hand_settings
from .. import utils as rig_module_utils
from ...import control_shape
from ...validator import influence_skeleton as inf_sk_validator
from ...rigutils import hierarchy, rig_skeleton, naming, transform, attribute
from ...rigutils.sdk import main as sdk
from ...rigutils.sdk import settings as sdk_settings
from ...riggimmicks import fkSDKChain, pick_walk



def main(finger_ranges_inf, inf_parent):
    if not finger_ranges_inf:
        raise ValueError("No finger ranges specified.")

    first_start_inf = cm.O(finger_ranges_inf[0][0])
    inf_root = rig_skeleton.validate_root_built(first_start_inf)

    finger_chains_inf = []
    for start_inf, end_inf in finger_ranges_inf:
        finger_chain_inf = _get_joint_chain(start_inf, end_inf)

        if len(finger_chain_inf) < 2:
            raise ValueError(
                f"{start_inf}: Finger chain must contain at least two joints."
            )

        inf_sk_validator.validate_ssc(finger_chain_inf, inf_root)
        inf_sk_validator.validate(finger_chain_inf, inf_root)
        finger_chains_inf.append(finger_chain_inf)

    target_parent = rig_skeleton.get_or_create_rig_joint(inf_parent)
    setup_grp = _create_setup_grp(target_parent.name() + "_setup_grp", target_parent)
    sdk_driver_ctrl = hand_controls.create_sdk_driver_control(first_start_inf, target_parent)
    # Shape Scale
    shape_sources = control_shape.get_or_create_shape_sources(sdk_driver_ctrl)
    control_shape.connect_shape_scale(
        ctrl=sdk_driver_ctrl,
        target=target_parent.name(),
        shape_sources=shape_sources,
    )
    sdk_driver_ctrl.t.lock()
    sdk_driver_ctrl.r.lock()
    sdk_driver_ctrl.s.lock()

    sdk_driver_ctrl.tx.setKeyable(False)
    sdk_driver_ctrl.ty.setKeyable(False)
    sdk_driver_ctrl.tz.setKeyable(False)

    sdk_driver_ctrl.rx.setKeyable(False)
    sdk_driver_ctrl.ry.setKeyable(False)
    sdk_driver_ctrl.rz.setKeyable(False)

    sdk_driver_ctrl.sx.setKeyable(False)
    sdk_driver_ctrl.sy.setKeyable(False)
    sdk_driver_ctrl.sz.setKeyable(False)

    sdk_driver_ctrl.addAttr(
        longName="fist",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    sdk_driver_ctrl.addAttr(
        longName="spread",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    sdk_driver_ctrl.addAttr(
        longName="open",
        attributeType="double",
        keyable=True,
        defaultValue=0,
        minValue=0,
        maxValue=1)
    sdk_driver_ctrl.addAttr(
        longName="editSDK", attributeType="bool", keyable=False, defaultValue=0)
    cmds.setAttr(sdk_driver_ctrl.editSDK.name(), e=True, channelBox=True)
    sdk_driver_ctrl.editSDK.connectTo(setup_grp.visibility)

    finger_chains_ls = []
    finger_controls_ls = []
    shape_name = "cuboid_tall"

    for finger_chain_inf in finger_chains_inf:
        finger_chain_rig_ = rig_skeleton.prepare_rig_joints(finger_chain_inf)
        finger_chain_rig = [cm.nt.Joint(target) for target in finger_chain_rig_]
        finger_chains_ls.append(finger_chain_rig)

        finger_chain_sdk = duplicate_target_chain(finger_chain_inf)
        cmds.parent(finger_chain_sdk[0], setup_grp)

        controls = hand_controls.create(finger_chain_rig, target_parent)
        pick_walk.set_pick_walk_chain(controls)
        finger_controls_ls.append(controls)
        rev = cm.O(cmds.createNode("reverse"))
        sdk_driver_ctrl.editSDK.connectTo(rev.inputX)

        for ctrl_ in controls:
            rev.outputX.connectTo(ctrl_.visibility)
        hand_controls.apply_curves(controls, shape_name)
        # Shape Scale
        for ctrl, target in zip(controls, finger_chain_rig):
            control_shape.connect_shape_scale(
                ctrl=ctrl,
                target=target.name(),
                shape_sources=shape_sources,
            )
        # SDK
        controls_sdk = hand_controls.create_sdk(
            finger_chain_sdk,
            setup_grp,
        )

        hand_controls.apply_curves(
            controls_sdk,
            "octagon",
            sdk=True,
        )

        fkSDKChain.build(
            controls,
            controls_sdk,
            finger_chain_rig,
            finger_chain_sdk,
            target_parent,
            setup_grp,
        )

        driver_type = sdk_settings.DriverType.ADD_ATTR_DOUBLE

        for ctrl_sdk in controls_sdk:
            for attr in ("fist", "spread", "open"):
                sdk.initialize_sdk(
                    sdk_driver_ctrl.plug(attr),
                    ctrl_sdk.dst,
                    driver_type,
                    driven_attr_is_rotate=True,
                )

        for target, inf in zip(finger_chain_rig, finger_chain_inf):
            attribute.connect_transform_SRT(target, cm.O(inf))

    finger_controls_root_ls = [ctrl[0] for ctrl in finger_controls_ls]
    pick_walk.set_pick_walk(finger_controls_root_ls)

    if naming.is_left(first_start_inf.name()):
        module_name = "left_hand"
    elif naming.is_right(first_start_inf.name()):
        module_name = "right_hand"
    else:
        module_name = "hand"

    for finger_controls, finger_chain_rig in zip(finger_controls_ls, finger_chains_ls):
        settings = hand_settings.Settings()
        parent_module_target = hierarchy.find_parent_with_attr(
            finger_chain_rig[0].name(), "rigModule")
        parent_control = settings.get_parent_control(cm.O(parent_module_target))

        module_target = finger_chain_rig[-1]
        end_ctrl = finger_controls[-1]
        settings.set_data(
            module_target=module_target,
            rig_module="hand",
            module_name=module_name,
            target=finger_chain_rig[0],
            end_target=module_target,
            controls=[ctrl.name() for ctrl in finger_controls],
            end_control=finger_controls[-1].name(),
            parent_control=parent_control,
            parent_target=target_parent.name(),
            control_shape_name=shape_name
        )
        child_targets = hierarchy.find_children_with_attr(
            module_target.name(), "rigModule")
        if not child_targets:
            pass
        rig_module_utils.update_child_rig_parent_controls(child_targets, end_ctrl.name())

    rig_module_utils.lock_and_hide_setup_visibility_attr(setup_grp)


def _get_joint_chain(start, end):
    """startからendまでのジョイントチェーンを取得する。"""
    start_nodes = cmds.ls(str(start), long=True, type="joint") or []
    end_nodes = cmds.ls(str(end), long=True, type="joint") or []

    if len(start_nodes) != 1 or len(end_nodes) != 1:
        raise ValueError("Start and end must each identify one joint.")

    start = start_nodes[0]
    current = end_nodes[0]
    chain = []

    while True:
        chain.append(current)

        if current == start:
            return chain[::-1]

        parent = cmds.listRelatives(
            current, parent=True, fullPath=True
        ) or []

        if not parent or cmds.nodeType(parent[0]) != "joint":
            raise ValueError(
                f"{end} must be a descendant of {start} through joints."
            )

        current = parent[0]


def duplicate_target_chain(target_chain, suffix="_sdk"):
    targets_dup = []

    for target in target_chain:
        name = target.rsplit("|", 1)[-1] + suffix
        transform.duplicate(target, name)
        targets_dup.append(cm.nt.Joint(name))

    for parent, child in zip(targets_dup, targets_dup[1:]):
        cmds.parent(child, parent)

    return targets_dup


def _create_setup_grp(name, target_parent):
    setup_grp = cm.nt.Transform(cmds.createNode("transform", name=name))
    cmds.matchTransform(setup_grp, target_parent)
    root_rig = hierarchy.find_top_parent(target_parent)
    cmds.parent(setup_grp, root_rig)
    rig_module_utils.lock_and_hide_setup_SRT_attrs(setup_grp)
    return setup_grp
