#pragma once
#include<maya/MPxNode.h>
#include<maya/MFnNumericAttribute.h>
#include <maya/MVector.h>
#include <maya/MMatrix.h>
#include <maya/MTypes.h>


class RotatePlaneMatrix : public MPxNode
{
public:
	RotatePlaneMatrix();
	virtual ~RotatePlaneMatrix();
	static void* creator();
	static MStatus initialize();
	virtual MStatus compute(const MPlug& plug, MDataBlock& data);

public:
	static MTypeId id;
	// input
	static MObject translateRoot;
	static MObject translateEff;
	static MObject translatePv;
	static MObject secondaryAxis;
	static MObject primaryAxis;
	
	// output
	static MObject rotatePlaneMatrix;
};