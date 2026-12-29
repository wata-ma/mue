import math

import pytest

import maya.cmds as cmds

from mue_maya_scripts._vendor.cymel import main as cm
from mue_maya_scripts.constants import PrimaryAxis, SecondaryAxis
from mue_maya_scripts.rigmodules.root import build as build_root
from mue_maya_scripts.rigmodules.arm import build as build_arm
from tests.maya.utils.skeleton import create_valid_arm_skeleton


@pytest.fixture(scope="function")
def new_scene():
    cmds.file(new=True, force=True)


@pytest.mark.parametrize("side", ("l", "r"))
@pytest.mark.parametrize("primary_axis", list(PrimaryAxis))
@pytest.mark.parametrize("secondary_axis", list(SecondaryAxis))
def test_valid_build(new_scene, side, primary_axis, secondary_axis):
    arm_skeleton = create_valid_arm_skeleton(
        side,
        primary_axis,
        secondary_axis
    )
    inf_root = cm.O(arm_skeleton["root"])
    build_root.main(inf_root)
    infs = [cm.O(arm_skeleton["upperarm"]), cm.O(arm_skeleton["lowerarm"]), cm.O(arm_skeleton["hand"])]
    mat_ls = [cmds.getAttr(inf + ".matrix") for inf in infs]

    build_arm.main(
        infs = infs,
        inf_parent = cm.O(arm_skeleton["parent"]),
        primary_axis = primary_axis,
        secondary_axis = secondary_axis
    )

    after_mat_ls = [cmds.getAttr(inf + ".matrix") for inf in infs]

    for mat, after_mat in zip(mat_ls, after_mat_ls):
        assert_matrix_equal(mat, after_mat)


def assert_matrix_equal(before, after, tolerance=1e-4):
    assert len(before) == len(after) == 16

    assert all(
        math.isclose(a, b, rel_tol=0.0, abs_tol=tolerance)
        for a, b in zip(before, after)
    )
