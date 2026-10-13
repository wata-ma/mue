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
    parent_control: str = "parentControl"
    parent_target: str = "parentTarget"

    target: str = "target"
    control: str = "control"
    control_shape_name: str = "controlShapeName"
    
    end_target: str = "endTarget"
    end_control: str = "endControl"
    end_control_shape_name: str = "endControlShapeName"


    def get_controls(self, target) -> list:
        return target.plug(self.control).get().split(",")

    def get_control_shape_names(self, target) -> list:
        return [
            target.plug(self.control_shape_name).get(),
            target.plug(self.end_control_shape_name).get()]

    def get_parent_control(self, parent_target) -> str:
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