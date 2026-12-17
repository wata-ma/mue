# MUE

MUEは、MayaとUnreal Engineを対象とした、ゲーム向けのリギングツールです。

Mayaでキャラクターのリグを構築し、その操作性と変形結果をUnreal Engine上でも再現することを目指しています。

## Features

### Modular Control Rig

既存のスケルトンに対して、Spine、Arm、Leg、FaceなどのRig Moduleを組み合わせ、Control Rigを構築できます。

固定された人型構造を前提とせず、キャラクターの構造に応じてモジュールを選択できます。

### Postprocess

Bend、Twist、SDKなどを利用して補助骨の駆動処理を構築し、スキンウェイトと組み合わせてキャラクターの変形を調整できます。

### Maya to Unreal Engine

Mayaで構築したMUEのControl RigとPostprocessのリグ情報をエクスポートし、Unreal Engine上で対応するリグを自動生成できます。

### Independent Workflow

Control RigとPostprocessは独立した機能として設計されており、用途に応じた個別利用や、Maya単体での利用を想定しています。

## Development Status

Unreal Engine側は、Postprocessのみ実装済みです。

Control Rigについては、現在、Mayaで構築したリグを簡易的なControl Rigに置き換えています。検証した範囲では、ジョイントの計算結果はMaya側と一致しています。Maya側と同等の操作機能は開発中です。

## Requirements

### Maya

- OS: Windows (win64)
- Maya: 2023–2027
- Up Axis: Y-Up

Maya 2023–2027用のプラグインを同梱しています。各バージョンでの動作検証を進めています。

### Unreal Engine

- Unreal Engine 5.5（開発・検証環境）

Unreal Engineとの連携には、同梱のMUE_UEプラグインを使用します。

### Skeleton

既存のスケルトンにはいくつかの要件があります。

詳しくは [Skeleton Requirements](docs/skeleton_requirements.md) を参照してください。

## Installation

### 1. ダウンロードする

任意のディレクトリに配置してください。

例: `D:\tools\mue`

可能であれば、配置するパスにはスペースを含めないことを推奨します。

### 2. Maya Moduleを登録する

ルートディレクトリにある `setup_mod_file.bat` を実行してください。

実行すると、`Documents\maya\modules\mue.mod` が作成されます。

実行後、Mayaを再起動してください。

### 3. Mayaプラグインをロードする

Mayaの **Plug-in Manager** を開き、以下のプラグインをロードしてください。

- `mue_maya_plugins.mll`
- `mayaMathNodes.mll`
- `rotationDriver.py`

必要に応じて **Auto load** を有効にしてください。

### 4. MUE Shelfを作成する

Mayaの **Script Editor** をPythonモードにして、以下を一度実行してください。

```python
import mue_maya_scripts.shelf as shelf
shelf.create()
```

MUE Shelfが作成され、MUEの各ツールへアクセスできるようになります。

> **Note:** MUEのシェルフツールを初めて使用する際などに、Untrusted Plugin Loading警告が表示される場合があります。
> **Location** がMUE内の `_vendor/cymel/plugins` であることを確認し、**Apply to all plugins in this location** にチェックを入れて **Allow** をクリックしてください。

## Updating

MUEを同じディレクトリで更新する場合、通常は `setup_mod_file.bat` を再実行する必要はありません。

MUEの配置場所を変更した場合や、対応するMayaバージョンが増えた場合は、再度実行してください。

## Uninstallation

以下のファイルを削除してください。

`Documents\maya\modules\mue.mod`

MayaからMUE Shelfを削除してください。

Mayaの **Preferences > Security > Plugins** で、以下のパスが **My trusted plugin locations** に登録されている場合は削除してください。

`<MUE>/maya/scripts/mue_maya_scripts/_vendor/cymel/plugins`

最後に、MUE本体のディレクトリを削除してください。

## Development

Unreal Engine側の開発とmueへの同期については、[MUE_UEの開発・同期手順](docs/unreal_sync.md)を参照してください。

## Third-party Software

MUEに含まれるサードパーティソフトウェアについては、以下を参照してください。

- [THIRD_PARTY.md](THIRD_PARTY.md)
- [THIRD_PARTY_LICENSES](THIRD_PARTY_LICENSES/)

## License

MUE is licensed under the MIT License.

See [LICENSE](LICENSE) for details。

## 参考資料

mue_maya_pluginsの実装にあたり、以下の資料を参考にしました。

- **ベクトルの回転処理**
  - [【Maya】前後左右の動きに分解してスカートのリグを作ってみる](https://3d.crdg.jp/tech/archives/231)
  - 回転から前後左右方向を取得する方法、および回転を縦曲げ、横曲げに分解する方法を参考にしました。
- **Bend角度の算出方法（ステレオ投影）**
  - [ryusas/maya_rotationDriver](https://github.com/ryusas/maya_rotationDriver)
  - 分解した曲げ回転 `bendV`、`bendH` の角度の算出方法を参考にしました。
