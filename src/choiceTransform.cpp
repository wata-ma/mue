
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
	//input
	MFnNumericAttribute selectorAttr;
	selector = selectorAttr.create("selector", "sel", MFnNumericData::kInt, 0);

	MFnNumericAttribute inTranslateAttr;
	inTranslateX = inTranslateAttr.create("translateX", "tx", MFnNumericData::kDouble, 0.0);
	inTranslateY = inTranslateAttr.create("translateY", "ty", MFnNumericData::kDouble, 0.0);
	inTranslateZ = inTranslateAttr.create("translateZ", "tz", MFnNumericData::kDouble, 0.0);
	MFnNumericAttribute inTranslateParentAttr;
	inTranslate = inTranslateParentAttr.create("translate", "t", inTranslateX, inTranslateY, inTranslateZ);
	inTranslateParentAttr.setArray(true);

	MFnUnitAttribute inRotateAttr;
	inRotateX = inRotateAttr.create("rotateX", "rx", MFnUnitAttribute::kAngle, 0.0);
	inRotateY = inRotateAttr.create("rotateY", "ry", MFnUnitAttribute::kAngle, 0.0);
	inRotateZ = inRotateAttr.create("rotateZ", "rz", MFnUnitAttribute::kAngle, 0.0);
	MFnNumericAttribute inRotateParentAttr;
	inRotate = inRotateParentAttr.create("rotate", "r", inRotateX, inRotateY, inRotateZ);
	inRotateParentAttr.setArray(true);

	MFnNumericAttribute inScaleAttr;
	inScaleX = inScaleAttr.create("scaleX", "sx", MFnNumericData::kDouble, 1.0);
	inScaleY = inScaleAttr.create("scaleY", "sy", MFnNumericData::kDouble, 1.0);
	inScaleZ = inScaleAttr.create("scaleZ", "sz", MFnNumericData::kDouble, 1.0);
	MFnNumericAttribute inScaleParentAttr;
	inScale = inScaleParentAttr.create("scale", "s", inScaleX, inScaleY, inScaleZ);
	inScaleParentAttr.setArray(true);

	//output
	MFnNumericAttribute outTranslateAttr;
	outTranslateX = outTranslateAttr.create("outTranslateX", "otx", MFnNumericData::kDouble, 0.0);
	outTranslateY = outTranslateAttr.create("outTranslateY", "oty", MFnNumericData::kDouble, 0.0);
	outTranslateZ = outTranslateAttr.create("outTranslateZ", "otz", MFnNumericData::kDouble, 0.0);
	MFnNumericAttribute outTranslateParentAttr;
	outTranslate = outTranslateParentAttr.create("outTranslate", "ot", outTranslateX, outTranslateY, outTranslateZ);
	outTranslateParentAttr.setWritable(false);
	outTranslateParentAttr.setStorable(false);

	MFnUnitAttribute outRotateAttr;
	outRotateX = outRotateAttr.create("outRotateX", "orx", MFnUnitAttribute::kAngle, 0.0);
	outRotateY = outRotateAttr.create("outRotateY", "ory", MFnUnitAttribute::kAngle, 0.0);
	outRotateZ = outRotateAttr.create("outRotateZ", "orz", MFnUnitAttribute::kAngle, 0.0);
	MFnNumericAttribute outRotateParentAttr;
	outRotate = outRotateParentAttr.create("outRotate", "or", outRotateX, outRotateY, outRotateZ);
	outRotateParentAttr.setWritable(false);
	outRotateParentAttr.setStorable(false);

	MFnNumericAttribute outScaleAttr;
	outScaleX = outScaleAttr.create("outScaleX", "osx", MFnNumericData::kDouble, 1.0);
	outScaleY = outScaleAttr.create("outScaleY", "osy", MFnNumericData::kDouble, 1.0);
	outScaleZ = outScaleAttr.create("outScaleZ", "osz", MFnNumericData::kDouble, 1.0);
	MFnNumericAttribute outScaleParentAttr;
	outScale = outScaleParentAttr.create("outScale", "os", outScaleX, outScaleY, outScaleZ);
	outScaleParentAttr.setWritable(false);
	outScaleParentAttr.setStorable(false);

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
	double translateX;
	double translateY;
	double translateZ;

	if (inTranslateArrayHandle.elementCount() == 0)
	{
		translateX = 0.0;
		translateY = 0.0;
		translateZ = 0.0;
	}
	else
	{
		inTranslateArrayHandle.jumpToElement(index);
		translateX = inTranslateArrayHandle.inputValue().child(inTranslateX).asDouble();
		translateY = inTranslateArrayHandle.inputValue().child(inTranslateY).asDouble();
		translateZ = inTranslateArrayHandle.inputValue().child(inTranslateZ).asDouble();
	}

	MArrayDataHandle inRotateArrayHandle = data.inputArrayValue(inRotate);
	double rotateX;
	double rotateY;
	double rotateZ;

	if (inRotateArrayHandle.elementCount() == 0)
	{
		rotateX = 0.0;
		rotateY = 0.0;
		rotateZ = 0.0;
	}
	else
	{
		inRotateArrayHandle.jumpToElement(index);
		rotateX = inRotateArrayHandle.inputValue().child(inRotateX).asDouble();
		rotateY = inRotateArrayHandle.inputValue().child(inRotateY).asDouble();
		rotateZ = inRotateArrayHandle.inputValue().child(inRotateZ).asDouble();
	}

	MArrayDataHandle inScaleArrayHandle = data.inputArrayValue(inScale);
	double scaleX;
	double scaleY;
	double scaleZ;

	if (inScaleArrayHandle.elementCount() == 0)
	{
		scaleX = 1.0;
		scaleY = 1.0;
		scaleZ = 1.0;
	}
	else
	{
		inScaleArrayHandle.jumpToElement(index);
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
