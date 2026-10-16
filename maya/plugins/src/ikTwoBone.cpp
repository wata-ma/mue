#define _USE_MATH_DEFINES

#include <algorithm>
#include <cmath>

#include <maya/MFnUnitAttribute.h>
#include <maya/MAngle.h>
#include <maya/MVector.h>
#include <maya/MQuaternion.h>
#include <maya/MMatrix.h>
#include <maya/MTransformationMatrix.h>
#include <maya/MEulerRotation.h>
#include <maya/MFnEnumAttribute.h>

#include "ikTwoBone.h"


namespace
{

constexpr double EPSILON = 1e-8;


MVector getPrimaryAxisVector(short primaryAxisValue)
{
    if (primaryAxisValue == 0) {
        return MVector(1.0, 0.0, 0.0);
    }

    if (primaryAxisValue == 1) {
        return MVector(-1.0, 0.0, 0.0);
    }

    return MVector::zero;
}


MVector getSecondaryAxisVector(short secondaryAxisValue)
{
    if (secondaryAxisValue == 0) {
        return MVector(0.0, 1.0, 0.0);
    }

    if (secondaryAxisValue == 1) {
        return MVector(0.0, -1.0, 0.0);
    }

    if (secondaryAxisValue == 2) {
        return MVector(0.0, 0.0, 1.0);
    }

    if (secondaryAxisValue == 3) {
        return MVector(0.0, 0.0, -1.0);
    }

    return MVector::zero;
}


double clampCosine(double value)
{
    return std::max(-1.0, std::min(1.0, value));
}

} // namespace


// input
MObject IkTwoBone::translateRoot;
MObject IkTwoBone::translateEff;
MObject IkTwoBone::translatePv;
MObject IkTwoBone::lenUp;
MObject IkTwoBone::lenLow;

MObject IkTwoBone::primaryAxis;
MObject IkTwoBone::secondaryAxis;

// output
MObject IkTwoBone::rotateRoot;
MObject IkTwoBone::rotateRootX;
MObject IkTwoBone::rotateRootY;
MObject IkTwoBone::rotateRootZ;

MObject IkTwoBone::rotateLow;
MObject IkTwoBone::rotateLowX;
MObject IkTwoBone::rotateLowY;
MObject IkTwoBone::rotateLowZ;


IkTwoBone::IkTwoBone() {}
IkTwoBone::~IkTwoBone() {}


void* IkTwoBone::creator()
{
    return new IkTwoBone();
}


