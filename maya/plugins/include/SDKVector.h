#pragma once
#include<maya/MPxNode.h>
#include<maya/MFnNumericAttribute.h>
#include <maya/MTypes.h>

class SDKVector : public MPxNode
{
public:
	SDKVector();
	virtual ~SDKVector();
	static void* creator();
	static MStatus initialize();
	virtual MStatus compute(const MPlug& plug, MDataBlock& data);

public:
	static MTypeId id;

    static MObject inputT;
    static MObject keys;
    static MObject keyExists;
    static MObject keyT;
    static MObject keyVector;
    static MObject keyVectorX;
    static MObject keyVectorY;
    static MObject keyVectorZ;

    static MObject outVector;
    static MObject outVectorX;
    static MObject outVectorY;
    static MObject outVectorZ;
};