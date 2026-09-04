from maya import cmds

import cymel.main as cm

import mue_maya_scripts.rigutils.sdk.main as sdk
import mue_maya_scripts.rigutils.sdk.settings as sdk_settings
import mue_maya_scripts.control as mue_ctrl
import mue_maya_scripts.control_shape as control_shape


# TODO: (feat) eyeball の制御が手つかず


def main(targets, ctrl_parent, naming, frames=None, driver_attrs=None):
    # TODO: (fix) frames=(0) だとエラー
    # TODO: (feat) editSDK=True の時のvisibilityの切り替え。
    # TODO: (fix): main_ctrl 見づらい。
    if naming.is_left(targets[0].name()):
        setup_grp_name = "eyebrow_left_setup_grp"
    elif naming.is_right(targets[0].name()):
        setup_grp_name = "eyebrow_right_setup_grp"
    else:
        setup_grp_name = "eyebrow_setup_grp"
            
    setup_grp = cm.O(cmds.createNode("transform", name=setup_grp_name))


    # main control
    target_end_in = targets[0]
    target_end_out = targets[-1]

    vec_target_end_out = cm.Vector(target_end_out.worldMatrix.get().asT())
    vec_target_end_in = cm.Vector(target_end_in.worldMatrix.get().asT())


    main_target_pos = (vec_target_end_in + vec_target_end_out) * 0.5
    main_target = cm.O(cmds.createNode("transform", name=targets[0].name() + "_main"))
    main_target.t.set(main_target_pos)
    main_ctrl = mue_ctrl.Control.createNode(main_target, "_ctrl", ctrl_parent)
    cmds.delete(main_target)

    main_ctrl.addAttr(longName="up", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    main_ctrl.addAttr(longName="down", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    main_ctrl.addAttr(longName="inUp", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    main_ctrl.addAttr(longName="outUp", attributeType="double", keyable=True, defaultValue=0, minValue=0, maxValue=1)
    main_ctrl.addAttr(longName="editSDK", attributeType="bool", keyable=False, defaultValue=0)
    cmds.setAttr(main_ctrl.editSDK.name(), e=True, channelBox=True)
    main_ctrl.editSDK.connectTo(setup_grp.visibility)


    len_out_to_in = (vec_target_end_out - vec_target_end_in).length()
    control_shape.apply_to_control(main_ctrl, "square_z", naming, scale=(len_out_to_in * 0.5, len_out_to_in * 0.25, 1), world_axis=True)
    shape_size = (0.25, 0.25, 1)
    rev = cm.O(cmds.createNode("reverse"))
    driver_type = sdk_settings.DriverType.ADD_ATTR_DOUBLE
    for target in targets:
        ctrl_ = mue_ctrl.Control.createNode(target, "_ctrl", main_ctrl)
        control_shape.apply_to_control(ctrl_, "octagon_z", naming, scale=shape_size, world_axis=True)
        
        sdk_ctrl = mue_ctrl.Control.createNode(target, "_sdk_ctrl", setup_grp)
        control_shape.apply_to_control(sdk_ctrl, "octagon_z", naming, scale=shape_size, world_axis=True)
        if frames:
            retarget_parent_constraint(target, sdk_ctrl, frames)
        sdk_ctrl_constrain_ctrl_dst(sdk_ctrl, ctrl_.dst)
        ctrl_constrain_target(main_ctrl, ctrl_, sdk_ctrl, target, ctrl_parent)
        sdk.initialize_sdk(main_ctrl.up, sdk_ctrl, driver_type, t=True)
        sdk.initialize_sdk(main_ctrl.down, sdk_ctrl, driver_type, t=True)
        sdk.initialize_sdk(main_ctrl.inUp, sdk_ctrl, driver_type, t=True)
        sdk.initialize_sdk(main_ctrl.outUp, sdk_ctrl, driver_type, t=True)

        sdk.initialize_sdk(main_ctrl.up, sdk_ctrl, driver_type, r=True)
        sdk.initialize_sdk(main_ctrl.down, sdk_ctrl, driver_type, r=True)
        sdk.initialize_sdk(main_ctrl.inUp, sdk_ctrl, driver_type, r=True)
        sdk.initialize_sdk(main_ctrl.outUp, sdk_ctrl, driver_type, r=True)

        sdk.initialize_sdk(main_ctrl.up, sdk_ctrl, driver_type, s=True)
        sdk.initialize_sdk(main_ctrl.down, sdk_ctrl, driver_type, s=True)
        sdk.initialize_sdk(main_ctrl.inUp, sdk_ctrl, driver_type, s=True)
        sdk.initialize_sdk(main_ctrl.outUp, sdk_ctrl, driver_type, s=True)
        rev.outputX.connectTo(ctrl_.visibility)

    main_ctrl.editSDK.connectTo(rev.inputX)


def retarget_parent_constraint(inf, ctrl, frames):
    
    current_time = cmds.currentTime(query=True)
    cmds.currentTime(0)
    # ctrl が現在のフレームで値が入っていると、その値でkeyframeが打たれてしまう。
    # しかし、ctrl じゃなくてinf の場合、makeIdentity 出来ない。
    #cmds.makeIdentity(ctrl, apply=False)
    cmds.setKeyframe(ctrl)

    for frame in frames:
        cmds.currentTime(frame)
        cmds.matchTransform(ctrl, inf)
        cmds.setKeyframe(ctrl)

    cmds.currentTime(current_time)


def sdk_ctrl_constrain_ctrl_dst(sdk_ctrl, ctrl_dst):
    sdk_ctrl.tx.connectTo(ctrl_dst.tx)
    sdk_ctrl.ty.connectTo(ctrl_dst.ty)
    sdk_ctrl.tz.connectTo(ctrl_dst.tz)
    sdk_ctrl.rx.connectTo(ctrl_dst.rx)
    sdk_ctrl.ry.connectTo(ctrl_dst.ry)
    sdk_ctrl.rz.connectTo(ctrl_dst.rz)
    sdk_ctrl.sx.connectTo(ctrl_dst.sx)
    sdk_ctrl.sy.connectTo(ctrl_dst.sy)
    sdk_ctrl.sz.connectTo(ctrl_dst.sz)
    

def ctrl_constrain_target(main_ctrl, ctrl, ctrl_sdk, target, ctrl_parent):
    # この関数実行前は、target にはanim node が接続されている。
    # T
    mm_pos = cm.O(cmds.createNode("multMatrix", name=ctrl + "_posConstraint_mm"))

    ctrl.matrixSum.connectTo(mm_pos.matrixIn[0])
    main_ctrl.matrixSum.connectTo(mm_pos.matrixIn[1])
    dm_pos = cm.O(cmds.createNode("decomposeMatrix", name=ctrl + "_posConstraint_dm"))
    mm_pos.matrixSum.connectTo(dm_pos.inputMatrix)
    # anim node が接続されているから、force=True にしないとエラーになる。
    cmds.connectAttr(dm_pos.outputTranslateX.name(), target.translateX.name(), force=True)
    cmds.connectAttr(dm_pos.outputTranslateY.name(), target.translateY.name(), force=True)
    cmds.connectAttr(dm_pos.outputTranslateZ.name(), target.translateZ.name(), force=True)
    # R
    mm_rot = cm.O(cmds.createNode("multMatrix", name=ctrl + "_rotConstraint_mm"))
    ctrl.matrixSum.connectTo(mm_rot.matrixIn[0])
    main_ctrl.matrixSum.connectTo(mm_rot.matrixIn[1])

    compose_s_mat = cm.O(cmds.createNode("composeMatrix", name=ctrl_parent + "_preventShear_cm"))
    ctrl_parent.scale.connectTo(compose_s_mat.inputScale)
    compose_s_mat.outputMatrix.connectTo(mm_rot.matrixIn[2])

    jo = target.jointOrient.get()
    inv_jo_mat = cm.E(jo).asM().inverse()
    mm_rot.matrixIn[3].set(inv_jo_mat)

    dm_rot = cm.O(cmds.createNode("decomposeMatrix", name=ctrl + "_rotConstraint_dm"))
    mm_rot.matrixSum.connectTo(dm_rot.inputMatrix)
    cmds.connectAttr(dm_rot.outputRotateX.name(), target.rotateX.name(), force=True)
    cmds.connectAttr(dm_rot.outputRotateY.name(), target.rotateY.name(), force=True)
    cmds.connectAttr(dm_rot.outputRotateZ.name(), target.rotateZ.name(), force=True)
    
    # S
    # TODO: multiply divide の名前
    # 3つのコントローラのlocal scale を掛けるだけ
    md = cm.O(cmds.createNode("multiplyDivide"))
    ctrl.scale.connectTo(md.input1)
    ctrl_sdk.scale.connectTo(md.input2)

    md1 = cm.O(cmds.createNode("multiplyDivide"))
    md.output.connectTo(md1.input1)
    main_ctrl.scale.connectTo(md1.input2)

    md1.ox.connectTo(target.sx)
    md1.oy.connectTo(target.sy)
    md1.oz.connectTo(target.sz)


def convert_anim_curve_to_sdk(sdk_ctrl, frames, driver_attr):
    pass


def delete_rig(ctrl_ls, sdk_ctrl_ls, target_ls, frames):
    # TODO: リグ削除時にアニメーションが消えちゃうから、ctrl→target のリターゲットも必要。
    #       pair blend が勝手に生成される。
    #       rotation のみつながっている。
    #       pair blend を削除したら、anim node が自動的にtarget に接続される。
    #       target に、blend decompose matrix というアトリビュートが追加される。
    for sdk, target in zip(sdk_ctrl_ls, target_ls):
        retarget_parent_constraint(sdk, target, frames)
        cmds.delete(sdk)
    for ctrl in ctrl_ls:
        cmds.delete(ctrl)
        # delete pair blend node


# TODO: build 後anim curve node が残る。


def export_control_shapes():
# TODO: build 後、shapes を調整→delete_rig()したら、せっかく調整したshapes を削除することになる。
#       shapes を外部に保存する。
    pass


def import_control_shapes():
    pass
