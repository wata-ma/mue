import enum
import maya.cmds as cmds


class RigModuleName(enum.Enum):
    ADD_CONTROL = "addControl"
    SPINE = "spine"
    CLAVICLE = "clavicle"
    ARM = "arm"
    HAND = "hand"
    LEG = "leg"
    MOUTH = "mouth"
    EYE = "eye"
    EYEBROW = "eyebrow"


def build_common_attr(target, rig_module_name: str):
    add_mue_settings_attr(target)
    add_rig_module_attr(target)
    set_rig_module_attr(target, rig_module_name)



def build_add_control_attr(
    target,
    control,
    module_name,
    parent_control,
    ctrl_shape_name: str,
    ctrl_shape_scale,
    ctrl_shape_offset: list):

    build_common_attr(target, "addControl")
    target.addAttr("moduleName", type="string", hidden=False)
    target.addAttr("target", type="string", hidden=False)
    target.addAttr("control", type="string", hidden=False)
    target.addAttr("parentTarget", type="string", hidden=False)
    
    target.addAttr("controlShapeName", type="string", hidden=False)


    target.moduleName.set(module_name)
    target.target.set(target.name())
    target.control.set(control.name())
    target.parentTarget.set(parent_control)
    target.controlShapeName.set(ctrl_shape_name)

def build_finger_attr(
    module_name,
    targets,
    controls, 
    parent_target,
    control_shape_name,
    control_suffix):
    root_target, end_target = targets[0], targets[-1]
    build_common_attr(root_target, "hand")
    root_target.addAttr("moduleName", type="string", hidden=False)
    root_target.addAttr("rootTarget", type="string", hidden=False)
    root_target.addAttr("endTarget", type="string", hidden=False)        
    root_target.addAttr("parentTarget", type="string", hidden=False)
    root_target.addAttr("controlShapeName", type="string", hidden=False)
    root_target.addAttr("controlSuffix", type="string", hidden=False)
    root_target.addAttr("controls", type="string")
    
    root_target.moduleName.set(module_name)
    root_target.rootTarget.set(root_target.name())
    root_target.endTarget.set(end_target.name())
    root_target.parentTarget.set(parent_target.name())
    root_target.controlShapeName.set(control_shape_name)
    root_target.controlSuffix.set(control_suffix)

    
    root_target.controls.set(",".join([control.name() for control in controls]))


def build_chain_attr(targets, parent_target, module_name):
    build_common_attr(targets[0], "chain")
    targets[0].addAttr("moduleName", type="string", hidden=False)
    targets[0].addAttr("targets", type="string", hidden=False)
    targets[0].addAttr("parentTarget", type="string", hidden=False)
    
    targets[0].moduleName.set(module_name)
    targets[0].targets.set(",".join([target.name() for target in targets]))
    targets[0].parentTarget.set(parent_target)
    
    
def _mue_settings_attr():
    return "mueSettingsAttr"


def _rig_module_attr():
    return "rigModule"


def has_settings_attr(target) -> bool:
    return cmds.attributeQuery(_mue_settings_attr(), node=target, exists=True)


def add_mue_settings_attr(target):
    target.addAttr(_mue_settings_attr(), type="message", hidden=False)


def add_end_control_attr(target):
    target.addAttr("endControl", type="string", hidden=False)


def set_end_control_attr(target, end_control):
    target.endControl.set(end_control.name())


def get_end_control_attr(target) -> str:
    return target.endControl.get()


def add_rig_module_attr(target):
    target.addAttr(_rig_module_attr(), type="string", hidden=False)


def set_rig_module_attr(target, module_name: str):
    target.plug(_rig_module_attr()).set(module_name)


def get_rig_module_attr(target) -> str:
    return target.plug(_rig_module_attr()).get()