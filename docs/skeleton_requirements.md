# Skeleton Requirements

MUEは、既存のインフルエンススケルトンを基にリグスケルトンを構築し、その上にリグを組み立てます。

リグを正しく構築するために、インフルエンススケルトンにはいくつかの要件があります。

## Common Requirements

### インフルエンス

インフルエンススケルトンのTranslate / Rotate / Scaleには、他ノードからの入力を接続しないでください。

Control Rig Moduleを適用するジョイントは、`Segment Scale Compensate` をOnにしてください。

ただし、Skeleton Rootの直下にあるJointはOffを推奨します。
Onの場合でもリグを構築できますが、全体スケールが正しく機能しない可能性があります。

Control Rig Moduleを適用しないJointには、SSCの制限はありません。

### Joint Naming

Joint名を特定の命名規則へ変更する必要はありません。

左右を区別したい場合は、次のSide TokenをJoint名に含めてください。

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

例

```text
Joint Name: Side Token
arm_L: L
L_arm: L
arm_left: left
armLeft: Left
arm_r_rig: r
arm_l_rig: l
```

一つのノード名に複数のSide Tokenを含めることはできません。

例

```text
leftLeg_r: left, r
```

### Rotate / Scale

Skeleton Root、Control Rig Moduleを適用するJoint、およびそれらのJointからSkeleton Rootまでのすべての祖先ノードは、ローカルのRotateが0、Scaleが1である必要があります。

Jointの向きは、`Rotate` ではなく `Joint Orient` で設定してください。

## Skeleton Root

Skeleton Rootはジョイントである必要があります。

## Arm / LegFoot / LegRevFoot

### Primary Axis

Primary AxisにはローカルX軸を使用してください。

Root Joint(肩)のローカルX軸はMid Joint(肘)の方向、またはその真逆を向いている必要があります。

Mid JointのローカルX軸もEnd Joint(手)の方向、またはその真逆を向いている必要があります。

### Mid Joint Orientation

Mid Jointの `Joint Orient X` は0である必要があります。

また、`Joint Orient Y` と `Joint Orient Z` を同時に使用することはできません。

例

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

## LegRevFoot

### Ball Joint

- `jointOrientX` は90度単位である必要があります。
- `jointOrientY` と `jointOrientZ` は、少なくとも一方が0である必要があります。
- Ball Joint は縦方向に曲がっていてもよいが、横方向に曲がっていてはなりません。
