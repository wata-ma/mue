#include "GreaterThan.h"

#include <maya/MFnNumericAttribute.h>
#include <maya/MDataBlock.h>
#include <maya/MDataHandle.h>

MObject GreaterThan::inputA;
MObject GreaterThan::inputB;
MObject GreaterThan::output;

GreaterThan::GreaterThan() {}
GreaterThan::~GreaterThan() {}

void* GreaterThan::creator()
{
    return new GreaterThan();
}

MStatus GreaterThan::initialize()
{
    MFnNumericAttribute nAttr;

    inputA = nAttr.create(
        "inputA",
        "ina",
        MFnNumericData::kDouble,
        0.0);
    nAttr.setKeyable(true);

    inputB = nAttr.create(
        "inputB",
        "inb",
        MFnNumericData::kDouble,
        0.0);
    nAttr.setKeyable(true);

    output = nAttr.create(
        "output",
        "out",
        MFnNumericData::kBoolean,
        false);
    nAttr.setWritable(false);
    nAttr.setStorable(false);

    addAttribute(inputA);
    addAttribute(inputB);
    addAttribute(output);

    attributeAffects(inputA, output);
    attributeAffects(inputB, output);

    return MS::kSuccess;
}

MStatus GreaterThan::compute(
    const MPlug& plug,
    MDataBlock& dataBlock)
{
    if (plug != output)
    {
        return MS::kUnknownParameter;
    }

    const double a =
        dataBlock.inputValue(inputA).asDouble();

    const double b =
        dataBlock.inputValue(inputB).asDouble();

    dataBlock.outputValue(output).setBool(a > b);
	dataBlock.setClean(plug);

    return MS::kSuccess;
}