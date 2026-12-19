from dataclasses import dataclass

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
    parent_control: str = "parentControl"
    target: str = "target"
    parent_target: str = "parentTarget"
    end_control: str = "endControl"
    fk_control_shape_name: str = "fkControlShapeName"


    def get_fk_control_shape_name(self, target):
        return target.plug(self.fk_control_shape_name).get()
    
    
    def get_parent_control(self, parent_target):
        return parent_target.plug(self.end_control).get()

    
    def get_fk_control(self, target) -> str:
        return target.plug(self.fk_controls).get()