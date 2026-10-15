# MUE

MUEは、Mayaで作成したリグとアニメーションをUnreal Engineへ持ち込み、Control Rigを使ってエンジン上でも調整できるワークフローを目指したリギングツールです。

## Design Principles

**MayaからUEへ、編集可能な状態をつなぐ**

Mayaで作成したリグの構造をデータとして書き出し、Unreal Engineへ移したあともアニメーションを編集できることを重視します。

**必要な機能を、小さく組み合わせる**

MUEは万能なAuto Rigを目指しません。

Arm、Leg、Hand、FaceなどのRig Moduleを、必要な場所へ追加してリグを構築します。

**既存のデータをなるべく壊さない**

Influence SkeletonとRig Skeletonの役割を分離し、元のスケルトンや既存の接続をできるだけ維持します。

また、問題のある入力をそのまま処理せず、必要に応じてビルド前に検証します。

**ユーザー環境への変更を最小限にする**

MUE本体はMayaの `scripts` や `plug-ins` ディレクトリへコピーせず、Maya Moduleから参照します。

`Maya.env`、ユーザー自身の `userSetup.py`、Windowsの環境変数を直接変更せず、依存ライブラリも可能な限りMUE内部に同梱します。

## Supported Versions

現在、MUEのC++プラグインは以下のMayaバージョン向けにビルドされています。

-Windows

- Maya 2023
- Maya 2025
- Maya 2027

## Repository Structure

```text
mue/
├─ maya/
│  ├─ plugins/
│  │  └─ plug-ins/
│  └─ scripts/
│     ├─ userSetup.py
│     └─ mue_maya_scripts/
│        ├─ dependencies/
│        └─ _vendor/
│           └─ cymel/
├─ unreal/
├─ setup_mod_file.bat
├─ THIRD_PARTY.md
└─ THIRD_PARTY_LICENSES/
```

`mue_maya_scripts/_vendor` には、MUE内部で使用するサードパーティライブラリを配置しています。

MUEのコードからは `_vendor` を直接使用せず、`mue_maya_scripts.dependencies` を経由して参照します。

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

MUEを同じディレクトリに配置したまま更新する場合、通常は `mue.mod` を作り直す必要はありません。

Gitを使用している場合は、MUEディレクトリで更新できます。

```bash
git pull
```

ZIP版を使用している場合は、古いMUEディレクトリの内容を新しいバージョンへ置き換えてください。

MUEが使用する `cymel` もMUE本体に含まれているため、MUEの更新と一緒に更新されます。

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

MUEを別の場所へ移動した場合や完全にアンインストールした場合、以前の

```text
mue_maya_scripts/_vendor/cymel/plugins
```

へのパスがMayaのTrusted Plugin Locationsに残る場合があります。

不要であれば、MayaのSecurity設定から削除してください。

## Development

MUEでは `cymel` を直接importせず、MUEのdependency wrapperを使用します。

```python
from mue_maya_scripts.dependencies import cymel as cm
```

サードパーティライブラリは

```text
mue_maya_scripts/_vendor
```

以下に配置します。

`dev.reload_package("mue_maya_scripts")` では、サードパーティライブラリ内部の状態を壊さないため `_vendor` 以下をreload対象から除外しています。

`cymel` のバージョンを更新した場合は、`THIRD_PARTY.md` に記載しているrevisionも更新してください。

## Third-party Software

MUEに含まれるサードパーティソフトウェアについては、以下を参照してください。

```text
THIRD_PARTY.md
THIRD_PARTY_LICENSES/
```

## License

MUE本体のライセンスについては `LICENSE` を参照してください。

サードパーティソフトウェアには、それぞれのライセンスが適用されます。