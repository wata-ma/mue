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

ジョイントの向きは、`Rotate` ではなく `Joint Orient` で設定してください。

### Scale

Influence Skeletonの各ノードは、Scaleが1である必要があります。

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

Y軸またはZ軸をPrimary AxisとするTwo Bone構造には対応していません。

### Joint Translation

MidとEndは、親JointからローカルX軸方向へ配置されている必要があります。

そのため、MidとEndでは次の値が0である必要があります。

```text
Translate Y = 0
Translate Z = 0
```

### Mid Joint Orientation

Mid JointにPrimary Axis方向のtwistを含めないでください。

```text
Joint Orient X = 0
```

Mid Jointは一軸回転のみを想定しています。

例

```text
Joint Orient Y = 30
Joint Orient Z = 0
```

```text
Joint Orient Y = 0
Joint Orient Z = -50
```

## LegFoot

LegFootでは、次のJointを使用します。

```text
Root
Mid
End
Ball
```

Root、Mid、Endには前述の [Limb Modules](#limb-modules) の要件が適用されます。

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

Toe、Heelはリバースフットコントローラの位置合わせのために使われるノードなので、Transformでも問題ありません。

Root、Mid、Endには前述の [Two Bone Modules](#two-bone-modules) の要件が適用されます。

Ball JointのローカルX / Y / Z軸のいずれかがWorld Y軸と平行である必要があります。

正方向・負方向のどちらでも使用できます。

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

例

```text
ノード名: Side Token
upperarm_L: L
L_upperarm: L
upperarm_left: left
upperarmLeft: Left
upperarm_r_rig: r
upperarm_l_rig: l
```

Side Tokenは必須ではありません。

Side Tokenが見つからない場合、左右を持たない通常のRig Moduleとして扱われます。

ただし、一つのノード名から複数のSide Tokenが検出される名前は使用できません。

```text
leftLeg_r: left, r
```