# Maya Setup

[English](maya_setup.md) | 日本語

## Installation

### 1. MUEを配置する

ダウンロードしたMUEを任意のディレクトリに配置してください。

例: `D:\tools\mue`

可能であれば、配置するパスにはスペースを含めないことを推奨します。

### 2. Maya Moduleを登録する

`Documents\maya\modules` ディレクトリが存在することを確認してください。存在しない場合は手動で作成してください。

MUEのルートディレクトリにある `setup_mod_file.bat` を実行してください。

`modules` ディレクトリ内に `mue.mod` が生成されます。

Mayaのモジュール検索先を変更している場合は、必要に応じて生成された `mue.mod` をMayaが参照するモジュールディレクトリへ移動してください。

実行後、Mayaを起動または再起動してください。

### 3. Mayaプラグインをロードする

Mayaの **Plug-in Manager** を開き、以下のプラグインをロードしてください。

- `mue_maya_plugins.mll`
- `mayaMathNodes.mll`
- `rotationDriver.py`

必要に応じて **Auto load** を有効にしてください。

### 4. MUE Shelfを作成する

Mayaの **Script Editor** をPythonモードにして、以下を実行してください。

```python
import mue_maya_scripts.shelf as shelf
shelf.create()
```

MUE Shelfが作成され、MUEの各ツールへアクセスできるようになります。

> **Note:** MUEのツールを初めて使用する際などに、Untrusted Plugin Loading警告が表示される場合があります。
>
> **Location** がMUE内の `maya/scripts/mue_maya_scripts/_vendor/cymel/plugins` であることを確認し、**Apply to all plugins in this location** にチェックを入れて **Allow** をクリックしてください。

## Updating

1. Mayaを終了してください。
2. MUE本体を新しいバージョンに入れ替えてください。
3. MUEの配置場所、または対応するMayaバージョンが変更された場合は、`setup_mod_file.bat` を再実行してください。
4. Mayaを起動してください。
5. Shelfの構成やMUEの配置場所が変更された場合は、Installationと同様に `shelf.create()` を実行してください。

## Uninstallation

1. Plug-in Managerで、Installation時に有効にした **Auto load** を解除してください。
2. MUE Shelfを削除してください。
3. **Preferences > Security > Plugins** の **My trusted plugin locations** に以下のパスが登録されている場合は削除してください。

   `<MUE>/maya/scripts/mue_maya_scripts/_vendor/cymel/plugins`

4. Mayaを終了してください。
5. `Documents\maya\modules\mue.mod` を削除してください。別のモジュールディレクトリへ移動している場合は、実際の配置先から削除してください。
6. MUE本体のディレクトリを削除してください。
