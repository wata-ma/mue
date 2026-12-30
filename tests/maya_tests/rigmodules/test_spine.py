import pytest

from mue_maya_scripts._vendor.cymel import main as cm
from mue_maya_scripts.rigmodules.root import build as build_root
from mue_maya_scripts.rigmodules.spine import build as build_spine

from tests.maya_tests.utils.skeleton import create_valid_spine_skeleton
from tests.maya_tests.utils.matrix import (
    get_local_matrices,
    assert_matrices_equal,
)


@pytest.mark.parametrize("joint_count", (3, 4, 5, 20, 30))
def test_valid_build(new_scene, joint_count):
    skeleton = create_valid_spine_skeleton(joint_count)

    build_root.main(cm.O(skeleton["root"]))

    infs = [cm.O(joint) for joint in skeleton["spine"]]

    before = get_local_matrices(infs)

    build_spine.main(
        infs=infs,
        inf_parent=cm.O(skeleton["parent"])
    )

    after = get_local_matrices(infs)

    assert_matrices_equal(before, after)
