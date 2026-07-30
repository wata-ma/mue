#include <vector>

#include <maya/MGlobal.h>
#include <maya/MTypeId.h>
#include <maya/MDataBlock.h>
#include <maya/MDataHandle.h>
#include <maya/MFnUnitAttribute.h>
#include <maya/MFnNumericAttribute.h>
#include <maya/MFnCompoundAttribute.h>
#include <maya/MAngle.h>
#include <maya/MEulerRotation.h>
#include <maya/MQuaternion.h>
#include <maya/MVector.h>

#include "blendWeightedScale.h"


MObject BlendWeightedScale::inputs;
MObject BlendWeightedScale::inputScale;
MObject BlendWeightedScale::inputScaleX;
MObject BlendWeightedScale::inputScaleY;
MObject BlendWeightedScale::inputScaleZ;

MObject BlendWeightedScale::inputWeight;

MObject BlendWeightedScale::outScale;
MObject BlendWeightedScale::outScaleX;
MObject BlendWeightedScale::outScaleY;
MObject BlendWeightedScale::outScaleZ;

BlendWeightedScale::BlendWeightedScale() {}
BlendWeightedScale::~BlendWeightedScale() {}

void* BlendWeightedScale::creator()
{
	return new BlendWeightedScale();
}

MStatus BlendWeightedScale::initialize()
{
    MStatus status;

    MFnNumericAttribute nAttr;

    
    MFnCompoundAttribute cAttr;

    //--------------------------------------------------
    // weight
    //--------------------------------------------------

    inputWeight = nAttr.create("weight", "wt", MFnNumericData::kDouble, 1.0, &status);
    nAttr.setKeyable(true);
    addAttribute(inputWeight);

    //--------------------------------------------------
    // inputScale
    //--------------------------------------------------

    
    inputScaleX = nAttr.create(
        "inputScaleX",
        "isx",
        MFnNumericData::kDouble,
        0.0,
        &status);

    inputScaleY = nAttr.create(
        "inputScaleY",
        "isy",
        MFnNumericData::kDouble,
        0.0,
        &status);

    inputScaleZ = nAttr.create(
        "inputScaleZ",
        "isz",
        MFnNumericData::kDouble,
        0.0,
        &status);

    inputScale = nAttr.create(
        "inputScale",
        "is",
        inputScaleX,
        inputScaleY,
        inputScaleZ,
        &status);

    nAttr.setKeyable(true);

    //--------------------------------------------------
    // inputs[]
    //--------------------------------------------------

    inputs = cAttr.create(
        "inputs",
        "i",
        &status);

    cAttr.addChild(inputWeight);
    cAttr.addChild(inputScale);

    cAttr.setArray(true);
    cAttr.setUsesArrayDataBuilder(true);

    addAttribute(inputs);

    //--------------------------------------------------
    // output
    //--------------------------------------------------

    outScaleX = nAttr.create(
        "outScaleX",
        "osx",
        MFnNumericData::kDouble,
        0.0,
        &status);

    outScaleY = nAttr.create(
        "outScaleY",
        "osy",
        MFnNumericData::kDouble,
        0.0,
        &status);

    outScaleZ = nAttr.create(
        "outScaleZ",
        "osz",
        MFnNumericData::kDouble,
        0.0,
        &status);

    outScale = nAttr.create(
        "outScale",
        "os",
        outScaleX,
        outScaleY,
        outScaleZ,
        &status);

    nAttr.setWritable(false);
    nAttr.setStorable(false);

    addAttribute(outScale);

    //--------------------------------------------------
    // affects
    //--------------------------------------------------
    MObject outputs[] = {
        outScale,
        outScaleX,
        outScaleY,
        outScaleZ
    };

    for (MObject out : outputs)
    {
        attributeAffects(inputs, out);

        attributeAffects(inputWeight, out);
        attributeAffects(inputScale, out);
        attributeAffects(inputScaleX, out);
        attributeAffects(inputScaleY, out);
        attributeAffects(inputScaleZ, out);
    }

    return MS::kSuccess;
}


MStatus BlendWeightedScale::compute(
    const MPlug& plug,
    MDataBlock& data)
{
    if (plug != outScale &&
        plug.parent() != outScale)
        {
            return MS::kUnknownParameter;
        }

    //--------------------------------------
    // inputs
    //--------------------------------------

    MArrayDataHandle inputArray =
        data.inputArrayValue(inputs);

    const unsigned int count =
        inputArray.elementCount();

    if (count == 0)
        return MS::kFailure;

    struct Input
    {
        MVector v;
        double weight;
    };

    std::vector<Input> inputData;
    inputData.reserve(count);

    for (unsigned int i = 0; i < count; ++i)
    {
        inputArray.jumpToArrayElement(i);

        MDataHandle h = inputArray.inputValue();

        const double rx =
            h.child(inputScale)
             .child(inputScaleX)
             .asDouble();

        const double ry =
            h.child(inputScale)
             .child(inputScaleY)
             .asDouble();

        const double rz =
            h.child(inputScale)
             .child(inputScaleZ)
             .asDouble();
        const double weight =
            h.child(inputWeight).asDouble();

        MVector vector(rx, ry, rz);

        inputData.push_back(
        {
            vector,
            weight
        });
    }
    //--------------------------------------
    // blend
    //--------------------------------------

    MVector result(1.0, 1.0, 1.0);

    for (const Input& in : inputData)
    {
        result += (in.v - MVector(1.0, 1.0, 1.0)) * in.weight;
    }

    //--------------------------------------
    // output
    //--------------------------------------

    MDataHandle outHandle =
        data.outputValue(outScale);
    outHandle.child(outScaleX).setDouble(result.x);
    outHandle.child(outScaleY).setDouble(result.y);
    outHandle.child(outScaleZ).setDouble(result.z);
    outHandle.setClean();
    data.setClean(plug);
    return MS::kSuccess;
}