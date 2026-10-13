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

    target: str = "target"
    end_target: str = "endTarget"
    controls: str = "controls"
    end_control: str = "endControl"
    parent_control: str = "parentControl"
    parent_target: str = "parentTarget"    
    control_shape_name: str = "controlShapeName"


    def get_control_shape_name(self, end_target) -> str:
        return end_target.plug(self.control_shape_name).get()


    def get_controls(self, end_target) -> str:
        return end_target.plug(self.controls).get()


    def get_parent_control(self, parent_target):
        return parent_target.plug("endControl").get()


    def get_data(self, end_target):
        data = {}
        for field in fields(self):
            long_name = getattr(self, field.name)
            value = end_target.plug(long_name).get()
            if "," in value:
                value = value.split(",")
            data[long_name] = value
        return data
