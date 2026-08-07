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


def add_rig_module_attr(target):
    target.addAttr(_rig_module_attr(), type="string", hidden=False)


def set_rig_module_attr(target, module_name: str):
    target.plug(_rig_module_attr()).set(module_name)


def get_rig_module_attr(target) -> str:
    return target.plug(_rig_module_attr()).get()