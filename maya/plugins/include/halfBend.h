#pragma once

#include <maya/MPxNode.h>
#include <maya/MTypes.h>

class HalfBend : public MPxNode
{
public:
    HalfBend() = default;
    ~HalfBend() override = default;

    static void* creator();
    static MStatus initialize();

    MStatus compute(
        const MPlug& plug,
        MDataBlock& data
    ) override;

    SchedulingType schedulingType() const override
    {
        return kParallel;
    }

public:
    static MTypeId id;

    // Input
    static MObject rotate;
    static MObject rotateX;
    static MObject rotateY;
    static MObject rotateZ;

    static MObject twistAxis;
    static MObject twist;
    static MObject weight;

    // Output
    static MObject outRotate;
    static MObject outRotateX;
    static MObject outRotateY;
    static MObject outRotateZ;
};
