# Maya C++ Plugin Build

English | [日本語](maya_plugin_build.ja.md)

## Requirements

- Windows (64-bit)
- CMake 3.15 or later
- Visual Studio with C++ development tools
- Maya (target version)

## Build

Run the following commands from the MUE repository root.

Example for Maya 2023:

```bat
cmake -S maya/plugins -B build/maya/2023 -DMAYA_VERSION=2023
cmake --build build/maya/2023 --config Release
```

The built plugin is output to:

```text
maya/plugins/plug-ins/2023/mue_maya_plugins.mll
```

Replace `2023` with the target Maya version as needed.

## Rebuild

After modifying C++ source files, run:

```bat
cmake --build build/maya/2023 --config Release
```

Run the configure command again when changing CMake settings or recreating the build directory.

## Custom Maya Installation Directory

By default, Maya is located at:

```text
C:/Program Files/Autodesk/Maya<version>
```

For a custom installation directory, specify `MAYA_LOCATION`.

Example for Maya 2026 installed on the D drive:

```bat
cmake -S maya/plugins -B build/maya/2026 -DMAYA_VERSION=2026 -DMAYA_LOCATION="D:\Program Files\Autodesk\Maya2026"
cmake --build build/maya/2026 --config Release
```

Use a separate build directory for each Maya version to avoid conflicts with cached CMake settings.
