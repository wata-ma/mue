import math

import maya.cmds as cmds


def get_local_matrices(nodes):
    return [
        cmds.getAttr(node + ".matrix")
        for node in nodes
    ]


def assert_matrices_equal(before, after, tolerance=1e-4):
    assert len(before) == len(after)

    for mat, after_mat in zip(before, after):
        assert_matrix_equal(mat, after_mat, tolerance)


def assert_matrix_equal(before, after, tolerance=1e-4):
    assert len(before) == len(after) == 16

    assert all(
        math.isclose(a, b, rel_tol=0.0, abs_tol=tolerance)
        for a, b in zip(before, after)
    )
