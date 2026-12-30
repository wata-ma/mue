import pytest

import maya.cmds as cmds


@pytest.fixture(scope="function")
def new_scene():
    cmds.file(new=True, force=True)
