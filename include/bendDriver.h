#pragma once
#include<maya/MPxNode.h>
#include<maya/MFnNumericAttribute.h>
#include <maya/MTypes.h>

class BendDriver : public MPxNode
{
public:
	BendDriver();
	virtual ~BendDriver();
	static void* creator();
	static MStatus initialize();
	virtual MStatus compute(const MPlug& plug, MDataBlock& data);

public:
	static MTypeId id;
	// input
	static MObject rotate;
	static MObject rotateX;
	static MObject rotateY;
	static MObject rotateZ;

	static MObject axisOrient;
	static MObject axisOrientX;
	static MObject axisOrientY;
	static MObject axisOrientZ;
	// output
	static MObject outBendH;
	static MObject outBendV;
};