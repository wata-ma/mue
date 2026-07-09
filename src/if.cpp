#include <maya/MPxNode.h>
#include <maya/MFnNumericAttribute.h>
#include <maya/MDataBlock.h>
#include <maya/MDataHandle.h>
#include <maya/MPlug.h>

#include <if.h>

MObject If::inputA;
MObject If::inputB;
MObject If::condition;
MObject If::output;

If::If() {}
If::~If() {}

void* If::creator()
{
    return new If();
}

MStatus If::initialize()
{
    MFnNumericAttribute nAttr;

    inputA = nAttr.create(
        "inputA",
        "ia",
        MFnNumericData::kDouble,
        0.0);
    nAttr.setKeyable(true);
    addAttribute(inputA);

    inputB = nAttr.create(
        "inputB",
        "ib",
        MFnNumericData::kDouble,
        0.0);
    nAttr.setKeyable(true);
    addAttribute(inputB);

    condition = nAttr.create(
        "condition",
        "cond",
        MFnNumericData::kBoolean,
        false);
    nAttr.setKeyable(true);
    addAttribute(condition);

    output = nAttr.create(
        "output",
        "out",
        MFnNumericData::kDouble,
        0.0);
    nAttr.setWritable(false);
    nAttr.setStorable(false);
    addAttribute(output);

    attributeAffects(inputA, output);
    attributeAffects(inputB, output);
    attributeAffects(condition, output);

    return MS::kSuccess;
}

MStatus If::compute(const MPlug& plug, MDataBlock& data)
{
    if (plug != output)
    {
        return MS::kUnknownParameter;
    }

    const double a = data.inputValue(inputA).asDouble();
    const double b = data.inputValue(inputB).asDouble();
    const bool cond = data.inputValue(condition).asBool();

    data.outputValue(output).setDouble(cond ? a : b);
	data.setClean(plug);

    return MS::kSuccess;
}