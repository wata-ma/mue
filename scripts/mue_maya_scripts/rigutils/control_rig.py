import cymel.main as cm

def update_child_rig_parent_controls(child_targets, end_control_name: str):
    # Update existing child rigs after inserting this rig into the hierarchy.
    for child_target_ in child_targets:
        child_target = cm.O(child_target_)
        child_target.plug("parentControl").set(end_control_name)