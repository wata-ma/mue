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
MObject IkTwoBone::upVector;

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

		MFnEnumAttribute eAttr_pa;
		primaryAxis = eAttr_pa.create("primaryAxis", "pa");
		eAttr_pa.setWritable(true);
		eAttr_pa.setReadable(true);
		eAttr_pa.setStorable(true);
		eAttr_pa.addField("positive X", 0);
		eAttr_pa.addField("negative X", 1);

		// TODO: vector を渡す
		MFnEnumAttribute eAttr;
		upVector = eAttr.create("secondaryAxis", "sa");
		eAttr.setWritable(true);
		eAttr.setReadable(true);
		eAttr.setStorable(true);
		//eAttr.setKeyable(true);
		eAttr.addField("negative Z", 0);
		eAttr.addField("positive Z", 1);
		eAttr.addField("negative Y", 2);
		eAttr.addField("positive Y", 3);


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
		addAttribute(upVector);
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
			attributeAffects(upVector, rotateRoot);
			attributeAffects(upVector, rotateRootX);
			attributeAffects(upVector, rotateRootY);
			attributeAffects(upVector, rotateRootZ);
			attributeAffects(upVector, rotateLow);
			attributeAffects(upVector, rotateLowX);
			attributeAffects(upVector, rotateLowY);
			attributeAffects(upVector, rotateLowZ);

			attributeAffects(primaryAxis, rotateRoot);
			attributeAffects(primaryAxis, rotateRootX);
			attributeAffects(primaryAxis, rotateRootY);
			attributeAffects(primaryAxis, rotateRootZ);
			attributeAffects(primaryAxis, rotateLow);
			attributeAffects(primaryAxis, rotateLowX);
			attributeAffects(primaryAxis, rotateLowY);
			attributeAffects(primaryAxis, rotateLowZ);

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
	MVector upToEffVec = effPosVec - upPosVec;
	double lenRootToEff = upToEffVec.length();

	double _lenUp = data.inputValue(lenUp).asDouble();
	double _lenLow = data.inputValue(lenLow).asDouble();
	if (_lenUp <= 0 || _lenLow <= 0 || lenRootToEff <= 0) {
		return MS::kFailure;
	}

	// rotate up
	// get aim mat
	// positive y, positive z, negative y, negative zの四択
	MDataHandle inH_upVector = data.inputValue(upVector);
	unsigned int upVectorValue = inH_upVector.asInt();

	MVector upToEffNormVec = upToEffVec.normal();
	MVector aim = upToEffNormVec; // X 軸（例）
	MVector vecRootToPv = pvPosVec - upPosVec;		
	MVector upCandidate = vecRootToPv.normal();
	MVector yVec = aim ^ upCandidate;
	if (yVec.length() < 1e-6) {
		// degenerate: choose world up or enum-based up
		if (upVectorValue == 0) yVec = MVector(0,1,0);
		else if (upVectorValue == 1) yVec = MVector(0,-1,0);
		else yVec = MVector(0,0,1);
	} 
	yVec.normalize();
	MVector zVec = aim ^ yVec;
	zVec.normalize();

	//------------------------------------------------------
	// solver basis
	//------------------------------------------------------

	MMatrix solverBasis;

	solverBasis[0][0] = aim.x;
	solverBasis[0][1] = aim.y;
	solverBasis[0][2] = aim.z;
	solverBasis[0][3] = 0.0;

	solverBasis[1][0] = yVec.x;
	solverBasis[1][1] = yVec.y;
	solverBasis[1][2] = yVec.z;
	solverBasis[1][3] = 0.0;

	solverBasis[2][0] = zVec.x;
	solverBasis[2][1] = zVec.y;
	solverBasis[2][2] = zVec.z;
	solverBasis[2][3] = 0.0;

	solverBasis[3][0] = upPosVec.x;
	solverBasis[3][1] = upPosVec.y;
	solverBasis[3][2] = upPosVec.z;
	solverBasis[3][3] = 1.0;

	//------------------------------------------------------
	// primary axis offset
	//------------------------------------------------------

	MMatrix primaryOffset;
	primaryOffset.setToIdentity();

	unsigned int primaryAxisValue = data.inputValue(primaryAxis).asInt();

	if (primaryAxisValue == 1) // negative X
	{
		primaryOffset[0][0] = -1.0;
		primaryOffset[1][1] =  1.0;
		primaryOffset[2][2] = -1.0;
		primaryOffset[3][3] =  1.0;
	}

	//------------------------------------------------------
	// final aim matrix
	//------------------------------------------------------

	MMatrix aimMat = primaryOffset * solverBasis;


	// get rotate plane ik mat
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
		if (upVectorValue == 0)
		{
			yVector.x = 0.0;
			yVector.y = 1.0;
			yVector.z = 0.0;
		}
		else if (upVectorValue == 1)
		{
			yVector.x = 0.0;
			yVector.y = -1.0;
			yVector.z = 0.0;
		}
		else if (upVectorValue == 2)
		{
			yVector.x = 0.0;
			yVector.y = 0.0;
			yVector.z = 1.0;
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
	outputHandleX.setClean();

	MDataHandle outputHandleY = data.outputValue(rotateRootY);
	MAngle y(resultRootRot.y, MAngle::kRadians);
	outputHandleY.setMAngle(y);
	outputHandleY.setClean();

	MDataHandle outputHandleZ = data.outputValue(rotateRootZ);
	MAngle z(resultRootRot.z, MAngle::kRadians);
	outputHandleZ.setMAngle(z);
	outputHandleZ.setClean();

	if (plug == rotateRoot) {
		MDataHandle outputHandleX = data.outputValue(rotateRootX);
		MAngle x(resultRootRot.x, MAngle::kRadians);
		outputHandleX.setMAngle(x);
		outputHandleX.setClean();

		MDataHandle outputHandleY = data.outputValue(rotateRootY);
		MAngle y(resultRootRot.y, MAngle::kRadians);
		outputHandleY.setMAngle(y);
		outputHandleY.setClean();

		MDataHandle outputHandleZ = data.outputValue(rotateRootZ);
		MAngle z(resultRootRot.z, MAngle::kRadians);
		outputHandleZ.setMAngle(z);
		outputHandleZ.setClean();
	}


	MDataHandle h_rotateLowX = data.outputValue(rotateLowX);
	MAngle x_low(resultLowRot.x, MAngle::kRadians);
	h_rotateLowX.setMAngle(x_low);
	h_rotateLowX.setClean();

	MDataHandle h_rotateLowY = data.outputValue(rotateLowY);
	MAngle y_low(resultLowRot.y, MAngle::kRadians);
	h_rotateLowY.setMAngle(y_low);
	h_rotateLowY.setClean();

	MDataHandle h_rotateLowZ = data.outputValue(rotateLowZ);
	MAngle z_low(resultLowRot.z, MAngle::kRadians);
	h_rotateLowZ.setMAngle(z_low);
	h_rotateLowZ.setClean();

	if (plug == rotateLow) {
		MDataHandle h_rotateLowX = data.outputValue(rotateLowX);
		MAngle x_low(resultLowRot.x, MAngle::kRadians);
		h_rotateLowX.setMAngle(x_low);
		h_rotateLowX.setClean();

		MDataHandle h_rotateLowY = data.outputValue(rotateLowY);
		MAngle y_low(resultLowRot.y, MAngle::kRadians);
		h_rotateLowY.setMAngle(y_low);
		h_rotateLowY.setClean();

		MDataHandle h_rotateLowZ = data.outputValue(rotateLowZ);
		MAngle z(resultLowRot.z, MAngle::kRadians);
		h_rotateLowZ.setMAngle(z_low);
		h_rotateLowZ.setClean();
	}

	return MS::kSuccess;
}

