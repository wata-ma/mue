# Unreal Engine Setup

English | [日本語](unreal_setup.ja.md)

## Installation

### 1. Place MUE_UE

Close Unreal Editor.

Place the `unreal/MUE_UE` folder included with MUE in either of the following locations:

- `<UE>/Engine/Plugins/`
- `<Project>/Plugins/`

Example:

```text
Engine/
└── Plugins/
    └── MUE_UE/
        ├── MUE_UE.uplugin
        └── Content/
```

### 2. Enable the Plugins

Start Unreal Editor and enable **MUE FOR UE** under **Edit > Plugins**.

Enable Control Rig and Python Editor Script Plugin.

Restart Unreal Editor as needed.

### 3. Open the MUE Importer

In the Content Browser, right-click a Skeletal Mesh and select the following menu item:

**MUE > Import Rig...**

Verify that the MUE Importer opens.

## Updating

1. Close Unreal Editor.
2. Replace the installed `MUE_UE` folder with the new version.
3. Start Unreal Editor.

We recommend using the Maya-side MUE and Unreal Engine-side MUE_UE included in the same release.

## Uninstallation

1. Disable **MUE FOR UE** under **Edit > Plugins**.
2. Close Unreal Editor.
3. Delete the `MUE_UE` folder installed in the Engine or Project Plugins directory.
