# MUE

[English](README.md) | 日本語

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

## Getting Started

導入、更新、アンインストールの手順については、以下を参照してください。

- [Maya Setup](docs/maya_setup.md)
- [Unreal Engine Setup](docs/unreal_setup.md)

Maya単体で利用する場合、Unreal Engine側のセットアップは不要です。

## Development

- [Maya C++ Plugin Build](maya/plugins/README.md)
- [MUE_UEの開発・同期手順](docs/unreal_sync.md)

## License

MUE is licensed under the MIT License.

See [LICENSE](LICENSE) for details.

Third-party software included in MUE is subject to its respective licenses.

- [Third-party software](THIRD_PARTY.md)
- [Third-party licenses](THIRD_PARTY_LICENSES/)

## 参考資料

mue_maya_pluginsの実装にあたり、以下の資料を参考にしました。

- **ベクトルの回転処理**
  - [【Maya】前後左右の動きに分解してスカートのリグを作ってみる](https://3d.crdg.jp/tech/archives/231)
  - 回転から前後左右方向を取得する方法、および回転を縦曲げ、横曲げに分解する方法を参考にしました。
- **Bend角度の算出方法（ステレオ投影）**
  - [ryusas/maya_rotationDriver](https://github.com/ryusas/maya_rotationDriver)
  - 分解した曲げ回転 `bendV`、`bendH` の角度の算出方法を参考にしました。
