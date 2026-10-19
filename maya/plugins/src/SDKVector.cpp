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

#include "SDKVector.h"

MObject SDKVector::inputT;

MObject SDKVector::keys;
MObject SDKVector::keyExists;
MObject SDKVector::keyT;
MObject SDKVector::keyVector;
MObject SDKVector::keyVectorX;
MObject SDKVector::keyVectorY;
MObject SDKVector::keyVectorZ;

MObject SDKVector::outVector;
MObject SDKVector::outVectorX;
MObject SDKVector::outVectorY;
MObject SDKVector::outVectorZ;

SDKVector::SDKVector() {}
SDKVector::~SDKVector() {}

void* SDKVector::creator()
{
	return new SDKVector();
}

MStatus SDKVector::initialize()
{
    MStatus status;

    MFnNumericAttribute nAttr;
    MFnUnitAttribute uAttr;
    MFnCompoundAttribute cAttr;

    //--------------------------------------------------
    // inputT
    //--------------------------------------------------

    inputT = nAttr.create("inputT", "it", MFnNumericData::kDouble, 0.0, &status);
    nAttr.setKeyable(true);
    addAttribute(inputT);

    //--------------------------------------------------
    // keyExists
    //--------------------------------------------------

    keyExists = nAttr.create(
        "keyExists",
        "ke",
        MFnNumericData::kBoolean,
        false,
        &status
    );

    nAttr.setKeyable(false);
    nAttr.setStorable(true);
    nAttr.setHidden(true);

    //--------------------------------------------------
    // keyT
    //--------------------------------------------------

    keyT = nAttr.create("keyT", "kt", MFnNumericData::kDouble, 0.0, &status);
    nAttr.setKeyable(true);

    //--------------------------------------------------
    // keyVector
    //--------------------------------------------------
    keyVectorX = nAttr.create(
        "keyVectorX",
        "kvx",
        MFnNumericData::kDouble,
        0.0,
        &status);

    keyVectorY = nAttr.create(
        "keyVectorY",
        "kvy",
        MFnNumericData::kDouble,
        0.0,
        &status);

    keyVectorZ = nAttr.create(
        "keyVectorZ",
        "kvz",
        MFnNumericData::kDouble,
        0.0,
        &status);

    keyVector = nAttr.create(
        "keyVector",
        "kv",
        keyVectorX,
        keyVectorY,
        keyVectorZ,
        &status);

    nAttr.setKeyable(true);

    //--------------------------------------------------
    // keys[]
    //--------------------------------------------------

    keys = cAttr.create(
        "keys",
        "ks",
        &status);

    cAttr.addChild(keyT);
    cAttr.addChild(keyVector);

    cAttr.setArray(true);
    cAttr.setUsesArrayDataBuilder(true);
    cAttr.addChild(keyExists);

    addAttribute(keys);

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

    attributeAffects(inputT, outVector);

    attributeAffects(keys, outVector);
    attributeAffects(keyT, outVector);
    attributeAffects(keyVector, outVector);

    attributeAffects(keyVectorX, outVector);
    attributeAffects(keyVectorY, outVector);
    attributeAffects(keyVectorZ, outVector);

    return MS::kSuccess;
}


