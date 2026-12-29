# MUE

English | [日本語](README.ja.md)

MUE is a rigging tool for Maya and Unreal Engine, designed for games.

It aims to reproduce the control behavior and deformation results of MUE rigs built in Maya within Unreal Engine, supporting animation production in both environments.

## Features

### Modular Control Rig

Build Control Rigs for existing skeletons by combining Rig Modules such as Spine, Arm, Leg, and Face.

Rather than assuming a fixed humanoid structure, MUE allows modules to be selected according to the character's structure.

### Postprocess

Drive auxiliary joints according to the character's pose using features such as Bend, Twist, and SDK to adjust deformation.

### Maya to Unreal Engine

Export rig information from MUE Control Rigs and Postprocess setups built in Maya, and automatically generate Postprocess rigs and simplified Control Rigs in Unreal Engine.

The generated Control Rigs support Backwards Solve.

When editing animation with Control Rig, deformations driven by the Postprocess setup configured in Maya are updated in real time.

### Independent Workflow

Control Rig and Postprocess can be used independently. MUE also supports Maya-only workflows.

## Development Status

On the Unreal Engine side, automatic Postprocess generation is implemented.

MUE currently generates simplified, primarily FK-based Control Rigs. Control features equivalent to those available in Maya are still in development.

## Requirements

### Maya

- OS: Windows (win64)
- Maya: 2023–2027
- Up Axis: Y-Up

Plugins for Maya 2023–2027 are included.

### Unreal Engine

- Unreal Engine: 5.5–5.9

Integration with Unreal Engine uses the included MUE_UE plugin.

### Skeleton

Existing skeletons must meet certain requirements.

See [Skeleton Requirements](docs/skeleton_requirements.md) for details.

## Installation, Updating, and Uninstallation

- [Maya Setup](docs/maya_setup.md)
- [Unreal Engine Setup](docs/unreal_setup.md)

If you use MUE in Maya only, Unreal Engine setup is not required.

## Development

- [Maya C++ Plugin Build](docs/maya_plugin_build.md)
- [MUE_UE Development and Synchronization](docs/unreal_sync.md)

### Testing

- pytest 8.4.x

## License

MUE is licensed under the MIT License.

See [LICENSE](LICENSE) for details.

Third-party software included in MUE is subject to its respective licenses.

- [Third-party software](THIRD_PARTY.md)
- [Third-party licenses](THIRD_PARTY_LICENSES/)

## References

The following resources were referenced in the design and implementation of MUE.

- **Rig hierarchy design**
  - [リガーのお仕事のお話｜『階層構造の設計について』語ってみる](https://tech-art.online/rig-spec-hierarchy/)
  - Referenced for rig hierarchy design principles, including the separation of the control rig and the output skeleton.
- **Vector rotation**
  - [【Maya】前後左右の動きに分解してスカートのリグを作ってみる](https://3d.crdg.jp/tech/archives/231)
  - Referenced for deriving forward/backward and left/right directions from rotation, and for decomposing rotation into vertical and horizontal bending.
- **Bend angle calculation (stereographic projection)**
  - [ryusas/maya_rotationDriver](https://github.com/ryusas/maya_rotationDriver)
  - Referenced for calculating the decomposed bend angles `bendV` and `bendH`.
