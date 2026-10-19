#include <maya/MPxNode.h>
#include <maya/MDataBlock.h>
#include <maya/MPlug.h>

class If : public MPxNode
{
public:
	If();
	virtual ~If();
    static void* creator();
    static MStatus initialize();
    MStatus compute(const MPlug& plug, MDataBlock& dataBlock);

public:
    static MTypeId id;

    static MObject inputA;
    static MObject inputB;
    static MObject condition;
    static MObject output;
};