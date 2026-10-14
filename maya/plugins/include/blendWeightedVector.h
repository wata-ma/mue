#pragma once
#include<maya/MPxNode.h>
#include<maya/MFnNumericAttribute.h>
#include <maya/MTypes.h>

class BlendWeightedVector : public MPxNode
{
public:
	BlendWeightedVector();
	virtual ~BlendWeightedVector();
	static void* creator();
	static MStatus initialize();
	virtual MStatus compute(const MPlug& plug, MDataBlock& data);

public:
	static MTypeId id;

    
    static MObject inputs;
    
    static MObject inputVector;
    static MObject inputVectorX;
    static MObject inputVectorY;
    static MObject inputVectorZ;

    static MObject inputWeight;

    static MObject outVector;
    static MObject outVectorX;
    static MObject outVectorY;
    static MObject outVectorZ;
};