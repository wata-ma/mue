#pragma once
#include<maya/MPxNode.h>
#include<maya/MFnNumericAttribute.h>
#include <maya/MTypes.h>

class SDKRotate : public MPxNode
{
public:
	SDKRotate();
	virtual ~SDKRotate();
	static void* creator();
	static MStatus initialize();
	virtual MStatus compute(const MPlug& plug, MDataBlock& data);

public:
	static MTypeId id;

    static MObject inputT;
    static MObject keys;
    static MObject keyExists;
    static MObject keyT;
    static MObject keyRotate;
    static MObject keyRotateX;
    static MObject keyRotateY;
    static MObject keyRotateZ;

    static MObject outRotate;
    static MObject outRotateX;
    static MObject outRotateY;
    static MObject outRotateZ;
};