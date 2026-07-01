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
#include "ik.h"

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
		// input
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

			MFnEnumAttribute eAttr;
			primaryAxis = eAttr.create("primaryAxis", "pa");
			eAttr.setWritable(true);
			eAttr.setReadable(true);
			eAttr.setStorable(true);
			eAttr.addField("+ X", 0);
			eAttr.addField("- X", 1);

			secondaryAxis = eAttr.create("secondaryAxis", "sa");
			eAttr.setWritable(true);
			eAttr.setReadable(true);
			eAttr.setStorable(true);
			eAttr.addField("+ Y", 0);
			eAttr.addField("- Y", 1);
			eAttr.addField("+ Z", 2);
			eAttr.addField("- Z", 3);
			
		}

		// output
		{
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
		}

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

	short primaryAxisValue = data.inputValue(primaryAxis).asInt();
	short secondaryAxisValue = data.inputValue(secondaryAxis).asInt();

	MVector upToEffVec = getVecRootToEffForRotatePlane(primaryAxisValue, upPosVec, effPosVec);
	MVector vec_top_to_pv = (pvPosVec - upPosVec).normal();
	MVector yVec = getVecY(primaryAxisValue, upToEffVec, vec_top_to_pv);
	MVector zVec = (upToEffVec ^ yVec).normal();

	MMatrix matRotatePlane = getMatrixRotatePlane(secondaryAxisValue, upToEffVec, yVec, zVec);
	MQuaternion quat_rot_plane = MTransformationMatrix(matRotatePlane).rotation();
	//----------------------------------------------------------------------------------------
	// Compute ik
	//----------------------------------------------------------------------------------------
	double _lenUp = data.inputValue(lenUp).asDouble();
	double _lenLow = data.inputValue(lenLow).asDouble();
	MVector ik_vec_top_to_eff = effPosVec - upPosVec;
	double len_top_to_eff = ik_vec_top_to_eff.length();
    double angle_root = 0;
    double angle_mid = 0;

	if (len_top_to_eff < _lenUp + _lenLow && (_lenUp > 0 && _lenLow > 0 && len_top_to_eff > 0)){
		angle_root = acos((len_top_to_eff * _lenUp/(_lenUp+_lenLow))/ _lenUp);
		double angle_end = acos((len_top_to_eff * _lenLow/(_lenUp+_lenLow))/ _lenLow);
		angle_mid = (angle_root + angle_end) * -1;
	}
	
	MQuaternion quat_ik(angle_root, zVec);
	MQuaternion quat_root = quat_rot_plane *  quat_ik;

	MVector yec_y_low = getVecSecondaryAxis(secondaryAxisValue);
	MQuaternion quat_mid(angle_mid, yec_y_low);

	MEulerRotation resultRootRot = quat_root.asEulerRotation();
	MEulerRotation resultLowRot = quat_mid.asEulerRotation();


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

