#include <cmath>
#include <algorithm>
#include <maya/MTypeId.h>
#include <maya/MDataBlock.h>
#include <maya/MDataHandle.h>
#include <maya/MFnEnumAttribute.h>
#include <maya/MFnUnitAttribute.h>
#include <maya/MFnNumericAttribute.h>
#include <maya/MAngle.h>
#include <maya/MEulerRotation.h>
#include <maya/MQuaternion.h>
#include <maya/MVector.h>

#include "bendDriver.h"

MObject BendDriver::bendMode;
MObject BendDriver::rotate;
MObject BendDriver::rotateX;
MObject BendDriver::rotateY;
MObject BendDriver::rotateZ;
MObject BendDriver::axisOrient;
MObject BendDriver::axisOrientX;
MObject BendDriver::axisOrientY;
MObject BendDriver::axisOrientZ;

MObject BendDriver::outBendH;
MObject BendDriver::outBendV;

BendDriver::BendDriver() {}
BendDriver::~BendDriver() {}

void* BendDriver::creator()
{
	return new BendDriver();
}

MStatus BendDriver::initialize()
{

{    // bend mode
    MFnEnumAttribute enumAttr;
    bendMode = enumAttr.create("bendMode", "bm", 0);
    enumAttr.addField("Full Rotation", 0);
    enumAttr.addField("Swing Only", 1);
}

{	// create
    MFnUnitAttribute inAttr_rotate;
	rotateX = inAttr_rotate.create("rotateX", "rx", MFnUnitAttribute::kAngle, 0.0);
	rotateY = inAttr_rotate.create("rotateY", "ry", MFnUnitAttribute::kAngle, 0.0);
	rotateZ = inAttr_rotate.create("rotateZ", "rz", MFnUnitAttribute::kAngle, 0.0);
	MFnNumericAttribute inAttr_rotateParent;
	rotate = inAttr_rotateParent.create("rotate", "r", rotateX, rotateY, rotateZ);

	MFnUnitAttribute inAttr_axisOrient;
	axisOrientX = inAttr_axisOrient.create("axisOrientX", "aox", MFnUnitAttribute::kAngle, 0.0);
	axisOrientY = inAttr_axisOrient.create("axisOrientY", "aoy", MFnUnitAttribute::kAngle, 0.0);
	axisOrientZ = inAttr_axisOrient.create("axisOrientZ", "aoz", MFnUnitAttribute::kAngle, 0.0);
	MFnNumericAttribute inAttr_axisOrientParent;
	axisOrient = inAttr_axisOrientParent.create("axisOrient", "ao", axisOrientX, axisOrientY, axisOrientZ);

	MFnNumericAttribute outAttr;
	outBendH = outAttr.create("outBendH", "obh", MFnNumericData::kDouble, 0.0);
	outAttr.setWritable(false);
	outAttr.setStorable(false);
    outBendV = outAttr.create("outBendV", "obv", MFnNumericData::kDouble, 0.0);
	outAttr.setWritable(false);
	outAttr.setStorable(false);}

{	// add
    addAttribute(bendMode);

    addAttribute(rotate);
	addAttribute(rotateX);
	addAttribute(rotateY);
	addAttribute(rotateZ);

	addAttribute(axisOrient);
	addAttribute(axisOrientX);
	addAttribute(axisOrientY);
	addAttribute(axisOrientZ);

	addAttribute(outBendH);
	addAttribute(outBendV);}

{	// affects
    attributeAffects(bendMode, outBendH);
    attributeAffects(bendMode, outBendV);

    attributeAffects(rotate, outBendH);
	attributeAffects(rotate, outBendV);
	attributeAffects(rotateX, outBendH);
	attributeAffects(rotateX, outBendV);
	attributeAffects(rotateY, outBendH);
	attributeAffects(rotateY, outBendV);
	attributeAffects(rotateZ, outBendH);
	attributeAffects(rotateZ, outBendV);

	attributeAffects(axisOrient, outBendH);
	attributeAffects(axisOrient, outBendV);
	attributeAffects(axisOrientX, outBendH);
	attributeAffects(axisOrientX, outBendV);
	attributeAffects(axisOrientY, outBendH);
	attributeAffects(axisOrientY, outBendV);
	attributeAffects(axisOrientZ, outBendH);
	attributeAffects(axisOrientZ, outBendV);}
	return MS::kSuccess;
}

MStatus BendDriver::compute(const MPlug& plug, MDataBlock& data)
{
    if (plug != outBendH && plug != outBendV)
    {
        return MStatus::kUnknownParameter;
    }

    MStatus status;

    // Rotate
    double rx = data.inputValue(rotateX, &status).asAngle().asRadians();
    double ry = data.inputValue(rotateY, &status).asAngle().asRadians();
    double rz = data.inputValue(rotateZ, &status).asAngle().asRadians();

    // Axis Orient
    double aox = data.inputValue(axisOrientX, &status).asAngle().asRadians();
    double aoy = data.inputValue(axisOrientY, &status).asAngle().asRadians();
    double aoz = data.inputValue(axisOrientZ, &status).asAngle().asRadians();

    // Euler to Quaternion
    MEulerRotation euler_rotate(rx, ry, rz, MEulerRotation::kXYZ);
    MQuaternion q_rotate = euler_rotate.asQuaternion();

    MEulerRotation e_axisOrient(aox, aoy, aoz, MEulerRotation::kXYZ);
    MQuaternion q_axisOrient = e_axisOrient.asQuaternion();

    // Apply Axis Orient
    MQuaternion q_corrected =
        q_axisOrient * q_rotate * q_axisOrient.inverse();

    short mode = data.inputValue(bendMode).asShort();

    MQuaternion q_bend = q_corrected;
    q_bend.normalizeIt();

    // Swing Only
    if (mode == 1)
    {
        double len = std::hypot(q_bend.x, q_bend.w);

        if (len > 1e-10)
        {
            MQuaternion q_twist(
                q_bend.x / len,
                0.0,
                0.0,
                q_bend.w / len
            );

            q_bend = q_twist.inverse() * q_bend;
            q_bend.normalizeIt();
        }
    }

    // Quaternion の符号を統一
    if (q_bend.w < 0.0)
    {
        q_bend = -q_bend;
    }

    // Axis-Angle
    MVector axis(0.0, 1.0, 0.0);
    double angle = 0.0;

    q_bend.getAxisAngle(axis, angle);

    constexpr double radToDeg =
        180.0 / 3.14159265358979323846;

    double bendH = angle * axis.y * radToDeg;
    double bendV = angle * axis.z * radToDeg;

    // Output
    if (plug == outBendV)
    {
        MDataHandle outHandle = data.outputValue(outBendV);
        outHandle.setDouble(bendV);
    }
    else if (plug == outBendH)
    {
        MDataHandle outHandle = data.outputValue(outBendH);
        outHandle.setDouble(bendH);
    }

    data.setClean(plug);
    return MS::kSuccess;
}