MStatus IkTwoBone::initialize()
{
    // -------------------------------------------------------------------------
    // Create attributes
    // -------------------------------------------------------------------------
    {
        MFnNumericAttribute nAttr;

        translateRoot = nAttr.create(
            "translateRoot",
            "tup",
            MFnNumericData::k3Double
        );
        nAttr.setWritable(true);
        nAttr.setReadable(true);
        nAttr.setStorable(true);

        translateEff = nAttr.create(
            "translateEff",
            "teff",
            MFnNumericData::k3Double
        );
        nAttr.setWritable(true);
        nAttr.setReadable(true);
        nAttr.setStorable(true);

        translatePv = nAttr.create(
            "translatePv",
            "tpv",
            MFnNumericData::k3Double
        );
        nAttr.setWritable(true);
        nAttr.setReadable(true);
        nAttr.setStorable(true);

        lenUp = nAttr.create(
            "lengthUp",
            "lenup",
            MFnNumericData::kDouble,
            1.0
        );
        nAttr.setWritable(true);
        nAttr.setReadable(true);
        nAttr.setStorable(true);

        lenLow = nAttr.create(
            "lengthLow",
            "lenlow",
            MFnNumericData::kDouble,
            1.0
        );
        nAttr.setWritable(true);
        nAttr.setReadable(true);
        nAttr.setStorable(true);


        MFnEnumAttribute primaryAttr;

        primaryAxis = primaryAttr.create(
            "primaryAxis",
            "pa"
        );
        primaryAttr.setWritable(true);
        primaryAttr.setReadable(true);
        primaryAttr.setStorable(true);
        primaryAttr.addField("+ X", 0);
        primaryAttr.addField("- X", 1);


        MFnEnumAttribute secondaryAttr;

        secondaryAxis = secondaryAttr.create(
            "secondaryAxis",
            "sa"
        );
        secondaryAttr.setWritable(true);
        secondaryAttr.setReadable(true);
        secondaryAttr.setStorable(true);
        secondaryAttr.addField("+ Y", 0);
        secondaryAttr.addField("- Y", 1);
        secondaryAttr.addField("+ Z", 2);
        secondaryAttr.addField("- Z", 3);


        // ---------------------------------------------------------------------
        // Output
        // ---------------------------------------------------------------------

        MFnUnitAttribute rotRootAttr;

        rotateRootX = rotRootAttr.create(
            "rotateRootX",
            "rrootx",
            MFnUnitAttribute::kAngle,
            0.0
        );

        rotateRootY = rotRootAttr.create(
            "rotateRootY",
            "rrooty",
            MFnUnitAttribute::kAngle,
            0.0
        );

        rotateRootZ = rotRootAttr.create(
            "rotateRootZ",
            "rrootz",
            MFnUnitAttribute::kAngle,
            0.0
        );

        MFnNumericAttribute rotRootParentAttr;

        rotateRoot = rotRootParentAttr.create(
            "rotateRoot",
            "rroot",
            rotateRootX,
            rotateRootY,
            rotateRootZ
        );
        rotRootParentAttr.setWritable(false);
        rotRootParentAttr.setStorable(false);


        MFnUnitAttribute rotLowAttr;

        rotateLowX = rotLowAttr.create(
            "rotateMidX",
            "rmidx",
            MFnUnitAttribute::kAngle,
            0.0
        );

        rotateLowY = rotLowAttr.create(
            "rotateMidY",
            "rmidy",
            MFnUnitAttribute::kAngle,
            0.0
        );

        rotateLowZ = rotLowAttr.create(
            "rotateMidZ",
            "rmidz",
            MFnUnitAttribute::kAngle,
            0.0
        );

        MFnNumericAttribute rotLowParentAttr;

        rotateLow = rotLowParentAttr.create(
            "rotateMid",
            "rmid",
            rotateLowX,
            rotateLowY,
            rotateLowZ
        );
        rotLowParentAttr.setWritable(false);
        rotLowParentAttr.setStorable(false);
    }


    // -------------------------------------------------------------------------
    // Add attributes
    // -------------------------------------------------------------------------
    {
        addAttribute(translateRoot);
        addAttribute(translateEff);
        addAttribute(translatePv);

        addAttribute(lenUp);
        addAttribute(lenLow);

        addAttribute(primaryAxis);
        addAttribute(secondaryAxis);

        addAttribute(rotateRoot);
        addAttribute(rotateRootX);
        addAttribute(rotateRootY);
        addAttribute(rotateRootZ);

        addAttribute(rotateLow);
        addAttribute(rotateLowX);
        addAttribute(rotateLowY);
        addAttribute(rotateLowZ);
    }


    // -------------------------------------------------------------------------
    // Attribute affects
    // -------------------------------------------------------------------------
    {
        MObject inputs[] = {
            translateRoot,
            translateEff,
            translatePv,
            lenUp,
            lenLow,
            primaryAxis,
            secondaryAxis,
        };

        MObject outputs[] = {
            rotateRoot,
            rotateRootX,
            rotateRootY,
            rotateRootZ,
            rotateLow,
            rotateLowX,
            rotateLowY,
            rotateLowZ,
        };

        for (const MObject& input : inputs) {
            for (const MObject& output : outputs) {
                attributeAffects(input, output);
            }
        }
    }

    return MS::kSuccess;
}


