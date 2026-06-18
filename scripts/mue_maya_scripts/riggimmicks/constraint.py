# constrain_S, R は状況によって処理がかなり変わるから共通化しない
import maya.cmds as cmds
import mue_maya_scripts.riggimmicks.control as mue_ctrl


def constrain_T(ctrl: mue_ctrl.Control, target):
    dm  = ctrl.decompose_matrix_sum()
    dm.otx.connectTo(target.tx)
    dm.oty.connectTo(target.ty)
    dm.otz.connectTo(target.tz)