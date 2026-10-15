# MUE

MUEは、Mayaで構築したリグをUnreal EngineのControl Rigとして再現し、アニメーションをエンジン上でも調整できるようにするオープンソースのリギングツールです。

既存のスケルトンを直接の入力として、Arm、Leg、Hand、FaceなどのRig Moduleを必要な場所へ追加してリグを構築します。

## Features

- Mayaで構築したRigをUnreal EngineのControl Rigとして再現
- 既存スケルトンを基にRigを構築
- Arm、Leg、Hand、Faceなどを必要な単位で追加
- IK / FK Match、Space Switchなどのアニメーション向け機能
- Rig構築前にスケルトンの互換性を検証

既存スケルトンにはいくつかの要件があります。

詳しくは [Skeleton Requirements](docs/skeleton_requirements.md) を参照してください。

## Supported Versions

- OS: Windows (win64)
- Maya: 2023 / 2025 / 2027

## Installation

### 1. MUEをダウンロードする

MUEを任意のディレクトリに配置してください。

例:

```text
D:\tools\mue
```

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

MUEには、同梱している `cymel` のMayaプラグインを使用するための `userSetup.py` が含まれています。

Maya起動時に、このスクリプトからMUE内部の

```text
maya/scripts/mue_maya_scripts/_vendor/cymel/plugins
```

をMayaのTrusted Plugin Locationへ登録します。

これは、同梱されている `cymel` のプラグインをMayaがロードできるようにするための処理です。

セットアップ後、Mayaを再起動してください。

### 3. MUEプラグインをロードする

Mayaの Plug-in Manager を開き、

```text
mue_maya_plugins.mll
```

をロードしてください。

必要に応じて `Auto load` を有効にしてください。

### 4. MUE Shelfを作成する

Mayaの Script Editor をPythonモードにして、以下を一度実行してください。

```python
import mue_maya_scripts.shelf as shelf
shelf.create()
```

`MUE` Shelfが作成され、MUEの各ツールへアクセスできるようになります。

## Updating

MUEを同じディレクトリで更新する場合、通常は `setup_mod_file.bat` を再実行する必要はありません。

MUEの配置場所を変更した場合は、再度実行してください。

## Uninstallation

以下のファイルを削除してください。

```text
Documents\maya\modules\mue.mod
```

Mayaから `MUE` Shelfを削除してください。

Mayaの Preferences > Security > Plugins から、MUE内部の以下のパスを削除してください。

```text
mue_maya_scripts/_vendor/cymel/plugins
```

最後に、MUE本体のディレクトリを削除してください。

## Third-party Software

MUEに含まれるサードパーティソフトウェアについては、以下を参照してください。

```text
THIRD_PARTY.md
THIRD_PARTY_LICENSES/
```

## License

MUE is licensed under the MIT License.

See `LICENSE` for details.