#include<maya/MFnPlugin.h>

#include "choiceTransform.h"
#include "ikTwoBone.h"
#include "bendDriver.h"
#include "SDKRotate.h"
#include "greaterThan.h"
#include "if.h"
#include "SDKVector.h"
#include "blendWeightedRotate.h"
#include "blendWeightedVector.h"
#include "blendWeightedScale.h"
#include "halfBend.h"

// Start: 0x00143080
// End	: 0x001430BF
// Size	: 64

MTypeId ChoiceTransform::id(0x00143080);
MTypeId IkTwoBone::id(0x00143081);
MTypeId BendDriver::id(0x00143082);
MTypeId SDKRotate::id(0x00143083);
MTypeId GreaterThan::id(0x00143084);
MTypeId If::id(0x00143085);
MTypeId SDKVector::id(0x00143086);
MTypeId BlendWeightedRotate::id(0x00143087);
MTypeId BlendWeightedVector::id(0x00143088);
MTypeId BlendWeightedScale::id(0x00143089);
MTypeId HalfBend::id(0x0014308A);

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
		"mue_bendDriver",
		BendDriver::id,
		BendDriver::creator,
		BendDriver::initialize);
	if (status != MStatus::kSuccess) {
		return status;
	}
	
	status = plugin.registerNode(
		"mue_sdkRotate",
		SDKRotate::id,
		SDKRotate::creator,
		SDKRotate::initialize);
	if (status != MStatus::kSuccess) {
		return status;
	}
	status = plugin.registerNode(
		"mue_greaterThan",
		GreaterThan::id,
		GreaterThan::creator,
		GreaterThan::initialize);
	if (status != MStatus::kSuccess) {
		return status;
	}
	status = plugin.registerNode(
		"mue_if",
		If::id,
		If::creator,
		If::initialize);
	if (status != MStatus::kSuccess) {
		return status;
	}
	status = plugin.registerNode(
		"mue_sdkVector",
		SDKVector::id,
		SDKVector::creator,
		SDKVector::initialize);
	if (status != MStatus::kSuccess) {
		return status;
	}
	status = plugin.registerNode(
		"mue_blendWeightedRotate",
		BlendWeightedRotate::id,
		BlendWeightedRotate::creator,
		BlendWeightedRotate::initialize);
	if (status != MStatus::kSuccess) {
		return status;
	}

	status = plugin.registerNode(
		"mue_blendWeightedVector",
		BlendWeightedVector::id,
		BlendWeightedVector::creator,
		BlendWeightedVector::initialize);
	if (status != MStatus::kSuccess) {
		return status;
	}
	
	status = plugin.registerNode(
		"mue_blendWeightedScale",
		BlendWeightedScale::id,
		BlendWeightedScale::creator,
		BlendWeightedScale::initialize);
	if (status != MStatus::kSuccess) {
		return status;
	}

	status = plugin.registerNode(
		"mue_halfBend",
		HalfBend::id,
		HalfBend::creator,
		HalfBend::initialize
	);
	if (status != MStatus::kSuccess)
	{
		return status;
	}

	return MStatus::kSuccess;
}

MStatus uninitializePlugin(MObject obj)
{
	MFnPlugin plugin(obj);
	plugin.deregisterNode(ChoiceTransform::id);
	plugin.deregisterNode(IkTwoBone::id);
	plugin.deregisterNode(BendDriver::id);
	plugin.deregisterNode(SDKRotate::id);
	plugin.deregisterNode(GreaterThan::id);
	plugin.deregisterNode(If::id);
	plugin.deregisterNode(SDKVector::id);
	plugin.deregisterNode(BlendWeightedRotate::id);
	plugin.deregisterNode(BlendWeightedVector::id);
	plugin.deregisterNode(BlendWeightedScale::id);
	plugin.deregisterNode(HalfBend::id);

	return MStatus::kSuccess;
}
