#pragma once
#include<maya/MPxNode.h>
#include<maya/MFnNumericAttribute.h>
#include <maya/MVector.h>
#include <maya/MMatrix.h>
#include <maya/MTypes.h>


inline MVector getVecRootToEffForRotatePlane(
    short primaryAxis_,
    MVector rootPosVec,
    MVector effPosVec)
{

//def get_vec_root_to_eff_for_rotate_plane(primary_axis: PrimaryAxis, root_pos_vec: om2.MVector, eff_pos_vec: om2.MVector):
//    if primary_axis == PrimaryAxis.POSITIVE_X:
//        return (eff_pos_vec - root_pos_vec).normal()
//    elif primary_axis == PrimaryAxis.NEGATIVE_X:
//        return -(eff_pos_vec - root_pos_vec).normal()

    MVector v = effPosVec - rootPosVec;

    if (primaryAxis_ == 0)
    {
        return (effPosVec - rootPosVec).normal();
    }
    if (primaryAxis_ == 1)
    {
        return -(effPosVec - rootPosVec).normal();
    }
	return MVector::zero;
}

inline MVector getVecY(
    short primaryAxis_,
    MVector vecTopToEff,
    MVector vecTopToPv)
{

//def get_vec_y(primary_axis: PrimaryAxis, vec_top_to_eff: om2.MVector, vec_top_to_pv: om2.MVector):
//    if primary_axis == PrimaryAxis.POSITIVE_X:
//        return (vec_top_to_eff ^ vec_top_to_pv).normal()
//    elif primary_axis == PrimaryAxis.NEGATIVE_X:
//        return (vec_top_to_pv ^ vec_top_to_eff).normal()

    if (primaryAxis_ == 0)
    {
        return (vecTopToEff ^ vecTopToPv).normal();
    }
    if (primaryAxis_ == 1)
    {
        return (vecTopToPv ^ vecTopToEff).normal();
    }
	return MVector::zero;
}

inline MVector getVecSecondaryAxis(short secondaryAxis_)
{
	if (secondaryAxis_ == 0) {return MVector(0.0, 1.0, 0.0);}
    if (secondaryAxis_ == 1) {return MVector(0.0, -1.0, 0.0);}
    if (secondaryAxis_ == 2) {return MVector(0.0, 0.0, 1.0);}
    if (secondaryAxis_ == 3) {return MVector(0.0, 0.0, -1.0);}
    return MVector::zero;    
}

inline MMatrix getMatrixRotatePlane(
    short secondaryAxis_,
    MVector vecTopToEff,
    MVector vecY,
    MVector vecZ)

//def get_matrix_rotate_plane(secondary_axis: SecondaryAxis, vec_top_to_eff: om2.MVector, vec_y: om2.MVector, vec_z: om2.MVector):
//    if secondary_axis == SecondaryAxis.POSITIVE_Y:
//        return om2.MMatrix(
//            [
//                vec_top_to_eff.x, vec_top_to_eff.y, vec_top_to_eff.z, 0,
//                vec_y.x,          vec_y.y,          vec_y.z,          0,    
//                vec_z.x,          vec_z.y,          vec_z.z,          0,
//                0,                0,                0,                1
//                ])
//    elif secondary_axis == SecondaryAxis.NEGATIVE_Y:
//        return om2.MMatrix(
//            [
//                vec_top_to_eff.x, vec_top_to_eff.y, vec_top_to_eff.z, 0,
//                -vec_y.x,          -vec_y.y,        -vec_y.z,         0,
//                vec_z.x,          vec_z.y,          vec_z.z,          0,
//                0,                0,                0,                1
//                ])
//    elif secondary_axis == SecondaryAxis.POSITIVE_Z:
//        return om2.MMatrix(
//            [
//                vec_top_to_eff.x, vec_top_to_eff.y, vec_top_to_eff.z, 0,
//                -vec_z.x,         -vec_z.y,         -vec_z.z,         0,
//                vec_y.x,          vec_y.y,          vec_y.z,          0,
//                0,                0,                0,                1
//                ])
//    elif secondary_axis == SecondaryAxis.NEGATIVE_Z:
//        return om2.MMatrix(
//            [
//                vec_top_to_eff.x, vec_top_to_eff.y, vec_top_to_eff.z, 0,
//                vec_z.x,          vec_z.y,           vec_z.z,         0,
//                vec_y.x,          vec_y.y,          vec_y.z,          0,
//                0,                0,                0,                1
//                ])
{
    if (secondaryAxis_==0)
    {
        double m[4][4] = {
            { vecTopToEff.x,  vecTopToEff.y,  vecTopToEff.z,  0.0 },
            { vecY.x,         vecY.y,         vecY.z,         0.0 },
            { vecZ.x,         vecZ.y,         vecZ.z,         0.0 },
            { 0.0,            0.0,            0.0,            1.0 }
        };
        return MMatrix(m);
    }

    if (secondaryAxis_==1)
    {
        double m[4][4] = {
            { vecTopToEff.x,  vecTopToEff.y,  vecTopToEff.z,  0.0 },
            { -vecY.x,        -vecY.y,        -vecY.z,        0.0 },
            { vecZ.x,         vecZ.y,         vecZ.z,         0.0 },
            { 0.0,            0.0,            0.0,            1.0 }
        };
        return MMatrix(m);
    }

    if (secondaryAxis_==2)
    {
        double m[4][4] = {
            { vecTopToEff.x,  vecTopToEff.y,  vecTopToEff.z,  0.0 },
            { -vecZ.x,        -vecZ.y,        -vecZ.z,        0.0 },
            { vecY.x,         vecY.y,         vecY.z,         0.0 },
            { 0.0,            0.0,            0.0,            1.0 }
        };
        return MMatrix(m);
    }

    if (secondaryAxis_==3)
    {
        double m[4][4] = {
            { vecTopToEff.x,  vecTopToEff.y,  vecTopToEff.z,  0.0 },
            { vecZ.x,         vecZ.y,         vecZ.z,         0.0 },
            { vecY.x,         vecY.y,         vecY.z,         0.0 },
            { 0.0,            0.0,            0.0,            1.0 }
        };
        return MMatrix(m);
    }
    return MMatrix::identity;
}
