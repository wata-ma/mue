#pragma once
#include<maya/MPxNode.h>
#include<maya/MFnNumericAttribute.h>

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
	static MObject primaryAxis;
	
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