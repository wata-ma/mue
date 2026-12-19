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

#include "blendWeightedVector.h"


MObject BlendWeightedVector::inputs;
MObject BlendWeightedVector::inputVector;
MObject BlendWeightedVector::inputVectorX;
MObject BlendWeightedVector::inputVectorY;
MObject BlendWeightedVector::inputVectorZ;

MObject BlendWeightedVector::inputWeight;

MObject BlendWeightedVector::outVector;
MObject BlendWeightedVector::outVectorX;
MObject BlendWeightedVector::outVectorY;
MObject BlendWeightedVector::outVectorZ;

BlendWeightedVector::BlendWeightedVector() {}
BlendWeightedVector::~BlendWeightedVector() {}

void* BlendWeightedVector::creator()
{
	return new BlendWeightedVector();
}

MStatus BlendWeightedVector::initialize()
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
    // inputVector
    //--------------------------------------------------

    
    inputVectorX = nAttr.create(
        "inputVectorX",
        "ivx",
        MFnNumericData::kDouble,
        0.0,
        &status);

    inputVectorY = nAttr.create(
        "inputVectorY",
        "ivy",
        MFnNumericData::kDouble,
        0.0,
        &status);

    inputVectorZ = nAttr.create(
        "inputVectorZ",
        "ivz",
        MFnNumericData::kDouble,
        0.0,
        &status);

    inputVector = nAttr.create(
        "inputVector",
        "iv",
        inputVectorX,
        inputVectorY,
        inputVectorZ,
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
    cAttr.addChild(inputVector);

    cAttr.setArray(true);
    cAttr.setUsesArrayDataBuilder(true);

    addAttribute(inputs);

    //--------------------------------------------------
    // output
    //--------------------------------------------------

    outVectorX = nAttr.create(
        "outVectorX",
        "ovx",
        MFnNumericData::kDouble,
        0.0,
        &status);

    outVectorY = nAttr.create(
        "outVectorY",
        "ovy",
        MFnNumericData::kDouble,
        0.0,
        &status);

    outVectorZ = nAttr.create(
        "outVectorZ",
        "ovz",
        MFnNumericData::kDouble,
        0.0,
        &status);

    outVector = nAttr.create(
        "outVector",
        "ov",
        outVectorX,
        outVectorY,
        outVectorZ,
        &status);

    nAttr.setWritable(false);
    nAttr.setStorable(false);

    addAttribute(outVector);

    //--------------------------------------------------
    // affects
    //--------------------------------------------------
    MObject outputs[] = {
        outVector,
        outVectorX,
        outVectorY,
        outVectorZ
    };

    for (MObject out : outputs)
    {
        attributeAffects(inputs, out);

        attributeAffects(inputWeight, out);
        attributeAffects(inputVector, out);
        attributeAffects(inputVectorX, out);
        attributeAffects(inputVectorY, out);
        attributeAffects(inputVectorZ, out);
    }

    return MS::kSuccess;
}


MStatus BlendWeightedVector::compute(
    const MPlug& plug,
    MDataBlock& data)
{
    if (plug != outVector &&
        plug.parent() != outVector)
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
            h.child(inputVector)
             .child(inputVectorX)
             .asDouble();

        const double ry =
            h.child(inputVector)
             .child(inputVectorY)
             .asDouble();

        const double rz =
            h.child(inputVector)
             .child(inputVectorZ)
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

    MVector result(0.0, 0.0, 0.0);

    for (const Input& in : inputData)
    {
        result += in.v * in.weight;
    }

    //--------------------------------------
    // output
    //--------------------------------------

    MDataHandle outHandle =
        data.outputValue(outVector);
    outHandle.child(outVectorX).setDouble(result.x);
    outHandle.child(outVectorY).setDouble(result.y);
    outHandle.child(outVectorZ).setDouble(result.z);
    outHandle.setClean();
    data.setClean(plug);
    return MS::kSuccess;
}