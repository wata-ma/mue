#include <cmath>

#include <maya/MTypeId.h>
#include <maya/MPlug.h>
#include <maya/MDataBlock.h>
#include <maya/MDataHandle.h>
#include <maya/MFnEnumAttribute.h>
#include <maya/MFnUnitAttribute.h>
#include <maya/MFnNumericAttribute.h>
#include <maya/MAngle.h>
#include <maya/MEulerRotation.h>
#include <maya/MQuaternion.h>
#include <maya/MVector.h>

#include "halfBend.h"


MObject HalfBend::rotate;
MObject HalfBend::rotateX;
MObject HalfBend::rotateY;
MObject HalfBend::rotateZ;

MObject HalfBend::twistAxis;
MObject HalfBend::twist;
MObject HalfBend::weight;

MObject HalfBend::outRotate;
MObject HalfBend::outRotateX;
MObject HalfBend::outRotateY;
MObject HalfBend::outRotateZ;


void* HalfBend::creator()
{
    return new HalfBend();
}


MStatus HalfBend::initialize()
{
    MFnUnitAttribute unitAttr;
    MFnNumericAttribute numericAttr;
    MFnEnumAttribute enumAttr;

    // --------------------------------------------------
    // Input Rotate
    // --------------------------------------------------

    rotateX = unitAttr.create(
        "rotateX", "rx",
        MFnUnitAttribute::kAngle, 0.0
    );

    rotateY = unitAttr.create(
        "rotateY", "ry",
        MFnUnitAttribute::kAngle, 0.0
    );

    rotateZ = unitAttr.create(
        "rotateZ", "rz",
        MFnUnitAttribute::kAngle, 0.0
    );

    rotate = numericAttr.create(
        "rotate", "r",
        rotateX, rotateY, rotateZ
    );

    // --------------------------------------------------
    // Twist Axis
    // --------------------------------------------------

    twistAxis = enumAttr.create(
        "twistAxis", "ta", 0
    );

    enumAttr.addField("X", 0);
    enumAttr.addField("Y", 1);
    enumAttr.addField("Z", 2);

    // --------------------------------------------------
    // Twist
    // --------------------------------------------------

    twist = numericAttr.create(
        "twist", "tw",
        MFnNumericData::kBoolean, false
    );

    // --------------------------------------------------
    // Weight
    // --------------------------------------------------

    weight = numericAttr.create(
        "weight", "w",
        MFnNumericData::kDouble, 0.5
    );

    numericAttr.setMin(0.0);
    numericAttr.setMax(1.0);
    numericAttr.setKeyable(true);

    // --------------------------------------------------
    // Output Rotate
    // --------------------------------------------------

    outRotateX = unitAttr.create(
        "outRotateX", "orx",
        MFnUnitAttribute::kAngle, 0.0
    );

    unitAttr.setWritable(false);
    unitAttr.setStorable(false);

    outRotateY = unitAttr.create(
        "outRotateY", "ory",
        MFnUnitAttribute::kAngle, 0.0
    );

    unitAttr.setWritable(false);
    unitAttr.setStorable(false);

    outRotateZ = unitAttr.create(
        "outRotateZ", "orz",
        MFnUnitAttribute::kAngle, 0.0
    );

    unitAttr.setWritable(false);
    unitAttr.setStorable(false);

    outRotate = numericAttr.create(
        "outRotate", "or",
        outRotateX, outRotateY, outRotateZ
    );

    numericAttr.setWritable(false);
    numericAttr.setStorable(false);

    // --------------------------------------------------
    // Add Attributes
    // --------------------------------------------------

    const MObject attributes[] = {
        rotate,
        twistAxis,
        twist,
        weight,
        outRotate
    };

    for (const MObject& attr : attributes)
    {
        MStatus status = addAttribute(attr);

        if (!status)
            return status;
    }

    // --------------------------------------------------
    // Attribute Affects
    // --------------------------------------------------

    const MObject inputs[] = {
        rotate,
        rotateX,
        rotateY,
        rotateZ,
        twistAxis,
        twist,
        weight
    };

    const MObject outputs[] = {
        outRotate,
        outRotateX,
        outRotateY,
        outRotateZ
    };

    for (const MObject& input : inputs)
    {
        for (const MObject& output : outputs)
        {
            MStatus status = attributeAffects(
                input, output
            );

            if (!status)
                return status;
        }
    }

    return MS::kSuccess;
}


