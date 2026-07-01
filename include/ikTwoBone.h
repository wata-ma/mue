#pragma once
#include<maya/MPxNode.h>
#include<maya/MFnNumericAttribute.h>
#include <maya/MVector.h>
#include <maya/MMatrix.h>
#include <maya/MTypes.h>

enum class PrimaryAxis
{
    POSITIVE_X = 0,
    NEGATIVE_X = 1
};

enum class SecondaryAxis
{
    POSITIVE_Y = 0,
    NEGATIVE_Y = 1,
    POSITIVE_Z = 2,
    NEGATIVE_Z = 3
};

inline MVector getVecRootToEffForRotatePlane(
    PrimaryAxis primaryAxis,
    const MVector& rootPosVec,
    const MVector& effPosVec)
{
    MVector v = effPosVec - rootPosVec;

    if (primaryAxis == PrimaryAxis::POSITIVE_X)
    {
        return v.normal();
    }
    else if (primaryAxis == PrimaryAxis::NEGATIVE_X)
    {
        return (-v).normal();
    }

    return MVector::zero;
}

inline MVector getVecY(
    PrimaryAxis primaryAxis,
    const MVector& vecTopToEff,
    const MVector& vecTopToPv)
{
    if (primaryAxis == PrimaryAxis::POSITIVE_X)
    {
        return (vecTopToEff ^ vecTopToPv).normal();
    }
    else if (primaryAxis == PrimaryAxis::NEGATIVE_X)
    {
        return (vecTopToPv ^ vecTopToEff).normal();
    }

    return MVector::zero;
}

inline MVector getVecSecondaryAxis(SecondaryAxis secondaryAxis)
{
    switch (secondaryAxis)
    {
    case SecondaryAxis::POSITIVE_Y: return MVector(0.0, 1.0, 0.0);
    case SecondaryAxis::NEGATIVE_Y: return MVector(0.0, -1.0, 0.0);
    case SecondaryAxis::POSITIVE_Z: return MVector(0.0, 0.0, 1.0);
    case SecondaryAxis::NEGATIVE_Z: return MVector(0.0, 0.0, -1.0);
    default:                       return MVector::zero;
    }
}

inline MMatrix getMatrixRotatePlane(
    SecondaryAxis secondaryAxis,
    const MVector& vecTopToEff,
    const MVector& vecY,
    const MVector& vecZ)
{
    switch (secondaryAxis)
    {
    case SecondaryAxis::POSITIVE_Y:
			double m[4][4] = {
			{vecTopToEff.x, vecTopToEff.y, vecTopToEff.z, 0.0},
            {vecY.x,        vecY.y,        vecY.z,        0.0},
            {vecZ.x,        vecZ.y,        vecZ.z,        0.0},
            {0.0,           0.0,           0.0,           1.0}
		};
        return MMatrix(m);

    case SecondaryAxis::NEGATIVE_Y:
			double m[4][4] = {
			{vecTopToEff.x, vecTopToEff.y, vecTopToEff.z, 0.0},
            {-vecY.x,       -vecY.y,      -vecY.z,        0.0},
            {vecZ.x,        vecZ.y,        vecZ.z,        0.0},
            {0.0,           0.0,           0.0,           1.0}
		};
        return MMatrix(m);

    case SecondaryAxis::POSITIVE_Z:
			double m[4][4] = {
			{vecTopToEff.x, vecTopToEff.y, vecTopToEff.z, 0.0},
            {-vecZ.x,       -vecZ.y,      -vecZ.z,        0.0},
            {vecY.x,        vecY.y,        vecY.z,        0.0},
            {0.0,           0.0,           0.0,           1.0}
		};
        return MMatrix(m);

    case SecondaryAxis::NEGATIVE_Z:
			double m[4][4] = {
			{vecTopToEff.x, vecTopToEff.y, vecTopToEff.z, 0.0},
            {vecZ.x,        vecZ.y,        vecZ.z,        0.0},
            {vecY.x,        vecY.y,        vecY.z,        0.0},
            {0.0,           0.0,           0.0,           1.0}
		};
        return MMatrix(m);

    default:
        return MMatrix::identity;
    }
}

class IkTwoBone : public MPxNode
{
public:
	IkTwoBone();
	virtual ~IkTwoBone();
	static void* creator();
	static MStatus initialize();
	virtual MStatus compute(const MPlug& plug, MDataBlock& data);

public:
	static MTypeId id;
	// input
	static MObject translateRoot;
	static MObject translateEff;
	static MObject translatePv;
	static MObject lenUp;
	static MObject lenLow;
	static MObject upVector;
	
	// output
	static MObject rotateRoot;
	static MObject rotateRootX;
	static MObject rotateRootY;
	static MObject rotateRootZ;
	static MObject rotateLow;
	static MObject rotateLowX;
	static MObject rotateLowY;
	static MObject rotateLowZ;
};