# Maya C++ Plugin Build

Run the following commands from the MUE repository root.

## Maya 2023

```bat
cmake -S maya/plugins -B build/maya/2023 -DMAYA_VERSION=2023
cmake --build build/maya/2023 --config Release
```

The built plugin is output to:

```text
maya/plugins/plug-ins/2023/mue_maya_plugins.mll
```

For normal C++ source changes, only the build command is required:

```bat
cmake --build build/maya/2023 --config Release
```

Run the configure command again when changing CMake settings or recreating the build directory.

## 参考資料

MUEのC++プラグインの実装にあたり、以下の資料を参考にしました。

- **ベクトルの回転処理**
  - [【Maya】前後左右の動きに分解してスカートのリグを作ってみる](https://3d.crdg.jp/tech/archives/231)
  - 回転から前後左右方向を取得する方法、および回転を縦曲げ、横曲げに分解する方法を参考にしました。
- **Bend角度の算出方法（ステレオ投影）**
  - [ryusas/maya_rotationDriver](https://github.com/ryusas/maya_rotationDriver)
  - 分解した曲げ回転 `bendV`、`bendH` の角度の算出方法を参考にしました。

MUEに同梱するサードパーティソフトウェアとそのライセンスについては、[THIRD_PARTY.md](../../THIRD_PARTY.md) を参照してください。