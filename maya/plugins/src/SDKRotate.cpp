#include <vector>
#include <cmath>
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

#include "SDKRotate.h"

MObject SDKRotate::inputT;

MObject SDKRotate::keys;
MObject SDKRotate::keyExists;
MObject SDKRotate::keyT;
MObject SDKRotate::keyRotate;
MObject SDKRotate::keyRotateX;
MObject SDKRotate::keyRotateY;
MObject SDKRotate::keyRotateZ;

MObject SDKRotate::outRotate;
MObject SDKRotate::outRotateX;
MObject SDKRotate::outRotateY;
MObject SDKRotate::outRotateZ;

SDKRotate::SDKRotate() {}
SDKRotate::~SDKRotate() {}

void* SDKRotate::creator()
{
	return new SDKRotate();
}

MStatus SDKRotate::initialize()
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
    // keyRotate
    //--------------------------------------------------
    MFnUnitAttribute u_rotAttr;
    keyRotateX = u_rotAttr.create(
        "keyRotateX",
        "krx",
        MFnUnitAttribute::kAngle,
        0.0,
        &status);

    keyRotateY = u_rotAttr.create(
        "keyRotateY",
        "kry",
        MFnUnitAttribute::kAngle,
        0.0,
        &status);

    keyRotateZ = u_rotAttr.create(
        "keyRotateZ",
        "krz",
        MFnUnitAttribute::kAngle,
        0.0,
        &status);

    MFnNumericAttribute n_rotAttr;
    keyRotate = n_rotAttr.create(
        "keyRotate",
        "kr",
        keyRotateX,
        keyRotateY,
        keyRotateZ,
        &status);

    n_rotAttr.setKeyable(true);

    //--------------------------------------------------
    // keys[]
    //--------------------------------------------------

    keys = cAttr.create(
        "keys",
        "ks",
        &status);

    cAttr.addChild(keyT);
    cAttr.addChild(keyRotate);
    cAttr.addChild(keyExists);
    
    cAttr.setArray(true);
    cAttr.setUsesArrayDataBuilder(true);

    addAttribute(keys);

    //--------------------------------------------------
    // output
    //--------------------------------------------------
    MFnUnitAttribute u_outRotAttr;
    outRotateX = u_outRotAttr.create(
        "outRotateX",
        "orx",
        MFnUnitAttribute::kAngle,
        0.0,
        &status);

    outRotateY = u_outRotAttr.create(
        "outRotateY",
        "ory",
        MFnUnitAttribute::kAngle,
        0.0,
        &status);

    outRotateZ = u_outRotAttr.create(
        "outRotateZ",
        "orz",
        MFnUnitAttribute::kAngle,
        0.0,
        &status);

        
    MFnNumericAttribute n_outRotAttr;
    outRotate = n_outRotAttr.create(
        "outRotate",
        "or",
        outRotateX,
        outRotateY,
        outRotateZ,
        &status);

    n_outRotAttr.setWritable(false);
    n_outRotAttr.setStorable(false);

    addAttribute(outRotate);

    //--------------------------------------------------
    // affects
    //--------------------------------------------------

    attributeAffects(inputT, outRotate);

    attributeAffects(keys, outRotate);
    attributeAffects(keyT, outRotate);
    attributeAffects(keyRotate, outRotate);

    attributeAffects(keyRotateX, outRotate);
    attributeAffects(keyRotateY, outRotate);
    attributeAffects(keyRotateZ, outRotate);

    return MS::kSuccess;
}


