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

#include "blendWeightedRotate.h"



MQuaternion scaleQuaternion(
    const MQuaternion& q,
    double weight)
{
    MQuaternion qq = q;
    qq.normalizeIt();

    double angle;
    MVector axis;

    qq.getAxisAngle(axis, angle);

    angle *= weight;

    return MQuaternion(angle, axis);
}


MObject BlendWeightedRotate::inputs;
MObject BlendWeightedRotate::inputRotate;
MObject BlendWeightedRotate::inputRotateX;
MObject BlendWeightedRotate::inputRotateY;
MObject BlendWeightedRotate::inputRotateZ;

MObject BlendWeightedRotate::inputWeight;

MObject BlendWeightedRotate::outRotate;
MObject BlendWeightedRotate::outRotateX;
MObject BlendWeightedRotate::outRotateY;
MObject BlendWeightedRotate::outRotateZ;

BlendWeightedRotate::BlendWeightedRotate() {}
BlendWeightedRotate::~BlendWeightedRotate() {}

void* BlendWeightedRotate::creator()
{
	return new BlendWeightedRotate();
}

MStatus BlendWeightedRotate::initialize()
{
    MStatus status;

    MFnNumericAttribute nAttr;
    MFnUnitAttribute uAttr;
    MFnCompoundAttribute cAttr;

    //--------------------------------------------------
    // weight
    //--------------------------------------------------



    inputWeight = nAttr.create("weight", "wt", MFnNumericData::kDouble, 1.0, &status);

    nAttr.setKeyable(true);
    addAttribute(inputWeight);

    //--------------------------------------------------
    // inputRotate
    //--------------------------------------------------

    
    inputRotateX = uAttr.create(
        "inputRotateX",
        "irx",
        MFnUnitAttribute::kAngle,
        0.0,
        &status);

    inputRotateY = uAttr.create(
        "inputRotateY",
        "iry",
        MFnUnitAttribute::kAngle,
        0.0,
        &status);

    inputRotateZ = uAttr.create(
        "inputRotateZ",
        "irz",
        MFnUnitAttribute::kAngle,
        0.0,
        &status);

    inputRotate = nAttr.create(
        "inputRotate",
        "ir",
        inputRotateX,
        inputRotateY,
        inputRotateZ,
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
    cAttr.addChild(inputRotate);

    cAttr.setArray(true);
    cAttr.setUsesArrayDataBuilder(true);

    addAttribute(inputs);

    //--------------------------------------------------
    // output
    //--------------------------------------------------

    outRotateX = uAttr.create(
        "outRotateX",
        "orx",
        MFnUnitAttribute::kAngle,
        0.0,
        &status);

    outRotateY = uAttr.create(
        "outRotateY",
        "ory",
        MFnUnitAttribute::kAngle,
        0.0,
        &status);

    outRotateZ = uAttr.create(
        "outRotateZ",
        "orz",
        MFnUnitAttribute::kAngle,
        0.0,
        &status);

    outRotate = nAttr.create(
        "outRotate",
        "or",
        outRotateX,
        outRotateY,
        outRotateZ,
        &status);

    nAttr.setWritable(false);
    nAttr.setStorable(false);

    addAttribute(outRotate);

    //--------------------------------------------------
    // affects
    //--------------------------------------------------
    MObject outputs[] = {
        outRotate,
        outRotateX,
        outRotateY,
        outRotateZ
    };

    for (MObject out : outputs)
    {
        attributeAffects(inputs, out);

        attributeAffects(inputWeight, out);
        attributeAffects(inputRotate, out);
        attributeAffects(inputRotateX, out);
        attributeAffects(inputRotateY, out);
        attributeAffects(inputRotateZ, out);
    }

    return MS::kSuccess;
}


MStatus BlendWeightedRotate::compute(
    const MPlug& plug,
    MDataBlock& data)
{
    if (plug != outRotate &&
        plug.parent() != outRotate)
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
        MQuaternion q;
        double weight;
    };

    std::vector<Input> inputData;
    inputData.reserve(count);

    for (unsigned int i = 0; i < count; ++i)
    {
        inputArray.jumpToArrayElement(i);

        MDataHandle h = inputArray.inputValue();

        const double rx =
            h.child(inputRotate)
             .child(inputRotateX)
             .asAngle().asRadians();

        const double ry =
            h.child(inputRotate)
             .child(inputRotateY)
             .asAngle().asRadians();

        const double rz =
            h.child(inputRotate)
             .child(inputRotateZ)
             .asAngle().asRadians();

        const double w =
            h.child(inputWeight).asDouble();

        MEulerRotation e(rx, ry, rz);

        inputData.push_back(
        {
            e.asQuaternion(),
            w
        });
    }
    //--------------------------------------
    // blend
    //--------------------------------------

    MQuaternion result;

    for (const Input& in : inputData)
    {
        if (in.weight == 0.0)
            continue;

        MQuaternion q =
            scaleQuaternion(in.q, in.weight);

        result *= q;
    }

    result.normalizeIt();
    MEulerRotation e =
        result.asEulerRotation();

    //--------------------------------------
    // output
    //--------------------------------------

    MDataHandle outHandle =
        data.outputValue(outRotate);

    outHandle.child(outRotateX)
        .setMAngle(MAngle(e.x, MAngle::kRadians));

    outHandle.child(outRotateY)
        .setMAngle(MAngle(e.y, MAngle::kRadians));

    outHandle.child(outRotateZ)
        .setMAngle(MAngle(e.z, MAngle::kRadians));

    outHandle.setClean();

    data.setClean(plug);

    return MS::kSuccess;
}