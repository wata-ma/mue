#define _USE_MATH_DEFINES
#include <array>
#include <algorithm>
#include <cmath>

#include <maya/MFnUnitAttribute.h>
#include <maya/MAngle.h>
#include <maya/MVector.h>
#include <maya/MQuaternion.h>
#include <maya/MMatrix.h>
#include <maya/MTransformationMatrix.h>
#include <maya/MEulerRotation.h>
#include <maya/MFnEnumAttribute.h>

#include "ikTwoBone.h"

// input
MObject IkTwoBone::translateRoot;
MObject IkTwoBone::translateEff;
MObject IkTwoBone::translatePv;
MObject IkTwoBone::lenUp;
MObject IkTwoBone::lenLow;


MObject IkTwoBone::primaryAxis;
MObject IkTwoBone::secondaryAxis;

// output
MObject IkTwoBone::rotateRoot;
MObject IkTwoBone::rotateRootX;
MObject IkTwoBone::rotateRootY;
MObject IkTwoBone::rotateRootZ;
MObject IkTwoBone::rotateLow;
MObject IkTwoBone::rotateLowX;
MObject IkTwoBone::rotateLowY;
MObject IkTwoBone::rotateLowZ;

IkTwoBone::IkTwoBone() {}
IkTwoBone::~IkTwoBone() {}

void* IkTwoBone::creator()
{
	return new IkTwoBone();
}