MStatus IkTwoBone::compute(
    const MPlug& plug,
    MDataBlock& data
)
{
    if (
        plug != rotateRoot
        && plug != rotateRootX
        && plug != rotateRootY
        && plug != rotateRootZ
        && plug != rotateLow
        && plug != rotateLowX
        && plug != rotateLowY
        && plug != rotateLowZ
    ) {
        return MS::kUnknownParameter;
    }


    // -------------------------------------------------------------------------
    // Inputs
    // -------------------------------------------------------------------------

    MVector rootPos = data.inputValue(
        translateRoot
    ).asVector();

    MVector effPos = data.inputValue(
        translateEff
    ).asVector();

    MVector pvPos = data.inputValue(
        translatePv
    ).asVector();


    double lengthUp = data.inputValue(
        lenUp
    ).asDouble();

    double lengthLow = data.inputValue(
        lenLow
    ).asDouble();


    short primaryAxisValue = data.inputValue(
        primaryAxis
    ).asShort();

    short secondaryAxisValue = data.inputValue(
        secondaryAxis
    ).asShort();


    if (
        lengthUp <= 0.0
        || lengthLow <= 0.0
    ) {
        return MS::kFailure;
    }


    // -------------------------------------------------------------------------
    // Chain direction
    // -------------------------------------------------------------------------

    MVector rootToEff = effPos - rootPos;

    double rootToEffLength = rootToEff.length();

    if (rootToEffLength <= EPSILON) {
        return MS::kFailure;
    }

    MVector chainDirection = rootToEff.normal();


    // -------------------------------------------------------------------------
    // Pole direction
    //
    // Project root -> PV onto the plane perpendicular to the chain.
    //
    // SecondaryAxis means:
    //     the selected local axis points toward this pole direction.
    // -------------------------------------------------------------------------

    MVector rootToPv = pvPos - rootPos;

    MVector poleDirection =
        rootToPv
        - chainDirection * (rootToPv * chainDirection);

    if (poleDirection.length() <= EPSILON) {
        return MS::kFailure;
    }

    poleDirection = poleDirection.normal();


    // -------------------------------------------------------------------------
    // Build root orientation
    //
    // Primary Axis:
    //     aligned along the bone.
    //
    // Secondary Axis:
    //     aligned toward the Pole Vector.
    // -------------------------------------------------------------------------

    MVector xAxis;
    MVector yAxis;
    MVector zAxis;


    if (primaryAxisValue == 0) {
        xAxis = chainDirection;
    }
    else if (primaryAxisValue == 1) {
        xAxis = -chainDirection;
    }
    else {
        return MS::kFailure;
    }


    if (secondaryAxisValue == 0) {
        // local +Y -> Pole Vector
        yAxis = poleDirection;
        zAxis = (xAxis ^ yAxis).normal();
    }
    else if (secondaryAxisValue == 1) {
        // local -Y -> Pole Vector
        yAxis = -poleDirection;
        zAxis = (xAxis ^ yAxis).normal();
    }
    else if (secondaryAxisValue == 2) {
        // local +Z -> Pole Vector
        zAxis = poleDirection;
        yAxis = (zAxis ^ xAxis).normal();
    }
    else if (secondaryAxisValue == 3) {
        // local -Z -> Pole Vector
        zAxis = -poleDirection;
        yAxis = (zAxis ^ xAxis).normal();
    }
    else {
        return MS::kFailure;
    }


    double aimMatrixValues[4][4] = {
        {
            xAxis.x,
            xAxis.y,
            xAxis.z,
            0.0
        },
        {
            yAxis.x,
            yAxis.y,
            yAxis.z,
            0.0
        },
        {
            zAxis.x,
            zAxis.y,
            zAxis.z,
            0.0
        },
        {
            rootPos.x,
            rootPos.y,
            rootPos.z,
            1.0
        }
    };

    MMatrix aimMatrix(aimMatrixValues);


    // -------------------------------------------------------------------------
    // Bend plane
    //
    // This is a world-space axis perpendicular to:
    //
    //     chain direction
    //     pole direction
    //
    // It is NOT the Secondary Axis.
    // -------------------------------------------------------------------------

    MVector bendPlaneAxis =
        (chainDirection ^ poleDirection).normal();


    // -------------------------------------------------------------------------
    // Root rotation
    // -------------------------------------------------------------------------

    double totalLength =
        lengthUp + lengthLow;

    double rotateRootAngle = 0.0;


    if (rootToEffLength < totalLength) {

        double cosine =
            (
                lengthUp * lengthUp
                + rootToEffLength * rootToEffLength
                - lengthLow * lengthLow
            )
            /
            (
                2.0
                * lengthUp
                * rootToEffLength
            );

        cosine = clampCosine(cosine);

        rotateRootAngle = std::acos(cosine);
    }


    MQuaternion rootBendQuat;

    rootBendQuat.setAxisAngle(
        bendPlaneAxis,
        rotateRootAngle
    );

    MMatrix rootRotationMatrix =
        aimMatrix
        * rootBendQuat.asMatrix();


    MTransformationMatrix rootTransform(
        rootRotationMatrix
    );

    MEulerRotation resultRootRot =
        rootTransform.eulerRotation();


    // -------------------------------------------------------------------------
    // Mid rotation
    //
    // SecondaryAxis is NOT the bend axis.
    //
    // BendAxis:
    //
    //     PrimaryAxis x SecondaryAxis
    //
    // Example:
    //
    //     Primary   = +X
    //     Secondary = +Z
    //
    //     Bend      = +X x +Z
    //               = -Y
    // -------------------------------------------------------------------------

    MEulerRotation resultLowRot(
        0.0,
        0.0,
        0.0
    );


    if (rootToEffLength < totalLength) {

        double cosine =
            (
                lengthUp * lengthUp
                + lengthLow * lengthLow
                - rootToEffLength * rootToEffLength
            )
            /
            (
                2.0
                * lengthUp
                * lengthLow
            );

        cosine = clampCosine(cosine);

        double innerAngle =
            std::acos(cosine);

        double bendAngle =
            M_PI - innerAngle;


        MVector primaryAxisVector =
            getPrimaryAxisVector(
                primaryAxisValue
            );

        MVector secondaryAxisVector =
            getSecondaryAxisVector(
                secondaryAxisValue
            );

        MVector bendAxis =
            (
                secondaryAxisVector
                ^ primaryAxisVector
            ).normal();


        MQuaternion lowQuat;

        lowQuat.setAxisAngle(
            bendAxis,
            bendAngle
        );

        resultLowRot =
            lowQuat.asEulerRotation();
    }


    // -------------------------------------------------------------------------
    // Output Root
    // -------------------------------------------------------------------------

    {
        MDataHandle handle =
            data.outputValue(
                rotateRootX
            );

        handle.setMAngle(
            MAngle(
                resultRootRot.x,
                MAngle::kRadians
            )
        );
    }

    {
        MDataHandle handle =
            data.outputValue(
                rotateRootY
            );

        handle.setMAngle(
            MAngle(
                resultRootRot.y,
                MAngle::kRadians
            )
        );
    }

    {
        MDataHandle handle =
            data.outputValue(
                rotateRootZ
            );

        handle.setMAngle(
            MAngle(
                resultRootRot.z,
                MAngle::kRadians
            )
        );
    }


    // -------------------------------------------------------------------------
    // Output Mid
    // -------------------------------------------------------------------------

    {
        MDataHandle handle =
            data.outputValue(
                rotateLowX
            );

        handle.setMAngle(
            MAngle(
                resultLowRot.x,
                MAngle::kRadians
            )
        );
    }

    {
        MDataHandle handle =
            data.outputValue(
                rotateLowY
            );

        handle.setMAngle(
            MAngle(
                resultLowRot.y,
                MAngle::kRadians
            )
        );
    }

    {
        MDataHandle handle =
            data.outputValue(
                rotateLowZ
            );

        handle.setMAngle(
            MAngle(
                resultLowRot.z,
                MAngle::kRadians
            )
        );
    }


    data.setClean(plug);

    return MS::kSuccess;
}