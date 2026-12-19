from mue_maya_scripts.dependencies import cymel as cm


def lock_and_hide_setup_SRT_attrs(setup_grp):
    setup_grp.t.lock()
    setup_grp.r.lock()
    setup_grp.s.lock()
    setup_grp.rotatePivot.lock()
    setup_grp.rotatePivotTranslate.lock()
    setup_grp.scalePivot.lock()
    setup_grp.scalePivotTranslate.lock()
    
    for xyz in "xyz":
        setup_grp.plug(f"t{xyz}").setKeyable(False)
        setup_grp.plug(f"r{xyz}").setKeyable(False)
        setup_grp.plug(f"s{xyz}").setKeyable(False)


def lock_and_hide_setup_visibility_attr(setup_grp):
    try:
        setup_grp.visibility.set(False)
    except:
        pass
    setup_grp.visibility.lock()
    setup_grp.visibility.setKeyable(False)


def update_child_rig_parent_controls(child_targets, end_control_name: str):
    # Update existing child rigs after inserting this rig into the hierarchy.
    for child_target_ in child_targets:
        child_target = cm.O(child_target_)
        child_target.plug("parentControl").set(end_control_name)