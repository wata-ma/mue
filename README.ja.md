# MUE

[English](README.md) | 日本語

MUEは、MayaとUnreal Engineを対象とした、ゲーム向けのリギングツールです。

Mayaで構築したリグの操作性と変形結果をUnreal Engine上でも再現し、両環境におけるアニメーション制作の支援を目指しています。

## Features

### Modular Control Rig

既存のスケルトンに対して、Spine、Arm、Leg、FaceなどのRig Moduleを組み合わせ、Control Rigを構築できます。

固定された人型構造を前提とせず、キャラクターの構造に応じてモジュールを選択できます。

### Postprocess

Bend、Twist、SDKなどの機能で、キャラクターの姿勢に応じて補助骨を駆動し、デフォームを調整できます。

### Maya to Unreal Engine

Mayaで構築したMUEのControl RigとPostprocessのリグ情報をエクスポートし、Unreal Engine上でPostprocessリグと簡易的なControl Rigを自動生成できます。

生成されたControl RigはBackwards Solveに対応しています。

Control Rigでアニメーションを編集する際にも、Mayaで設定したPostprocessによる変形がリアルタイムに反映されます。

### Independent Workflow

Control RigとPostprocessはそれぞれ独立して利用できます。また、Maya単体での利用にも対応しています。

## Development Status

Unreal Engine側では、Postprocessの自動生成に対応しています。

Control Rigについては、現在、FKを主体とした簡易的なリグを生成しています。Maya側と同等の操作機能は開発中です。

## Requirements

### Maya

- OS: Windows (win64)
- Maya: 2023–2027
- Up Axis: Y-Up

Maya 2023–2027用のプラグインを同梱しています。

### Unreal Engine

- Unreal Engine: 5.5–5.9

Unreal Engineとの連携には、同梱のMUE_UEプラグインを使用します。

### Skeleton

既存のスケルトンにはいくつかの要件があります。

詳しくは [Skeleton Requirements](docs/skeleton_requirements.ja.md) を参照してください。

## Installation, Updating, and Uninstallation

- [Maya Setup](docs/maya_setup.ja.md)
- [Unreal Engine Setup](docs/unreal_setup.ja.md)

Maya単体で利用する場合、Unreal Engine側のセットアップは不要です。

## Development

- [Maya C++ Plugin Build](docs/maya_plugin_build.ja.md)
- [MUE_UEの開発・同期手順](docs/unreal_sync.ja.md)

### Testing

- pytest 8.4.x

## License

MUEはMITライセンスのもとで公開されています。

詳しくは [LICENSE](LICENSE) を参照してください。

MUEに同梱されているサードパーティソフトウェアには、それぞれのライセンスが適用されます。

- [サードパーティソフトウェア](THIRD_PARTY.md)
- [サードパーティライセンス](THIRD_PARTY_LICENSES/)

## 参考資料

MUEの設計および実装にあたり、以下の資料を参考にしました。

- **リグの階層構造**
  - [リガーのお仕事のお話｜『階層構造の設計について』語ってみる](https://tech-art.online/rig-spec-hierarchy/)
  - Control Rigと出力用スケルトンの分離をはじめとする、リグの階層構造の設計思想を参考にしました。
- **ベクトルの回転処理**
  - [【Maya】前後左右の動きに分解してスカートのリグを作ってみる](https://3d.crdg.jp/tech/archives/231)
  - 回転から前後左右方向を取得する方法、および回転を縦曲げ、横曲げに分解する方法を参考にしました。
- **Bend角度の算出方法（ステレオ投影）**
  - [ryusas/maya_rotationDriver](https://github.com/ryusas/maya_rotationDriver)
  - 分解した曲げ回転 `bendV`、`bendH` の角度の算出方法を参考にしました。
