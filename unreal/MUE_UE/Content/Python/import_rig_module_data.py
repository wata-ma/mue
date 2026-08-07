import json
from pathlib import Path

# import from maya
def main(settings_dir = Path("D:\mue-maya-scripts\samples\settings")):
    """
    全ての json ファイルの parent_target をもとにソートして、
    output_path に出力する。

    Args:
        settings_dir (_type_, optional): _description_. Defaults to Path("D:\mue-maya-scripts\samples\settings").

    Raises:
        RuntimeError: _description_
        RuntimeError: _description_

    Returns:
        _type_: _description_
    """
    rig_module_settings_dir = settings_dir / "rig_modules_ue"
    rig_module_settings_dir.mkdir(parents=True, exist_ok=True)

    output_path = rig_module_settings_dir / ("rig_modules_ue.json")
    output_path.touch(exist_ok=True)

    rig_module_settings_dir_maya = settings_dir / "rig_modules"

    # convert_rig_modules_settings()
    def targets(module):
        """targetをlist化して返す"""
        t = module.get("target") or module["targets"]
        return t if isinstance(t, list) else [t]


    # 全モジュールを集める
    all_modules = {}

    for json_path in rig_module_settings_dir_maya.glob("*.json"):

        # 出力ファイルは入力から除外
        if json_path == output_path:
            continue

        with open(json_path, encoding="utf-8") as f:
            file = json.load(f)

        for name, module in file["modules"].items():

            # 同名モジュールチェック
            if name in all_modules:
                raise RuntimeError(
                    f"Duplicate module name: {name}\n"
                    f"File: {json_path}"
                )

            all_modules[name] = module
    if len(all_modules) == 0:
        raise
    if len(all_modules) == 1:
        output = {
            "modules": all_modules
        }

        
        with open(output_path, "w", encoding="utf-8") as f:
            json.dump(
                output,
                f,
                indent=4,
                ensure_ascii=False
            )
        print(f"Saved: {output_path}")
    else:
        # parent依存順にソート
        sorted_modules = {}
        created_targets = set()
        
        
        while len(sorted_modules) < len(all_modules):
        
            progress = False
        
            for name, module in all_modules.items():
        
                if name in sorted_modules:
                    continue
        
                parent = module["parent_target"]
        
                # 親が生成済み、またはroot
                if parent == "root" or parent in created_targets:
        
                    sorted_modules[name] = module
        
                    # targetを登録
                    created_targets.update(targets(module))
        
                    progress = True
        
        
            if not progress:
                missing = {
                    name: module["parent_target"]
                    for name, module in all_modules.items()
                    if name not in sorted_modules
                }
        
                raise RuntimeError(
                    f"循環参照または存在しない親があります:\n{missing}"
                )
        
        
        # 保存
        output = {
            "modules": sorted_modules
        }
        
        
        with open(output_path, "w", encoding="utf-8") as f:
            json.dump(
                output,
                f,
                indent=4,
                ensure_ascii=False
            )
        
        
        return output_path