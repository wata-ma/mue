
#include <maya/MTypeId.h>
#include <maya/MDataBlock.h>
#include <maya/MDataHandle.h>
#include <maya/MFnUnitAttribute.h>
#include <maya/MFnNumericAttribute.h>
#include <maya/MAngle.h>

#include "choiceTransform.h"


MObject ChoiceTransform::selector;

MObject ChoiceTransform::inTranslate;
MObject ChoiceTransform::inTranslateX;
MObject ChoiceTransform::inTranslateY;
MObject ChoiceTransform::inTranslateZ;

MObject ChoiceTransform::inRotate;
MObject ChoiceTransform::inRotateX;
MObject ChoiceTransform::inRotateY;
MObject ChoiceTransform::inRotateZ;

MObject ChoiceTransform::inScale;
MObject ChoiceTransform::inScaleX;
MObject ChoiceTransform::inScaleY;
MObject ChoiceTransform::inScaleZ;

MObject ChoiceTransform::outTranslate;
MObject ChoiceTransform::outTranslateX;
MObject ChoiceTransform::outTranslateY;
MObject ChoiceTransform::outTranslateZ;

MObject ChoiceTransform::outRotate;
MObject ChoiceTransform::outRotateX;
MObject ChoiceTransform::outRotateY;
MObject ChoiceTransform::outRotateZ;

MObject ChoiceTransform::outScale;
MObject ChoiceTransform::outScaleX;
MObject ChoiceTransform::outScaleY;
MObject ChoiceTransform::outScaleZ;

ChoiceTransform::ChoiceTransform() {}
ChoiceTransform::~ChoiceTransform() {}

void* ChoiceTransform::creator()
{
	return new ChoiceTransform();
}

