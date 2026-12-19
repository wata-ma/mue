# Maya Setup

English | [日本語](maya_setup.ja.md)

## Installation

### 1. Place MUE

Place the downloaded MUE package in a directory of your choice.

Example: `D:\tools\mue`

If possible, use a path that does not contain spaces.

### 2. Register the Maya Module

Make sure the `Documents\maya\modules` directory exists. If it does not, create it manually.

Run `setup_mod_file.bat` in the MUE root directory.

The script creates `mue.mod` in the `modules` directory.

If you have changed Maya's module search path, move the generated `mue.mod` to the module directory used by Maya as needed.

After running the script, start or restart Maya.

### 3. Load the Maya Plugins

Open Maya's **Plug-in Manager** and load the following plugins:

- `mue_maya_plugins.mll`
- `mayaMathNodes.mll`
- `rotationDriver.py`

Enable **Auto load** as needed.

### 4. Create the MUE Shelf

In Maya's **Script Editor**, switch to Python mode and run the following:

```python
import mue_maya_scripts.shelf as shelf
shelf.create()
```

The MUE Shelf will be created, giving you access to MUE's tools.

> **Note:** An Untrusted Plugin Loading warning may appear, for example, when you use an MUE tool for the first time.
>
> Verify that **Location** points to `maya/scripts/mue_maya_scripts/_vendor/cymel/plugins` within MUE, check **Apply to all plugins in this location**, and click **Allow**.

## Updating

1. Close Maya.
2. Replace the MUE package with the new version.
3. If MUE's location or the supported Maya versions have changed, run `setup_mod_file.bat` again.
4. Start Maya.
5. If the Shelf layout or MUE's location has changed, run `shelf.create()` as described in Installation.

## Uninstallation

1. In the Plug-in Manager, turn off **Auto load** for the plugins for which you enabled it during Installation.
2. Delete the MUE Shelf.
3. If the following path is listed under **My trusted plugin locations** in **Preferences > Security > Plugins**, remove it.

   `<MUE>/maya/scripts/mue_maya_scripts/_vendor/cymel/plugins`

4. Close Maya.
5. Delete `Documents\maya\modules\mue.mod`. If you moved it to a different module directory, delete it from its actual location.
6. Delete the MUE directory.
