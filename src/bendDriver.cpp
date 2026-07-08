#include <algorithm>
#include <maya/MTypeId.h>
#include <maya/MDataBlock.h>
#include <maya/MDataHandle.h>
#include <maya/MFnUnitAttribute.h>
#include <maya/MFnNumericAttribute.h>
#include <maya/MAngle.h>
#include <maya/MEulerRotation.h>
#include <maya/MQuaternion.h>
#include <maya/MVector.h>

#include "bendDriver.h"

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
	if (plug == outBendH && plug == outBendV)
	{
		return MStatus::kUnknownParameter;
	}
    
    MStatus status;
    // get
    // rotate
    MDataHandle hRx = data.inputValue(rotateX, &status);
    double rx = hRx.asAngle().asRadians();

    MDataHandle hRy = data.inputValue(rotateY, &status);
    double ry = hRy.asAngle().asRadians();

    MDataHandle hRz = data.inputValue(rotateZ, &status);
    double rz = hRz.asAngle().asRadians();

    // axisOrient
    MDataHandle h_axisOrientX = data.inputValue(axisOrientX, &status);
    double value_axisOrientX = h_axisOrientX.asAngle().asRadians();

    MDataHandle h_axisOrientY = data.inputValue(axisOrientY, &status);
    double value_axisOrientY = h_axisOrientY.asAngle().asRadians();

    MDataHandle h_axisOrientZ = data.inputValue(axisOrientZ, &status);
    double value_axisOrientZ = h_axisOrientZ.asAngle().asRadians();

    MEulerRotation euler_rotate(rx, ry, rz, MEulerRotation::kXYZ);
    MQuaternion q_rotate = euler_rotate.asQuaternion();

    MEulerRotation euler_axisOrient(value_axisOrientX, value_axisOrientY, value_axisOrientZ);
    MQuaternion q_axisOrient = euler_axisOrient.asQuaternion();

    // compute
    MQuaternion qInv_axisOrient = q_axisOrient.inverse();
    MQuaternion qRelative_axisOrient = qInv_axisOrient * q_rotate;

    MVector xAxis(1.0, 0.0, 0.0);
    MVector xAxisRotated = xAxis.rotateBy(qRelative_axisOrient);
    MVector xAxisAdjusted = xAxisRotated.rotateBy(q_axisOrient);


	auto clamp = [](double v)
	{
		return std::max(-1.0, std::min(1.0, v));
	};
	double x = xAxisAdjusted.x;
	double y = clamp(xAxisAdjusted.y);
	double z = clamp(xAxisAdjusted.z);;
	double bendV = atan2(y, x + 1) * 2 * (180.0 / 3.14159265359);
	double bendH = atan2(-z, x + 1) * 2 * (180.0 / 3.14159265359);
   // output
	if (plug == outBendV)
	{
		MDataHandle outH_bendV = data.outputValue(outBendV);
		outH_bendV.setDouble(bendV);
	}
	else if (plug == outBendH)
	{
		MDataHandle outH_bendH = data.outputValue(outBendH);
		outH_bendH.setDouble(bendH);
    }
	data.setClean(plug);
	return MStatus::kSuccess;
}
