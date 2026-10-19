#pragma once
#include <maya/MPxNode.h>
#include <maya/MTypeId.h>
#include <maya/MDataBlock.h>


class ChoiceTransform : public MPxNode
{
public:
	ChoiceTransform();
	virtual ~ChoiceTransform();
	static void* creator();
	static MStatus initialize();
	virtual MStatus compute(const MPlug& plug, MDataBlock& data);

public:
	static MTypeId id;

	static MObject selector;

	static MObject inTranslate;
	static MObject inTranslateX;
	static MObject inTranslateY;
	static MObject inTranslateZ;

	static MObject inRotate;
	static MObject inRotateX;
	static MObject inRotateY;
	static MObject inRotateZ;

	static MObject inScale;
	static MObject inScaleX;
	static MObject inScaleY;
	static MObject inScaleZ;

	static MObject outTranslate;
	static MObject outTranslateX;
	static MObject outTranslateY;
	static MObject outTranslateZ;

	static MObject outRotate;
	static MObject outRotateX;
	static MObject outRotateY;
	static MObject outRotateZ;

	static MObject outScale;
	static MObject outScaleX;
	static MObject outScaleY;
	static MObject outScaleZ;
};
