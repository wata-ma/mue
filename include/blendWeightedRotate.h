#pragma once
#include<maya/MPxNode.h>
#include<maya/MFnNumericAttribute.h>
#include <maya/MTypes.h>

MQuaternion scaleQuaternion(
    const MQuaternion& q,
    double weight)
{
    MQuaternion qq = q;
    qq.normalizeIt();

    double angle;
    MVector axis;

    qq.getAxisAngle(axis, angle);

    angle *= weight;

    return MQuaternion(angle, axis);
}

class BlendWeightedRotate : public MPxNode
{
public:
	BlendWeightedRotate();
	virtual ~BlendWeightedRotate();
	static void* creator();
	static MStatus initialize();
	virtual MStatus compute(const MPlug& plug, MDataBlock& data);

public:
	static MTypeId id;

    
    static MObject inputs;
    
    static MObject inputRotate;
    static MObject inputRotateX;
    static MObject inputRotateY;
    static MObject inputRotateZ;

    static MObject inputWeight;

    static MObject outRotate;
    static MObject outRotateX;
    static MObject outRotateY;
    static MObject outRotateZ;
};