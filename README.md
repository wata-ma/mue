MUE bundles cymel internally. Its userSetup.py is included to register the bundled cymel plug-in directory as atrusted Maya plug-in location.

# MUE

概要

## Features

## Repository Structure

## Requirements

現在、以下の環境をサポートしています。

- Windows
- Autodesk Maya 2023
- cymel

MUEでは一部の処理で `cymel` を使用します。

## Installation

### 1. MUEをダウンロードする

MUEを任意のディレクトリに配置してください。

例:

```text
D:\tools\mue
```

MUEはMayaの `scripts` や `plug-ins` ディレクトリへコピーする必要はありません。

可能であれば、MUEを配置するパスにはスペースを含めないことを推奨します。

### 2. Maya Moduleを登録する

MUEのルートディレクトリにある

```text
setup_mod_file.bat
```

を実行してください。

実行すると、以下のファイルが作成されます。

```text
Documents\maya\modules\mue.mod
```

このファイルから、MUEのPythonスクリプトとMayaプラグインが参照されます。

MUE本体のファイルは移動・コピーされません。

また、このセットアップでは以下を変更しません。

- `Maya.env`
- `userSetup.py`
- Windowsの環境変数
- Maya Shelf

セットアップ後、Mayaを再起動してください。

### 3. MUEプラグインをロードする

Mayaの Plug-in Manager を開き、

```text
mue_maya_plugins.mll
```

をロードしてください。

必要に応じて `Auto load` を有効にしてください。

### 4. MUE Shelfを作成する

Mayaの Script Editor を Python モードにして、以下を一度実行してください。

```python
import mue_maya_scripts.shelf as shelf
shelf.create()
```

`MUE` Shelfが作成され、MUEの各ツールへアクセスできるようになります。

## Updating

MUEを同じディレクトリに配置したまま更新する場合、通常は `mue.mod` を作り直す必要はありません。

Gitを使用している場合は、MUEディレクトリで更新できます。

```bash
git pull
```

ZIP版を使用している場合は、同じMUEディレクトリの内容を新しいバージョンへ置き換えてください。

以下の場合は `setup_mod_file.bat` を再実行してください。

- MUEの配置場所を変更した場合
- 新しいMayaバージョン用プラグインを追加した場合

## Uninstallation

MUEの登録を解除するには、以下のファイルを削除してください。

```text
Documents\maya\modules\mue.mod
```

その後、MUE本体のディレクトリを削除できます。

MUE Shelfを作成している場合は、必要に応じてMayaから `MUE` Shelfも削除してください。

## Maya Tools
  - Scripts
  - C++ Plugins

## Development
  - C++ plugin build → maya/plugins/README.md

## References
  - docs/references.md

## License