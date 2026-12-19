# Unreal Engine Setup

[English](unreal_setup.md) | 日本語

## Installation

### 1. MUE_UEを配置する

Unreal Editorを終了してください。

MUEに同梱されている `unreal/MUE_UE` フォルダを、以下のいずれかに配置してください。

- `<UE>/Engine/Plugins/`
- `<Project>/Plugins/`

配置例:

```text
Engine/
└── Plugins/
    └── MUE_UE/
        ├── MUE_UE.uplugin
        └── Content/
```

### 2. プラグインを有効にする

Unreal Editorを起動し、**Edit > Plugins** から **MUE FOR UE** を有効にしてください。

Control RigおよびPython Editor Script Pluginを有効にしてください。

必要に応じてUnreal Editorを再起動してください。

### 3. MUE Importerを起動する

Content BrowserでSkeletal Meshを右クリックし、以下のメニューを選択してください。

**MUE > Import Rig...**

MUE Importerが起動することを確認してください。

## Updating

1. Unreal Editorを終了してください。
2. 配置済みの `MUE_UE` フォルダを新しいバージョンに入れ替えてください。
3. Unreal Editorを起動してください。

Maya側のMUEとUnreal Engine側のMUE_UEは、同じリリースに含まれるものを使用することを推奨します。

## Uninstallation

1. **Edit > Plugins** から **MUE FOR UE** を無効にしてください。
2. Unreal Editorを終了してください。
3. EngineまたはProjectのPluginsディレクトリに配置した `MUE_UE` フォルダを削除してください。
