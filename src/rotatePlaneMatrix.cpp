#include <array>
#include <algorithm>
#include <cmath>

#include <maya/MFnMatrixAttribute.h>

#include <maya/MFnUnitAttribute.h>
#include <maya/MAngle.h>
#include <maya/MVector.h>
#include <maya/MQuaternion.h>
#include <maya/MMatrix.h>
#include <maya/MTransformationMatrix.h>
#include <maya/MEulerRotation.h>
#include <maya/MFnEnumAttribute.h>

#include "ik.h"
#include "rotatePlaneMatrix.h"

// input
MObject RotatePlaneMatrix::translateRoot;
MObject RotatePlaneMatrix::translateEff;
MObject RotatePlaneMatrix::translatePv;
MObject RotatePlaneMatrix::primaryAxis;
MObject RotatePlaneMatrix::secondaryAxis;

// output
MObject RotatePlaneMatrix::rotatePlaneMatrix;

RotatePlaneMatrix::RotatePlaneMatrix() {}
RotatePlaneMatrix::~RotatePlaneMatrix() {}

void* RotatePlaneMatrix::creator()
{
	return new RotatePlaneMatrix();
}

MStatus RotatePlaneMatrix::initialize()
{
	// create attr
	// input
	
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
	//eAttr.setKeyable(true);
	eAttr.addField("+ Y", 0);
	eAttr.addField("- Y", 1);
	eAttr.addField("+ Z", 2);
	eAttr.addField("- Z", 3);

	// output
	MFnMatrixAttribute mAttr;
	rotatePlaneMatrix = mAttr.create("outputMatrix", "outMat");
	mAttr.setWritable(false);
	mAttr.setStorable(false);
	mAttr.setReadable(true);

	// add attr
	addAttribute(translateRoot);
	addAttribute(translateEff);
	addAttribute(translatePv);
	addAttribute(primaryAxis);
	addAttribute(secondaryAxis);

	addAttribute(rotatePlaneMatrix);

	// attr affects
	attributeAffects(translateRoot, rotatePlaneMatrix);
	attributeAffects(translateEff, rotatePlaneMatrix);
	attributeAffects(translatePv, rotatePlaneMatrix);
	attributeAffects(primaryAxis, rotatePlaneMatrix);
	attributeAffects(secondaryAxis, rotatePlaneMatrix);

	return MS::kSuccess;
}

MStatus RotatePlaneMatrix::compute(const MPlug& plug, MDataBlock& data)
{
	if (plug != rotatePlaneMatrix) {
		return MS::kUnknownParameter;
	}

	MDataHandle inHTranslateRoot = data.inputValue(translateRoot);
	MDataHandle inHTranslateEff = data.inputValue(translateEff);
	MDataHandle inHTranslatePv = data.inputValue(translatePv);

	MVector upPosVec = inHTranslateRoot.asVector();
	MVector effPosVec = inHTranslateEff.asVector();
	MVector pvPosVec = inHTranslatePv.asVector();

	int primaryAxisValue = data.inputValue(primaryAxis).asInt();
	int secondaryAxisValue = data.inputValue(secondaryAxis).asInt();

	MVector upToEffVec = getVecRootToEffForRotatePlane(primaryAxisValue, upPosVec, effPosVec);
	MVector vec_top_to_pv = (pvPosVec - upPosVec).normal();
	//vec_top_to_eff = get_vec_root_to_eff_for_rotate_plane(primary_axis, root_pos_vec, eff_pos_vec)
	//vec_top_to_pv = (pv_pos_vec - root_pos_vec).normal()   
	MVector yVec = getVecY(primaryAxisValue, upToEffVec, vec_top_to_pv);
	MVector zVec = (upToEffVec ^ yVec).normal();
	//vec_y = get_vec_y(primary_axis, vec_top_to_eff, vec_top_to_pv)
	//vec_z = (vec_top_to_eff ^ vec_y).normal()

	MMatrix matRotatePlane = getMatrixRotatePlane(secondaryAxisValue, upToEffVec, yVec, zVec);


	// output

	MDataHandle outputHandleX = data.outputValue(rotatePlaneMatrix);
	MMatrix outMat(matRotatePlane);
	outputHandleX.setMMatrix(outMat);
	outputHandleX.setClean();
	return MS::kSuccess;
}