MStatus ChoiceTransform::initialize()
{
	MStatus status;

	//input
	MFnNumericAttribute nAttr;
	MFnUnitAttribute uAttr;

	selector = nAttr.create("selector", "sel", MFnNumericData::kInt, 0);
	inTranslateX = nAttr.create("translateX", "tx", MFnNumericData::kDouble, 0.0);
	inTranslateY = nAttr.create("translateY", "ty", MFnNumericData::kDouble, 0.0);
	inTranslateZ = nAttr.create("translateZ", "tz", MFnNumericData::kDouble, 0.0);
	inTranslate = nAttr.create("translate", "t", inTranslateX, inTranslateY, inTranslateZ);
	nAttr.setArray(true);

	inRotateX = uAttr.create("rotateX", "rx", MFnUnitAttribute::kAngle, 0.0);
	inRotateY = uAttr.create("rotateY", "ry", MFnUnitAttribute::kAngle, 0.0);
	inRotateZ = uAttr.create("rotateZ", "rz", MFnUnitAttribute::kAngle, 0.0);
	inRotate = nAttr.create("rotate", "r", inRotateX, inRotateY, inRotateZ);
	nAttr.setArray(true);

	inScaleX = nAttr.create("scaleX", "sx", MFnNumericData::kDouble, 1.0);
	inScaleY = nAttr.create("scaleY", "sy", MFnNumericData::kDouble, 1.0);
	inScaleZ = nAttr.create("scaleZ", "sz", MFnNumericData::kDouble, 1.0);
	inScale = nAttr.create("scale", "s", inScaleX, inScaleY, inScaleZ);
	nAttr.setArray(true);

	//output
	outTranslateX = nAttr.create("outTranslateX", "otx", MFnNumericData::kDouble, 0.0);
	outTranslateY = nAttr.create("outTranslateY", "oty", MFnNumericData::kDouble, 0.0);
	outTranslateZ = nAttr.create("outTranslateZ", "otz", MFnNumericData::kDouble, 0.0);
	outTranslate = nAttr.create("outTranslate", "ot", outTranslateX, outTranslateY, outTranslateZ);
	nAttr.setWritable(false);
	nAttr.setStorable(false);

	outRotateX = uAttr.create("outRotateX", "orx", MFnUnitAttribute::kAngle, 0.0);
	outRotateY = uAttr.create("outRotateY", "ory", MFnUnitAttribute::kAngle, 0.0);
	outRotateZ = uAttr.create("outRotateZ", "orz", MFnUnitAttribute::kAngle, 0.0);
	outRotate = nAttr.create("outRotate", "or", outRotateX, outRotateY, outRotateZ);
	nAttr.setWritable(false);
	nAttr.setStorable(false);

	outScaleX = nAttr.create("outScaleX", "osx", MFnNumericData::kDouble, 1.0);
	outScaleY = nAttr.create("outScaleY", "osy", MFnNumericData::kDouble, 1.0);
	outScaleZ = nAttr.create("outScaleZ", "osz", MFnNumericData::kDouble, 1.0);

	outScale = nAttr.create("outScale", "os", outScaleX, outScaleY, outScaleZ);
	nAttr.setWritable(false);
	nAttr.setStorable(false);

	addAttribute(selector);
	addAttribute(inTranslate);
	addAttribute(inTranslateX);
	addAttribute(inTranslateY);
	addAttribute(inTranslateZ);

	addAttribute(inRotate);
	addAttribute(inRotateX);
	addAttribute(inRotateY);
	addAttribute(inRotateZ);

	addAttribute(inScale);
	addAttribute(inScaleX);
	addAttribute(inScaleY);
	addAttribute(inScaleZ);

	addAttribute(outTranslate);
	addAttribute(outTranslateX);
	addAttribute(outTranslateY);
	addAttribute(outTranslateZ);

	addAttribute(outRotate);
	addAttribute(outRotateX);
	addAttribute(outRotateY);
	addAttribute(outRotateZ);

	addAttribute(outScale);
	addAttribute(outScaleX);
	addAttribute(outScaleY);
	addAttribute(outScaleZ);

	//selectorの消したらスイッチしなくなる
	attributeAffects(selector, outTranslate);
	attributeAffects(selector, outTranslateX);
	attributeAffects(selector, outTranslateY);
	attributeAffects(selector, outTranslateZ);

	attributeAffects(selector, outRotate);
	attributeAffects(selector, outRotateX);
	attributeAffects(selector, outRotateY);
	attributeAffects(selector, outRotateZ);

	attributeAffects(selector, outScale);
	attributeAffects(selector, outScaleX);
	attributeAffects(selector, outScaleY);
	attributeAffects(selector, outScaleZ);

	attributeAffects(inTranslate, outTranslate);
	attributeAffects(inTranslate, outTranslateX);
	attributeAffects(inTranslate, outTranslateY);
	attributeAffects(inTranslate, outTranslateZ);

	attributeAffects(inTranslateX, outTranslate);
	attributeAffects(inTranslateX, outTranslateX);
	attributeAffects(inTranslateX, outTranslateY);
	attributeAffects(inTranslateX, outTranslateZ);

	attributeAffects(inTranslateY, outTranslate);
	attributeAffects(inTranslateY, outTranslateX);
	attributeAffects(inTranslateY, outTranslateY);
	attributeAffects(inTranslateY, outTranslateZ);

	attributeAffects(inTranslateZ, outTranslate);
	attributeAffects(inTranslateZ, outTranslateX);
	attributeAffects(inTranslateZ, outTranslateY);
	attributeAffects(inTranslateZ, outTranslateZ);

	attributeAffects(inRotate, outRotate);
	attributeAffects(inRotate, outRotateX);
	attributeAffects(inRotate, outRotateY);
	attributeAffects(inRotate, outRotateZ);

	attributeAffects(inRotateX, outRotate);
	attributeAffects(inRotateX, outRotateX);
	attributeAffects(inRotateX, outRotateY);
	attributeAffects(inRotateX, outRotateZ);

	attributeAffects(inRotateY, outRotate);
	attributeAffects(inRotateY, outRotateX);
	attributeAffects(inRotateY, outRotateY);
	attributeAffects(inRotateY, outRotateZ);

	attributeAffects(inRotateZ, outRotate);
	attributeAffects(inRotateZ, outRotateX);
	attributeAffects(inRotateZ, outRotateY);
	attributeAffects(inRotateZ, outRotateZ);

	attributeAffects(inScale, outScale);
	attributeAffects(inScale, outScaleX);
	attributeAffects(inScale, outScaleY);
	attributeAffects(inScale, outScaleZ);

	attributeAffects(inScaleX, outScale);
	attributeAffects(inScaleX, outScaleX);
	attributeAffects(inScaleX, outScaleY);
	attributeAffects(inScaleX, outScaleZ);

	attributeAffects(inScaleY, outScale);
	attributeAffects(inScaleY, outScaleX);
	attributeAffects(inScaleY, outScaleY);
	attributeAffects(inScaleY, outScaleZ);

	attributeAffects(inScaleZ, outScale);
	attributeAffects(inScaleZ, outScaleX);
	attributeAffects(inScaleZ, outScaleY);
	attributeAffects(inScaleZ, outScaleZ);

	return MS::kSuccess;
}