MStatus IkTwoBone::initialize()
{
	// create attr
	{
		MFnNumericAttribute nAttr;
		translateRoot = nAttr.create("translateRoot", "tup", MFnNumericData::k3Double);
		nAttr.setWritable(true);
		nAttr.setReadable(true);
		nAttr.setStorable(true);

		translateEff = nAttr.create("translateEff", "teff", MFnNumericData::k3Double);
		nAttr.setWritable(true);
		nAttr.setReadable(true);
		nAttr.setStorable(true);

		translatePv = nAttr.create("translatePv", "tpv", MFnNumericData::k3Double);
		nAttr.setWritable(true);
		nAttr.setReadable(true);
		nAttr.setStorable(true);

		lenUp = nAttr.create("lengthUp", "lenup", MFnNumericData::kDouble, 1.0);
		nAttr.setWritable(true);
		nAttr.setReadable(true);
		nAttr.setStorable(true);

		lenLow = nAttr.create("lengthLow", "lenlow", MFnNumericData::kDouble, 1.0);
		nAttr.setWritable(true);
		nAttr.setReadable(true);
		nAttr.setStorable(true);




		// TODO: vector を渡す
		MFnEnumAttribute eAttr;
		primaryAxis = eAttr.create("primaryAxis", "pa");
		eAttr.setWritable(true);
		eAttr.setReadable(true);
		eAttr.setStorable(true);
		eAttr.addField("+ X", 0);
		eAttr.addField("- X", 1);

		MFnEnumAttribute sec_eAttr;
		secondaryAxis = sec_eAttr.create("secondaryAxis", "sa");
		sec_eAttr.setWritable(true);
		sec_eAttr.setReadable(true);
		sec_eAttr.setStorable(true);
		sec_eAttr.addField("+ Y", 0);
		sec_eAttr.addField("- Y", 1);
		sec_eAttr.addField("+ Z", 2);
		sec_eAttr.addField("- Z", 3);


		// output

		MFnUnitAttribute rotRootAttr;
		rotateRootX = rotRootAttr.create("rotateRootX", "rrootx", MFnUnitAttribute::kAngle, 0.0);
		rotateRootY = rotRootAttr.create("rotateRootY", "rrooty", MFnUnitAttribute::kAngle, 0.0);
		rotateRootZ = rotRootAttr.create("rotateRootZ", "rrootz", MFnUnitAttribute::kAngle, 0.0);
		MFnNumericAttribute rotRootParentAttr;
		rotateRoot = rotRootParentAttr.create("rotateRoot", "rroot", rotateRootX, rotateRootY, rotateRootZ); // type がdouble になる
		rotRootParentAttr.setWritable(false);
		rotRootParentAttr.setStorable(false);


		MFnUnitAttribute rotLowAttr;
		rotateLowX = rotLowAttr.create("rotateMidX", "rmidx", MFnUnitAttribute::kAngle, 0.0);
		rotateLowY = rotLowAttr.create("rotateMidY", "rmidy", MFnUnitAttribute::kAngle, 0.0);
		rotateLowZ = rotLowAttr.create("rotateMidZ", "rmidz", MFnUnitAttribute::kAngle, 0.0);
		MFnNumericAttribute rotLowParentAttr;
		rotateLow = rotLowParentAttr.create("rotateMid", "rmid", rotateLowX, rotateLowY, rotateLowZ); // type がdouble になる
		rotLowParentAttr.setWritable(false);
		rotLowParentAttr.setStorable(false);
	}
	// add attr
	{
		addAttribute(translateRoot);
		addAttribute(translateEff);
		addAttribute(translatePv);
		addAttribute(lenUp);
		addAttribute(lenLow);
		
		addAttribute(primaryAxis);
		addAttribute(secondaryAxis);
		// output
		addAttribute(rotateRoot);
		addAttribute(rotateRootX);
		addAttribute(rotateRootY);
		addAttribute(rotateRootZ);
		addAttribute(rotateLow);
		addAttribute(rotateLowX);
		addAttribute(rotateLowY);
		addAttribute(rotateLowZ);
	}
	// attr affects
	{
		// translate
		{
			attributeAffects(translateRoot, rotateRoot);
			attributeAffects(translateRoot, rotateRootX);
			attributeAffects(translateRoot, rotateRootY);
			attributeAffects(translateRoot, rotateRootZ);
			attributeAffects(translateRoot, rotateLow);
			attributeAffects(translateRoot, rotateLowX);
			attributeAffects(translateRoot, rotateLowY);
			attributeAffects(translateRoot, rotateLowZ);

			attributeAffects(translateEff, rotateRoot);
			attributeAffects(translateEff, rotateRootX);
			attributeAffects(translateEff, rotateRootY);
			attributeAffects(translateEff, rotateRootZ);
			attributeAffects(translateEff, rotateLow);
			attributeAffects(translateEff, rotateLowX);
			attributeAffects(translateEff, rotateLowY);
			attributeAffects(translateEff, rotateLowZ);

			attributeAffects(translatePv, rotateRoot);
			attributeAffects(translatePv, rotateRootX);
			attributeAffects(translatePv, rotateRootY);
			attributeAffects(translatePv, rotateRootZ);
			attributeAffects(translatePv, rotateLow);
			attributeAffects(translatePv, rotateLowX);
			attributeAffects(translatePv, rotateLowY);
			attributeAffects(translatePv, rotateLowZ);
		}
		// len
		{
			attributeAffects(lenUp, rotateRoot);
			attributeAffects(lenUp, rotateRootX);
			attributeAffects(lenUp, rotateRootY);
			attributeAffects(lenUp, rotateRootZ);
			attributeAffects(lenUp, rotateLow);
			attributeAffects(lenUp, rotateLowX);
			attributeAffects(lenUp, rotateLowY);
			attributeAffects(lenUp, rotateLowZ);

			attributeAffects(lenLow, rotateRoot);
			attributeAffects(lenLow, rotateRootX);
			attributeAffects(lenLow, rotateRootY);
			attributeAffects(lenLow, rotateRootZ);
			attributeAffects(lenLow, rotateLow);
			attributeAffects(lenLow, rotateLowX);
			attributeAffects(lenLow, rotateLowY);
			attributeAffects(lenLow, rotateLowZ);
		}

		// rotate offset low
	

		// enum
		{
			attributeAffects(primaryAxis, rotateRoot);
			attributeAffects(primaryAxis, rotateRootX);
			attributeAffects(primaryAxis, rotateRootY);
			attributeAffects(primaryAxis, rotateRootZ);
			attributeAffects(primaryAxis, rotateLow);
			attributeAffects(primaryAxis, rotateLowX);
			attributeAffects(primaryAxis, rotateLowY);
			attributeAffects(primaryAxis, rotateLowZ);

			attributeAffects(secondaryAxis, rotateRoot);
			attributeAffects(secondaryAxis, rotateRootX);
			attributeAffects(secondaryAxis, rotateRootY);
			attributeAffects(secondaryAxis, rotateRootZ);
			attributeAffects(secondaryAxis, rotateLow);
			attributeAffects(secondaryAxis, rotateLowX);
			attributeAffects(secondaryAxis, rotateLowY);
			attributeAffects(secondaryAxis, rotateLowZ);
		}
	}
	return MS::kSuccess;
}