MStatus SDKVector::compute(
    const MPlug& plug,
    MDataBlock& data)
{
    if (plug != outVector && plug.parent() != outVector)
    {
        return MS::kUnknownParameter;
    }

    //------------------------------------------------------
    // input t
    //------------------------------------------------------

    const double t = data.inputValue(inputT).asDouble();

    //------------------------------------------------------
    // keys
    //------------------------------------------------------

    MArrayDataHandle keysHandle = data.inputArrayValue(keys);
    const unsigned int numKeys = keysHandle.elementCount();
    if (numKeys < 2) { return MS::kFailure; }

    struct Key
    {
        double t;
        MVector vec;
    };

    std::vector<Key> keyData;
    keyData.reserve(numKeys);

    for (unsigned int i = 0; i < numKeys; ++i)
    {
        keysHandle.jumpToArrayElement(i);

        MDataHandle keyHandle = keysHandle.inputValue();

        const double keyT_ = keyHandle.child(keyT).asDouble();
        const double vx = keyHandle.child(keyVector).child(keyVectorX).asDouble();
        const double vy = keyHandle.child(keyVector).child(keyVectorY).asDouble();
        const double vz = keyHandle.child(keyVector).child(keyVectorZ).asDouble();

        keyData.push_back(
        {
            keyT_,
            MVector(vx, vy, vz)
        
        });

    }
    //------------------------------------------------------
    // clamp
    //------------------------------------------------------

    if (t <= keyData.front().t)
    {
        MVector result = keyData.front().vec;

        MDataHandle outHandleX = data.outputValue(outVectorX);
        outHandleX.setDouble(result.x);

        MDataHandle outHandleY = data.outputValue(outVectorY);
        outHandleY.setDouble(result.y);
        
        MDataHandle outHandleZ = data.outputValue(outVectorZ);
        outHandleZ.setDouble(result.z);
        data.setClean(plug);        
        if (plug == outVector){
            MDataHandle outHandle = data.outputValue(outVector);
            outHandle.child(outVectorX).setDouble(result.x);
            outHandle.child(outVectorY).setDouble(result.y);
            outHandle.child(outVectorZ).setDouble(result.z);
            outHandle.setClean();
        }
        return MS::kSuccess;

    }

    if (t >= keyData.back().t)
    {
        MVector result = keyData.back().vec;

        MDataHandle outHandleX = data.outputValue(outVectorX);
        outHandleX.setDouble(result.x);

        MDataHandle outHandleY = data.outputValue(outVectorY);
        outHandleY.setDouble(result.y);
        
        MDataHandle outHandleZ = data.outputValue(outVectorZ);
        outHandleZ.setDouble(result.z);
        data.setClean(plug);        
        if (plug == outVector){
            MDataHandle outHandle = data.outputValue(outVector);
            outHandle.child(outVectorX).setDouble(result.x);
            outHandle.child(outVectorY).setDouble(result.y);
            outHandle.child(outVectorZ).setDouble(result.z);
            outHandle.setClean();
        }
        return MS::kSuccess;
    }

    //------------------------------------------------------
    // search interval
    //------------------------------------------------------

    unsigned int lowerIndex = 0;
    unsigned int upperIndex = 1;

    for (unsigned int i = 0; i < numKeys - 1; ++i)
    {
        if (t >= keyData[i].t && 
            t <= keyData[i + 1].t)
        {
            lowerIndex = i;
            upperIndex = i + 1;
            break;
        }
    }

    const Key& k0 = keyData[lowerIndex];
    const Key& k1 = keyData[upperIndex];

    //------------------------------------------------------
    // local t
    //------------------------------------------------------

    const double localT = (t - k0.t) / (k1.t - k0.t);

    //------------------------------------------------------
    // vector smooth step
    //------------------------------------------------------
    double s =
        localT * localT * localT *
        (localT * (localT * 6.0 - 15.0) + 10.0);
    const MVector result = k0.vec + (k1.vec - k0.vec) * s;
    //------------------------------------------------------
    // vector lerp
    //------------------------------------------------------
    //const MVector result = k0.vec * (1.0 - localT) + k1.vec * localT;

    //------------------------------------------------------
    // output
    //------------------------------------------------------

    MDataHandle outHandleX = data.outputValue(outVectorX);
    outHandleX.setDouble(result.x);

    MDataHandle outHandleY = data.outputValue(outVectorY);
    outHandleY.setDouble(result.y);
    
    MDataHandle outHandleZ = data.outputValue(outVectorZ);
    outHandleZ.setDouble(result.z);
    data.setClean(plug);        
    if (plug == outVector){
        MDataHandle outHandle = data.outputValue(outVector);
        outHandle.child(outVectorX).setDouble(result.x);
        outHandle.child(outVectorY).setDouble(result.y);
        outHandle.child(outVectorZ).setDouble(result.z);
        outHandle.setClean();
    }
    return MS::kSuccess;
}