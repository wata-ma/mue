#pragma once
#include<maya/MPxNode.h>
#include<maya/MFnNumericAttribute.h>
#include <maya/MTypes.h>

class BlendWeightedScale : public MPxNode
{
public:
	BlendWeightedScale();
	virtual ~BlendWeightedScale();
	static void* creator();
	static MStatus initialize();
	virtual MStatus compute(const MPlug& plug, MDataBlock& data);

public:
	static MTypeId id;

    
    static MObject inputs;
    
    static MObject inputScale;
    static MObject inputScaleX;
    static MObject inputScaleY;
    static MObject inputScaleZ;

    static MObject inputWeight;

    static MObject outScale;
    static MObject outScaleX;
    static MObject outScaleY;
    static MObject outScaleZ;
};