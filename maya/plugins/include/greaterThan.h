#pragma once
#include <maya/MPxNode.h>
#include <maya/MTypeId.h>

class GreaterThan : public MPxNode
{
public:
	GreaterThan();
	virtual ~GreaterThan();
    static void* creator();
    static MStatus initialize();
    MStatus compute(const MPlug& plug, MDataBlock& dataBlock);

public:
    static MTypeId id;

    static MObject inputA;
    static MObject inputB;
    static MObject output;
};