# Skeleton Requirements

English | [日本語](skeleton_requirements.ja.md)

MUE creates a rig skeleton based on the existing influence skeleton and builds the rig on top of it.

The influence skeleton must meet several requirements for the rig to be built correctly.

## Common Requirements

### Influences

Do not connect inputs from other nodes to the Translate / Rotate / Scale attributes of the influence skeleton.

### Segment Scale Compensate

We recommend enabling `Segment Scale Compensate` (SSC) on all joints in the influence skeleton.

However, we recommend disabling SSC on joints directly below the Skeleton Root so that global scale propagates correctly.

The rig can still be built with settings that differ from these recommendations, but scaling may produce unexpected results, including shear.

### Joint Naming

Joint names do not need to follow a specific naming convention.

To distinguish between the left and right sides, include one of the following Side Tokens in the joint name:

```text
l
L
r
R
left
Left
right
Right
```

Examples:

```text
Joint Name: Side Token
arm_L: L
L_arm: L
arm_left: left
armLeft: Left
arm_r_rig: r
arm_l_rig: l
```

A single node name cannot contain multiple Side Tokens.

Example:

```text
leftLeg_r: left, r
```

### Rotate / Scale

Set joint orientation using `Joint Orient`, not `Rotate`.

## Skeleton Root

The Skeleton Root must be a joint.

## Arm / LegFoot / LegRevFoot

### Primary Axis

Use the local X axis as the primary axis.

The local X axis of the Root Joint (shoulder) must point toward the Mid Joint (elbow) or directly away from it.

Likewise, the local X axis of the Mid Joint (elbow) must point toward the End Joint (hand) or directly away from it.

### Mid Joint Orientation

The Mid Joint's `Joint Orient X` must be 0.

`Joint Orient Y` and `Joint Orient Z` cannot both be nonzero.

Examples:

```text
Joint Orient X = 0
Joint Orient Y = 30
Joint Orient Z = 0
```

```text
Joint Orient X = 0
Joint Orient Y = 0
Joint Orient Z = -50
```
