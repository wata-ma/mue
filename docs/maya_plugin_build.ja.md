# Maya C++ Plugin Build

[English](maya_plugin_build.md) | 日本語

## Requirements

- Windows (64-bit)
- CMake 3.15以降
- Visual Studio（C++開発ツールを含む）
- Maya（ビルド対象のバージョン）

## Build

MUEリポジトリのルートディレクトリで以下のコマンドを実行してください。

Maya 2023の場合:

```bat
cmake -S maya/plugins -B build/maya/2023 -DMAYA_VERSION=2023
cmake --build build/maya/2023 --config Release
```

ビルドされたプラグインは以下に出力されます。

```text
maya/plugins/plug-ins/2023/mue_maya_plugins.mll
```

必要に応じて `2023` をビルド対象のMayaバージョンに置き換えてください。

## Rebuild

C++のソースファイルを変更した後は、以下を実行してください。

```bat
cmake --build build/maya/2023 --config Release
```

CMakeの設定を変更した場合やビルドディレクトリを作り直す場合は、構成コマンドを再実行してください。

## Custom Maya Installation Directory

Mayaのデフォルトのインストール先は以下のとおりです。

```text
C:/Program Files/Autodesk/Maya<version>
```

異なるディレクトリにインストールしている場合は、`MAYA_LOCATION` を指定してください。

Maya 2026をDドライブにインストールしている場合の例:

```bat
cmake -S maya/plugins -B build/maya/2026 -DMAYA_VERSION=2026 -DMAYA_LOCATION="D:\Program Files\Autodesk\Maya2026"
cmake --build build/maya/2026 --config Release
```

キャッシュされたCMakeの設定が競合しないよう、Mayaバージョンごとに異なるビルドディレクトリを使用してください。