MStatus IkTwoBone::compute(const MPlug& plug, MDataBlock& data)
{
	if (plug != rotateRoot && plug != rotateRootX && plug != rotateRootY && plug != rotateRootZ && 
		plug != rotateLow && plug != rotateLowX && plug != rotateLowY && plug != rotateLowZ) {
		return MS::kUnknownParameter;
	}

	MDataHandle inHTranslateRoot = data.inputValue(translateRoot);
	MDataHandle inHTranslateEff = data.inputValue(translateEff);
	MDataHandle inHTranslatePv = data.inputValue(translatePv);

	MVector upPosVec = inHTranslateRoot.asVector();
	MVector effPosVec = inHTranslateEff.asVector();
	MVector pvPosVec = inHTranslatePv.asVector();
	MVector upToEffVec;
	MDataHandle inH_primaryAxis = data.inputValue(primaryAxis);
	short primaryAxisValue = inH_primaryAxis.asShort();

	if (primaryAxisValue == 0){
		upToEffVec= effPosVec - upPosVec;
	}
	else if (primaryAxisValue == 1){
			upToEffVec = -(effPosVec - upPosVec);
		}

	double lenRootToEff = upToEffVec.length();

	double _lenUp = data.inputValue(lenUp).asDouble();
	double _lenLow = data.inputValue(lenLow).asDouble();
	if (_lenUp <= 0 || _lenLow <= 0 || lenRootToEff <= 0) {
		return MS::kFailure;
	}

	// rotate up
	// get rotate plane mat

	MVector vecRootToPv = pvPosVec - upPosVec;
	MVector upToEffNormVec = upToEffVec.normal();
	MVector yVec;

	if (primaryAxisValue == 0) {
		yVec = upToEffNormVec ^ vecRootToPv.normal();	
	}
	else if (primaryAxisValue == 1) {
		yVec = (vecRootToPv ^ upToEffNormVec).normal();
	}


	MVector zVec = upToEffNormVec ^ yVec;

	std::array<std::array<double, 4>, 4> _aimMat;

	MDataHandle inH_secondaryAxis = data.inputValue(secondaryAxis);
	short secondaryAxisValue = inH_secondaryAxis.asShort();

	// positive y
	if (secondaryAxisValue == 0)
	{
		_aimMat = { {
		{ upToEffNormVec.x, upToEffNormVec.y, upToEffNormVec.z, 0.0 },
		{ yVec.x,			yVec.y,			  yVec.z,			0.0 },
		{ zVec.x,			zVec.y,			  zVec.z,			0.0 },
		{ upPosVec.x,		upPosVec.y,		  upPosVec.z,		1.0 }
		} };
	}
	
	// negative y
	else if (secondaryAxisValue == 1)
	{
		_aimMat = { {
		{ upToEffNormVec.x, upToEffNormVec.y,	upToEffNormVec.z,	0.0 },
		{ -yVec.x,			-yVec.y,			-yVec.z,			0.0 },
		{ zVec.x,			zVec.y,				zVec.z,				0.0 },
		{ upPosVec.x,		upPosVec.y,			upPosVec.z,			1.0 }
		} };
	}
	else if (secondaryAxisValue == 2)
	{
		_aimMat = { {
		{ upToEffNormVec.x, upToEffNormVec.y, upToEffNormVec.z, 0.0 },
		{ -zVec.x,			-zVec.y,			  -zVec.z,			0.0 },
		{ yVec.x,			yVec.y,			  yVec.z,			0.0 },
		{ upPosVec.x,		upPosVec.y,		  upPosVec.z,		1.0 }
		} };
	}
	
	else if (secondaryAxisValue == 3)
	{
		_aimMat = { {
		{ upToEffNormVec.x, upToEffNormVec.y, upToEffNormVec.z, 0.0 },
		{ zVec.x,			zVec.y,			  zVec.z,			0.0 },
		{ yVec.x,			yVec.y,			  yVec.z,			0.0 },
		{ upPosVec.x,		upPosVec.y,		  upPosVec.z,		1.0 }
		} };
	}

	MMatrix aimMat;
	for (unsigned int i = 0; i < 4; ++i) {
		for (unsigned int j = 0; j < 4; ++j) {
			aimMat[i][j] = _aimMat[i][j];
		}
	}

	// get ik mat
	double _rotateRoot = 0.0;
	double _lenArm = _lenUp + _lenLow;
	if (lenRootToEff < _lenArm) {
		_rotateRoot = acos((_lenUp * _lenUp + lenRootToEff * lenRootToEff - _lenLow * _lenLow) / (2 * _lenUp * lenRootToEff));
		if (isnan(_rotateRoot) == true) _rotateRoot = 0.0;

	}
	MQuaternion upQuat;
	MMatrix upPlaneRotMat = upQuat.setAxisAngle(yVec, _rotateRoot).asMatrix();

	// get up rot
	MMatrix upRotMat = aimMat * upPlaneRotMat;
	MTransformationMatrix upRotTransform(upRotMat);
	double rotX = upRotTransform.eulerRotation().x;
	double rotY = upRotTransform.eulerRotation().y;
	double rotZ = upRotTransform.eulerRotation().z;
	MEulerRotation upEulerRot;
	upEulerRot.setValue(rotX, rotY, rotZ);

	// add offset to up rot


	MEulerRotation resultRootRot = upEulerRot;

	// rotate low
	double _rotateLow;
	MEulerRotation _lowRot;
	// これなきゃだめ
	if (lenRootToEff > _lenArm) {
		_rotateRoot = 0.0;
		_rotateLow = 0.0;
		_lowRot.setValue(0.0, 0.0, 0.0);
	}
	if (lenRootToEff < _lenArm) {
		_rotateLow = acos((_lenUp * _lenUp + _lenLow * _lenLow - lenRootToEff * lenRootToEff) / (2 * _lenUp * _lenLow));
		if (isnan(_rotateLow) == true) _rotateLow = 0.0;
		_rotateLow = _rotateLow - M_PI;

		MQuaternion lowQuat;
		MVector yVector;
		if (secondaryAxisValue == 0)
		{
			yVector.x = 0.0;
			yVector.y = 1.0;
			yVector.z = 0.0;
		}
		else if (secondaryAxisValue == 1)
		{
			yVector.x = 0.0;
			yVector.y = -1.0;
			yVector.z = 0.0;
		}
		else if (secondaryAxisValue == 2)
		{
			yVector.x = 0.0;
			yVector.y = 0.0;
			yVector.z = 1.0;
		}
		else if (secondaryAxisValue == 3)
		{
			yVector.x = 0.0;
			yVector.y = 0.0;
			yVector.z = -1.0;
		}
		lowQuat.setAxisAngle(yVector, _rotateLow);
		_lowRot = lowQuat.asEulerRotation();
	}

	// add offset to low rot
	MEulerRotation resultLowRot = _lowRot;




	// output

	MDataHandle outputHandleX = data.outputValue(rotateRootX);
	MAngle x(resultRootRot.x, MAngle::kRadians);
	outputHandleX.setMAngle(x);
	//outputHandleX.setClean();

	MDataHandle outputHandleY = data.outputValue(rotateRootY);
	MAngle y(resultRootRot.y, MAngle::kRadians);
	outputHandleY.setMAngle(y);
	//outputHandleY.setClean();

	MDataHandle outputHandleZ = data.outputValue(rotateRootZ);
	MAngle z(resultRootRot.z, MAngle::kRadians);
	outputHandleZ.setMAngle(z);
	//outputHandleZ.setClean();

	if (plug == rotateRoot) {
		MDataHandle outputHandleX = data.outputValue(rotateRootX);
		MAngle x(resultRootRot.x, MAngle::kRadians);
		outputHandleX.setMAngle(x);
	//	outputHandleX.setClean();

		MDataHandle outputHandleY = data.outputValue(rotateRootY);
		MAngle y(resultRootRot.y, MAngle::kRadians);
		outputHandleY.setMAngle(y);
	//	outputHandleY.setClean();

		MDataHandle outputHandleZ = data.outputValue(rotateRootZ);
		MAngle z(resultRootRot.z, MAngle::kRadians);
		outputHandleZ.setMAngle(z);
	//	outputHandleZ.setClean();
	}


	MDataHandle h_rotateLowX = data.outputValue(rotateLowX);
	MAngle x_low(resultLowRot.x, MAngle::kRadians);
	h_rotateLowX.setMAngle(x_low);
	//h_rotateLowX.setClean();

	MDataHandle h_rotateLowY = data.outputValue(rotateLowY);
	MAngle y_low(resultLowRot.y, MAngle::kRadians);
	h_rotateLowY.setMAngle(y_low);
	//h_rotateLowY.setClean();

	MDataHandle h_rotateLowZ = data.outputValue(rotateLowZ);
	MAngle z_low(resultLowRot.z, MAngle::kRadians);
	h_rotateLowZ.setMAngle(z_low);
	//h_rotateLowZ.setClean();

	if (plug == rotateLow) {
		MDataHandle h_rotateLowX = data.outputValue(rotateLowX);
		MAngle x_low(resultLowRot.x, MAngle::kRadians);
		h_rotateLowX.setMAngle(x_low);
	//	h_rotateLowX.setClean();

		MDataHandle h_rotateLowY = data.outputValue(rotateLowY);
		MAngle y_low(resultLowRot.y, MAngle::kRadians);
		h_rotateLowY.setMAngle(y_low);
	//	h_rotateLowY.setClean();

		MDataHandle h_rotateLowZ = data.outputValue(rotateLowZ);
		MAngle z(resultLowRot.z, MAngle::kRadians);
		h_rotateLowZ.setMAngle(z_low);
	//	h_rotateLowZ.setClean();
	}
	data.setClean(plug);
	return MS::kSuccess;
}

