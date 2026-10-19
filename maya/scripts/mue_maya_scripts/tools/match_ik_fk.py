from mue_maya_scripts.dependencies import cymel as cm

from ..rigmodules.arm import match as arm_match
from ..rigmodules.legfoot import match as legfoot_match
from ..rigmodules.legrevfoot import match as legrevfoot_match


MATCH_MODULES = {
    "arm": arm_match,
    "legFoot": legfoot_match,
    "legRevFoot": legrevfoot_match,
}


def main():
    selected = cm.selection()
    if not selected:
        raise ValueError("Select a rig control.")

    ctrl = selected[0]

    if not ctrl.hasAttr("moduleTarget"):
        raise ValueError(
            f"{ctrl}: Selected node is not a supported rig control."
        )

    module_target = cm.O(ctrl.moduleTarget.get())
    rig_module = module_target.rigModule.get()

    match_module = MATCH_MODULES.get(rig_module)

    if match_module is None:
        raise ValueError(
            f"{rig_module}: IK/FK match is not supported."
        )

    if ctrl.fk.get():
        match_module.fk_to_ik(ctrl)
    else:
        match_module.ik_to_fk(ctrl)