MStatus SDKRotate::compute(
    const MPlug& plug,
    MDataBlock& data)
{
    if (
        plug != outRotate &&
        plug.parent() != outRotate)
    {
        return MS::kUnknownParameter;
    }

    //------------------------------------------------------
    // input t
    //------------------------------------------------------

    const double t =
        data.inputValue(inputT).asDouble();

    //------------------------------------------------------
    // keys
    //------------------------------------------------------

    MArrayDataHandle keysHandle =
        data.inputArrayValue(keys);

    const unsigned int numKeys =
        keysHandle.elementCount();

    if (numKeys < 2)
    {
        return MS::kFailure;
    }

    struct Key
    {
        double t;
        MEulerRotation euler;
        MQuaternion q;
    };

    std::vector<Key> keyData;
    keyData.reserve(numKeys);

    for (unsigned int i = 0; i < numKeys; ++i)
    {
        keysHandle.jumpToArrayElement(i);

        MDataHandle keyHandle =
            keysHandle.inputValue();

        const double keyT_ =
            keyHandle.child(keyT).asDouble();

        const double rx =
            keyHandle
                .child(keyRotate)
                .child(keyRotateX)
                .asAngle()
                .asRadians();

        const double ry =
            keyHandle
                .child(keyRotate)
                .child(keyRotateY)
                .asAngle()
                .asRadians();

        const double rz =
            keyHandle
                .child(keyRotate)
                .child(keyRotateZ)
                .asAngle()
                .asRadians();

        MEulerRotation euler(
            rx,
            ry,
            rz
        );

        keyData.push_back(
        {
            keyT_,
            euler,
            euler.asQuaternion()
        });
    }

    //------------------------------------------------------
    // Output
    //------------------------------------------------------

    auto setOutput =
        [&](const MEulerRotation& result)
    {
        MDataHandle outHandleX =
            data.outputValue(outRotateX);

        outHandleX.setMAngle(
            MAngle(
                result.x,
                MAngle::kRadians
            )
        );

        MDataHandle outHandleY =
            data.outputValue(outRotateY);

        outHandleY.setMAngle(
            MAngle(
                result.y,
                MAngle::kRadians
            )
        );

        MDataHandle outHandleZ =
            data.outputValue(outRotateZ);

        outHandleZ.setMAngle(
            MAngle(
                result.z,
                MAngle::kRadians
            )
        );

        if (plug == outRotate)
        {
            MDataHandle outHandle =
                data.outputValue(outRotate);

            outHandle
                .child(outRotateX)
                .setMAngle(
                    MAngle(
                        result.x,
                        MAngle::kRadians
                    )
                );

            outHandle
                .child(outRotateY)
                .setMAngle(
                    MAngle(
                        result.y,
                        MAngle::kRadians
                    )
                );

            outHandle
                .child(outRotateZ)
                .setMAngle(
                    MAngle(
                        result.z,
                        MAngle::kRadians
                    )
                );

            outHandle.setClean();
        }

        data.setClean(plug);
    };

    //------------------------------------------------------
    // Clamp
    //------------------------------------------------------

    if (t <= keyData.front().t)
    {
        setOutput(
            keyData.front().euler
        );

        return MS::kSuccess;
    }

    if (t >= keyData.back().t)
    {
        setOutput(
            keyData.back().euler
        );

        return MS::kSuccess;
    }

    //------------------------------------------------------
    // Exact key
    //------------------------------------------------------

    constexpr double KEY_T_EPSILON = 1e-10;

    for (const Key& key : keyData)
    {
        if (
            std::abs(t - key.t)
            <= KEY_T_EPSILON)
        {
            setOutput(
                key.euler
            );

            return MS::kSuccess;
        }
    }

    //------------------------------------------------------
    // Search interval
    //------------------------------------------------------

    unsigned int lowerIndex = 0;
    unsigned int upperIndex = 1;

    for (
        unsigned int i = 0;
        i < numKeys - 1;
        ++i)
    {
        if (
            t >= keyData[i].t &&
            t <= keyData[i + 1].t)
        {
            lowerIndex = i;
            upperIndex = i + 1;
            break;
        }
    }

    const Key& k0 =
        keyData[lowerIndex];

    const Key& k1 =
        keyData[upperIndex];

    //------------------------------------------------------
    // local t
    //------------------------------------------------------

    const double localT =
        (t - k0.t) /
        (k1.t - k0.t);

    //------------------------------------------------------
    // Quaternion SLERP
    //------------------------------------------------------

    MQuaternion q0 = k0.q;
    MQuaternion q1 = k1.q;

    const double dot =
        q0.x * q1.x +
        q0.y * q1.y +
        q0.z * q1.z +
        q0.w * q1.w;

    // shortest path
    if (dot < 0.0)
    {
        q1 = -q1;
    }

    MQuaternion resultQ =
        slerp(
            q0,
            q1,
            localT
        );

    resultQ.normalizeIt();

    //------------------------------------------------------
    // Quaternion -> Euler
    //------------------------------------------------------

    MEulerRotation resultEuler =
        resultQ.asEulerRotation();

    //------------------------------------------------------
    // Output
    //------------------------------------------------------

    setOutput(resultEuler);

    return MS::kSuccess;
}