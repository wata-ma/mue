import importlib
import sys


def reload_package(package_name: str):
    modules = [
        module
        for name, module in sys.modules.items()
        if (
            name == package_name
            or name.startswith(package_name + ".")
        )
        and not name.startswith(package_name + "._vendor")
        and module is not None
    ]

    # 子モジュールから先にreload
    modules.sort(
        key=lambda module: module.__name__.count("."),
        reverse=True,
    )

    for module in modules:
        importlib.reload(module)