MStatus ChoiceTransform::compute(const MPlug& plug, MDataBlock& data)
{
	if (plug == outTranslateX && plug == outTranslateY && plug == outTranslateZ && plug == outTranslate &&
		plug == outRotateX && plug == outRotateY && plug == outRotateZ && plug == outRotate &&
		plug == outScaleX && plug == outScaleY && plug == outScaleZ && plug == outScale)
	{
		return MStatus::kUnknownParameter;
	}

	int index = data.inputValue(selector).asInt();

	MArrayDataHandle inTranslateArrayHandle = data.inputArrayValue(inTranslate);
	double translateX = 0.0;
	double translateY = 0.0;
	double translateZ = 0.0;

	if (inTranslateArrayHandle.jumpToElement(index) == MS::kSuccess)
	{
		translateX = inTranslateArrayHandle.inputValue().child(inTranslateX).asDouble();
		translateY = inTranslateArrayHandle.inputValue().child(inTranslateY).asDouble();
		translateZ = inTranslateArrayHandle.inputValue().child(inTranslateZ).asDouble();
	}

	MArrayDataHandle inRotateArrayHandle = data.inputArrayValue(inRotate);
	double rotateX = 0.0;
	double rotateY = 0.0;
	double rotateZ = 0.0;

	if (inRotateArrayHandle.jumpToElement(index) == MS::kSuccess)
	{
		rotateX = inRotateArrayHandle.inputValue().child(inRotateX).asDouble();
		rotateY = inRotateArrayHandle.inputValue().child(inRotateY).asDouble();
		rotateZ = inRotateArrayHandle.inputValue().child(inRotateZ).asDouble();
	}

	MArrayDataHandle inScaleArrayHandle = data.inputArrayValue(inScale);
	double scaleX = 1.0;
	double scaleY = 1.0;
	double scaleZ = 1.0;

	if (inScaleArrayHandle.jumpToElement(index) == MS::kSuccess)
	{
		scaleX = inScaleArrayHandle.inputValue().child(inScaleX).asDouble();
		scaleY = inScaleArrayHandle.inputValue().child(inScaleY).asDouble();
		scaleZ = inScaleArrayHandle.inputValue().child(inScaleZ).asDouble();
	}

	if (plug == outTranslate)
	{
		MDataHandle outputHandleX = data.outputValue(outTranslateX);
		MDataHandle outputHandleY = data.outputValue(outTranslateY);
		MDataHandle outputHandleZ = data.outputValue(outTranslateZ);

		outputHandleX.set(translateX);
		outputHandleY.set(translateY);
		outputHandleZ.set(translateZ);
	}
	else if (plug == outTranslateX)
	{
		MDataHandle outputHandle = data.outputValue(outTranslateX);
		outputHandle.set(translateX);
	}
	else if (plug == outTranslateY)
	{
		MDataHandle outputHandle = data.outputValue(outTranslateY);
		outputHandle.set(translateY);
	}
	else if (plug == outTranslateZ)
	{
		MDataHandle outputHandle = data.outputValue(outTranslateZ);
		outputHandle.set(translateZ);
	}

	else if (plug == outRotate)
	{
		MDataHandle outputHandleX = data.outputValue(outRotateX);
		MDataHandle outputHandleY = data.outputValue(outRotateY);
		MDataHandle outputHandleZ = data.outputValue(outRotateZ);

		outputHandleY.set(rotateY);
		outputHandleX.set(rotateX);
		outputHandleZ.set(rotateZ);
	}
	else if (plug == outRotateX)
	{
		MDataHandle outputHandle = data.outputValue(outRotateX);
		outputHandle.set(rotateX);
	}
	else if (plug == outRotateY)
	{
		MDataHandle outputHandle = data.outputValue(outRotateY);
		outputHandle.set(rotateY);
	}
	else if (plug == outRotateZ)
	{
		MDataHandle outputHandle = data.outputValue(outRotateZ);
		outputHandle.set(rotateZ);
	}
	else if (plug == outScale)
	{
		MDataHandle outputHandleX = data.outputValue(outScaleX);
		MDataHandle outputHandleY = data.outputValue(outScaleY);
		MDataHandle outputHandleZ = data.outputValue(outScaleZ);

		outputHandleX.set(scaleX);
		outputHandleY.set(scaleY);
		outputHandleZ.set(scaleZ);
	}
	else if (plug == outScaleX)
	{
		MDataHandle outputHandle = data.outputValue(outScaleX);
		outputHandle.set(scaleX);
	}
	else if (plug == outScaleY)
	{
		MDataHandle outputHandle = data.outputValue(outScaleY);
		outputHandle.set(scaleY);
	}
	else if (plug == outScaleZ)
	{
		MDataHandle outputHandle = data.outputValue(outScaleZ);
		outputHandle.set(scaleZ);
	}
	data.setClean(plug);
	return MStatus::kSuccess;
}
