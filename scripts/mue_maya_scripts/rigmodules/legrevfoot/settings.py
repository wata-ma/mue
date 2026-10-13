from dataclasses import dataclass, fields

from .. import settings as rig_module_settings


@dataclass
class Settings(rig_module_settings.RigModuleSettings):

    # メンバ変数にリグデータを持たせるのは、
    # インスタンス化するたびに引数を入れなきゃいけない。
    # build rig, export 2回も同じ入力作業をしなきゃならない。
    # build_data で値をアトリビュートにセットしたら、
    # その後はいつでもインスタンス化して get_data できる。

    rig_module: str = "rigModule"
    module_name: str = "moduleName"
    fk_controls: str = "fkControl"
    ik_controls: str = "ikControl"
    pv_control: str = "pvControl"
    eff_control: str = "effControl"
    ball_sdk_control: str = "ballSdkControl"
    sdk_driver_control: str = "sdkDriverControl"
    ball_control: str = "ballControl"
    ball_rotate_axis: str = "ballRotateAxis"
    parent_control: str = "parentControl"
    target: str = "target"
    parent_target: str = "parentTarget"
    end_control: str = "endControl"
    fk_control_shape_name: str = "fkControlShapeName"
    primary_axis: str = "primaryAxis"
    secondary_axis: str = "secondaryAxis"


    def get_fk_control_shape_name(self, target) -> str:
        return target.plug(self.fk_control_shape_name).get()


    def get_fk_controls(self, target) -> str:
        return target.plug(self.fk_controls).get()
    
    def get_parent_control(self, parent_target):
        return parent_target.plug(self.end_control).get()


    def get_data(self, target):
        data = {}
        for field in fields(self):
            long_name = getattr(self, field.name)
            value = target.plug(long_name).get()
            if "," in value:
                value = value.split(",")
            data[long_name] = value
        return data