MStatus HalfBend::compute(
    const MPlug& plug,
    MDataBlock& data
)
{
    if (
        plug != outRotate &&
        plug != outRotateX &&
        plug != outRotateY &&
        plug != outRotateZ
    )
    {
        return MS::kUnknownParameter;
    }

    // --------------------------------------------------
    // Input
    // --------------------------------------------------

    const double rx = data.inputValue(
        rotateX
    ).asAngle().asRadians();

    const double ry = data.inputValue(
        rotateY
    ).asAngle().asRadians();

    const double rz = data.inputValue(
        rotateZ
    ).asAngle().asRadians();

    const short axis = data.inputValue(
        twistAxis
    ).asShort();

    const bool useTwist = data.inputValue(
        twist
    ).asBool();

    const double blendWeight = data.inputValue(
        weight
    ).asDouble();

    // --------------------------------------------------
    // Euler to Quaternion
    // --------------------------------------------------

    const MEulerRotation euler(
        rx, ry, rz, MEulerRotation::kXYZ
    );

    MQuaternion q = euler.asQuaternion();
    q.normalizeIt();

    // --------------------------------------------------
    // Twist Axis
    // --------------------------------------------------

    MVector direction;

    switch (axis)
    {
        case 1:
            direction = MVector(0.0, 1.0, 0.0);
            break;

        case 2:
            direction = MVector(0.0, 0.0, 1.0);
            break;

        default:
            direction = MVector(1.0, 0.0, 0.0);
            break;
    }

    // --------------------------------------------------
    // Extract Twist
    // --------------------------------------------------

    const MVector qVector(q.x, q.y, q.z);

    const double projection = qVector * direction;

    const MVector twistVector = direction * projection;

    const double length = std::hypot(
        projection, q.w
    );

    MQuaternion qTwist = MQuaternion::identity;

    // Swingが180度の場合、Twistを一意に決定できない。
    // 特異点ではIdentityを使用する。
    if (length > 1e-10)
    {
        qTwist = MQuaternion(
            twistVector.x / length,
            twistVector.y / length,
            twistVector.z / length,
            q.w / length
        );
    }

    // --------------------------------------------------
    // Extract Swing
    //
    // Maya:
    // q = qTwist * qSwing
    // --------------------------------------------------

    MQuaternion qSwing =
        qTwist.inverse() * q;

    qSwing.normalizeIt();

    // --------------------------------------------------
    // Blend Swing
    // --------------------------------------------------

    MQuaternion qBlendedSwing = slerp(
        MQuaternion::identity,
        qSwing,
        blendWeight
    );

    // --------------------------------------------------
    // Compose Rotation
    // --------------------------------------------------

    MQuaternion qResult;

    if (useTwist)
    {
        qResult = qTwist * qBlendedSwing;
    }
    else
    {
        qResult = qBlendedSwing;
    }

    qResult.normalizeIt();

    // --------------------------------------------------
    // Quaternion to Euler
    // --------------------------------------------------

    const MEulerRotation result =
        qResult.asEulerRotation();

    // --------------------------------------------------
    // Output
    // --------------------------------------------------

    MDataHandle outHandle = data.outputValue(
        outRotate
    );

    outHandle.child(outRotateX).setMAngle(
        MAngle(result.x, MAngle::kRadians)
    );

    outHandle.child(outRotateY).setMAngle(
        MAngle(result.y, MAngle::kRadians)
    );

    outHandle.child(outRotateZ).setMAngle(
        MAngle(result.z, MAngle::kRadians)
    );

    outHandle.setClean();
    data.setClean(plug);

    return MS::kSuccess;
}
