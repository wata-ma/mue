import math

import pytest

import maya.cmds as cmds

from mue_maya_scripts._vendor.cymel import main as cm
from mue_maya_scripts.rigmodules.root import build as build_root
from mue_maya_scripts.rigmodules.spine import build as build_spine
from tests.maya.utils.skeleton import create_valid_spine_skeleton


@pytest.fixture(scope="function")
def new_scene():
    cmds.file(new=True, force=True)


@pytest.mark.parametrize("joint_count", (3, 4, 5, 20, 30))
def test_valid_build(new_scene, joint_count):
    spine_skeleton = create_valid_spine_skeleton(joint_count)

    inf_root = cm.O(spine_skeleton["root"])
    build_root.main(inf_root)

    infs = [cm.O(joint) for joint in spine_skeleton["spine"]]
    mat_ls = [cmds.getAttr(inf + ".matrix") for inf in infs]

    build_spine.main(
        infs=infs,
        inf_parent=cm.O(spine_skeleton["parent"])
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
