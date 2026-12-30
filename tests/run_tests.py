import sys
from pathlib import Path

import maya.standalone


root = Path(__file__).resolve().parents[1]

maya.standalone.initialize()

try:
    import pytest

    import maya.cmds as cmds

    cmds.loadPlugin("matrixNodes.mll", quiet=True)
    cmds.loadPlugin("quatNodes.mll", quiet=True)

    version = str(cmds.about(majorVersion=True))

    sys.path.insert(0, str(root))
    sys.path.insert(0, str(root / "maya" / "scripts"))
    plugin_dir = root / "maya" / "plugins" / "plug-ins" / version

    cmds.loadPlugin(str(plugin_dir / "mayaMathNodes.mll"), quiet=True)
    cmds.loadPlugin(str(root / "maya" / "plugins" / "rotationDriver.mll"), quiet=True)
    cmds.loadPlugin(str(plugin_dir / "mue_maya_plugins.mll"), quiet=True)

    sys.exit(pytest.main([
        str(root / "tests" / "maya_tests"),
        "--rootdir=" + str(root),
        "-v",
        "-s",
        *sys.argv[2:],
    ]))

finally:
    maya.standalone.uninitialize()
