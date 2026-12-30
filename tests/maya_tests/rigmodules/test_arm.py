import pytest

from mue_maya_scripts._vendor.cymel import main as cm
from mue_maya_scripts.constants import PrimaryAxis, SecondaryAxis
from mue_maya_scripts.rigmodules.root import build as build_root
from mue_maya_scripts.rigmodules.arm import build as build_arm

from tests.maya_tests.utils.skeleton import create_valid_arm_skeleton
from tests.maya_tests.utils.matrix import (
    get_local_matrices,
    assert_matrices_equal,
)


@pytest.mark.parametrize("side", ("l", "r"))
@pytest.mark.parametrize("primary_axis", list(PrimaryAxis))
@pytest.mark.parametrize("secondary_axis", list(SecondaryAxis))
def test_valid_build(new_scene, side, primary_axis, secondary_axis):
    skeleton = create_valid_arm_skeleton(
        side,
        primary_axis,
        secondary_axis
    )

    build_root.main(cm.O(skeleton["root"]))

    infs = [
        cm.O(skeleton["upperarm"]),
        cm.O(skeleton["lowerarm"]),
        cm.O(skeleton["hand"]),
    ]

    before = get_local_matrices(infs)

    build_arm.main(
        infs=infs,
        inf_parent=cm.O(skeleton["parent"]),
        primary_axis=primary_axis,
        secondary_axis=secondary_axis
    )

    after = get_local_matrices(infs)

    assert_matrices_equal(before, after)
