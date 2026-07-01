#include<maya/MFnPlugin.h>

#include "choiceTransform.h"
#include "ikTwoBone.h"
#include "rotatePlaneMatrix.h"

MTypeId ChoiceTransform::id(0x80000);
MTypeId IkTwoBone::id(0x80001);
MTypeId RotatePlaneMatrix::id(0x80002);

MStatus initializePlugin(MObject obj)
{
	MStatus status;
	MFnPlugin plugin(obj, "Masato Watanabe", "1.0", "Any");

	status = plugin.registerNode(
		"mue_choiceTransform",
		ChoiceTransform::id,
		ChoiceTransform::creator,
		ChoiceTransform::initialize);
	if (status != MStatus::kSuccess) {
		return status;
	}

	status = plugin.registerNode(
		"mue_ikTwoBone",
		IkTwoBone::id,
		IkTwoBone::creator,
		IkTwoBone::initialize);
	if (status != MStatus::kSuccess) {
		return status;
	}
	status = plugin.registerNode(
		"mue_rotatePlaneMatrix",
		RotatePlaneMatrix::id,
		RotatePlaneMatrix::creator,
		RotatePlaneMatrix::initialize);
	if (status != MStatus::kSuccess) {
		return status;
	}
	
	return MStatus::kSuccess;

}

MStatus uninitializePlugin(MObject obj)
{
	MFnPlugin plugin(obj);
	plugin.deregisterNode(ChoiceTransform::id);
	plugin.deregisterNode(IkTwoBone::id);
	plugin.deregisterNode(RotatePlaneMatrix::id);
	return MStatus::kSuccess;
}

