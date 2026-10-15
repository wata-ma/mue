# Skeleton Requirements

MUEは既存のInfluence Skeletonを基にRig Skeletonを構築します。

専用のスケルトンへ作り直す必要はありませんが、正しくリグを構築するためにいくつかの要件があります。

## Common Requirements

### Rotate

Influence Skeletonの各ノードは、ローカルのRotateが0である必要があります。

```text
Rotate X = 0
Rotate Y = 0
Rotate Z = 0
```

ジョイントの向きは、可能な限り `Rotate` ではなく `Joint Orient` で設定してください。

### Scale

Influence Skeletonの各ノードは、ローカルのScaleが1である必要があります。

```text
Scale X = 1
Scale Y = 1
Scale Z = 1
```

MUE内部では微小な数値誤差を許容しています。

## Skeleton Root

Skeleton Rootには、JointまたはTransformを使用できます。

Skeleton RootがJointの場合、その直下にあるJointの

```text
Segment Scale Compensate
```

をOffにしてください。

これはRoot Controlからスケルトン全体を正しくスケールするために必要です。

Skeleton RootがTransformの場合、この制限はありません。

## Limb Modules

以下のRig Moduleでは、共通のTwo Bone構造を使用します。

- Arm
- LegFoot
- LegRevFoot

Two Boneを構成するJointを、ここでは次のように表します。

```text
Root
  |
 Mid
  |
 End
```

### Primary Axis

現在のMUEでは、JointのPrimary AxisとしてローカルX軸を使用します。

RootのローカルX軸はMidの方向、またはその真逆を向いている必要があります。

同様に、MidのローカルX軸はEndの方向、またはその真逆を向いている必要があります。

```text
+X
-X
```

Y軸またはZ軸をPrimary AxisとするTwo Bone構造には対応していません。

### Joint Translation

MidとEndは、親JointからローカルX軸方向へ配置されている必要があります。

そのため、MidとEndでは次の値が0である必要があります。

```text
Translate Y = 0
Translate Z = 0
```

### Mid Joint Orientation

Mid Jointは、ローカルY軸またはZ軸のどちらか一軸で曲がるようにOrientされている必要があります。

Mid JointにPrimary Axis方向のtwistを含めないでください。

```text
Joint Orient X = 0
```

例えば、肘や膝は一つの軸を中心として曲がる構造を想定しています。

MidのSecondary Axisが90度単位で揃っている必要があります。

## LegFoot

LegFootでは、次のJointを使用します。

```text
Root
Mid
End
Ball
```

Root、Mid、Endには前述の [Two Bone Modules](#two-bone-modules) の要件が適用されます。

## LegRevFoot

LegRevFootでは、次のJointを使用します。

```text
Root
Mid
End
Ball
Toe
Heel
```

Root、Mid、Endには前述の [Two Bone Modules](#two-bone-modules) の要件が適用されます。

さらに、Ball JointのローカルX / Y / Z軸のいずれかがWorld Y軸と平行である必要があります。

正方向・負方向のどちらでも使用できます。

```text
Local X / Y / Z
      ||
World Y
```

## Joint Naming

MUEではJoint名を特定の命名規則へ変更する必要はありません。

ただし、左右を自動判定する機能では、次のSide Tokenを認識します。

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

例えば、次のような名前を使用できます。

```text
upperarm_L
L_upperarm
upperarm_left
upperarmLeft
```

Side Tokenは必須ではありません。

Side Tokenが見つからない場合、左右を持たない通常のRig Moduleとして扱われます。

ただし、一つのノード名から複数のSide Tokenが検出される名前は使用できません。