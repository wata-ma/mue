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

## Custom Maya installation directory

For Maya installed outside the default Autodesk directory, specify `MAYA_LOCATION` when configuring. For example, for Maya 2026 on the D drive:

```bat
cmake -S maya/plugins -B build/maya/2026 -DMAYA_VERSION=2026 -DMAYA_LOCATION="D:\Program Files\Autodesk\Maya2026"
cmake --build build/maya/2026 --config Release
```

Use a separate build directory for each Maya version because CMake caches `MAYA_LOCATION`. To change the installation path in an existing build directory, configure it again with the new `-DMAYA_LOCATION` value.
