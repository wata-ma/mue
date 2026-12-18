# MUE

English | [日本語](README.ja.md)

MUE is a rigging tool for Maya and Unreal Engine, designed for games.

It aims to reproduce the usability and deformation results of character rigs built in Maya within Unreal Engine.

## Features

### Modular Control Rig

Build Control Rigs for existing skeletons by combining Rig Modules such as Spine, Arm, Leg, and Face.

Rather than assuming a fixed humanoid structure, MUE allows modules to be selected according to the character's structure.

### Postprocess

Build auxiliary joint drivers using Bend, Twist, SDK, and other mechanisms, and combine them with skin weights to adjust character deformation.

### Maya to Unreal Engine

Export rig information from MUE Control Rigs and Postprocess setups built in Maya, and automatically generate corresponding rigs in Unreal Engine.

### Independent Workflow

Control Rig and Postprocess are designed as independent features, intended to be used separately as needed or within a Maya-only workflow.

## Development Status

On the Unreal Engine side, only Postprocess is fully implemented.

For Control Rig, MUE currently replaces rigs built in Maya with simplified Control Rigs. Within the scope of validation, the joint calculation results match those in Maya. Control features equivalent to those available in Maya are still in development.

## Requirements

### Maya

- OS: Windows (win64)
- Maya: 2023–2027
- Up Axis: Y-Up

Plugins for Maya 2023–2027 are included. Validation across these versions is ongoing.

### Unreal Engine

- Unreal Engine 5.5 (development and validation environment)

Integration with Unreal Engine uses the included MUE_UE plugin.

### Skeleton

Existing skeletons must meet certain requirements.

See [Skeleton Requirements](docs/skeleton_requirements.md) for details.

## Getting Started

For installation, updating, and uninstallation instructions, see:

- [Maya Setup](docs/maya_setup.md)
- [Unreal Engine Setup](docs/unreal_setup.md)

If you use MUE in Maya only, Unreal Engine setup is not required.

## Development

- [Maya C++ Plugin Build](maya/plugins/README.md)
- [MUE_UE Development and Synchronization](docs/unreal_sync.md)

## License

MUE is licensed under the MIT License.

See [LICENSE](LICENSE) for details.

Third-party software included in MUE is subject to its respective licenses.

- [Third-party software](THIRD_PARTY.md)
- [Third-party licenses](THIRD_PARTY_LICENSES/)

## References

The following resources were referenced in the implementation of mue_maya_plugins.

- **Vector rotation**
  - [【Maya】前後左右の動きに分解してスカートのリグを作ってみる](https://3d.crdg.jp/tech/archives/231)
  - Referenced for deriving forward/backward and left/right directions from rotation, and for decomposing rotation into vertical and horizontal bending.
- **Bend angle calculation (stereographic projection)**
  - [ryusas/maya_rotationDriver](https://github.com/ryusas/maya_rotationDriver)
  - Referenced for calculating the decomposed bend angles `bendV` and `bendH`.
