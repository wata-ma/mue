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
