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
    control: str = "control"
    target: str = "target"
    end_control: str = "endControl"
    control_shape_name: str = "controlShapeName"


    def get_controls(self, target) -> str:
        return target.plug(self.control).get()

    def get_control_shape_name(self, target) -> str:
        return target.plug(self.control_shape_name).get()