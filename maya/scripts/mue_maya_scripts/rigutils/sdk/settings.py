from dataclasses import dataclass, fields
from enum import Enum


@dataclass(frozen=True)
class Channel:
    sdk_type: str
    blend_type: str
    sdk_output: str
    blend_input: str
    blend_output: str


CHANNELS = {
    "t": Channel(
        sdk_type="mue_sdkVector",
        blend_type="mue_blendWeightedVector",
        sdk_output="outVector",
        blend_input="inputVector",
        blend_output="outVector",
    ),
    "r": Channel(
        sdk_type="mue_sdkRotate",
        blend_type="mue_blendWeightedRotate",
        sdk_output="outRotate",
        blend_input="inputRotate",
        blend_output="outRotate",
    ),
    "s": Channel(
        sdk_type="mue_sdkVector",
        blend_type="mue_blendWeightedScale",
        sdk_output="outVector",
        blend_input="inputScale",
        blend_output="outScale",
    ),
}


class DriverType(Enum):
    POSITION = "position"
    ONE_AXIS_ROT = "oneAxisRot"
    THREE_AXIS_ROT = "threeAxisRot"
    ADD_ATTR_DOUBLE = "addAttrDouble"



@dataclass
class Settings:
    driverType: str = "driverType"
    drivenNode: str = "drivenNode"    
    drivenAttr: str = "drivenAttr"


    def add_attr(self, sdk_node):
        sdk_node.addAttr(longName=self.driverType, type="string")
        sdk_node.addAttr(longName=self.drivenNode, type="string")
        sdk_node.addAttr(longName=self.drivenAttr, type="string")

    def set_attr(
        self,
        sdk_node,
        driver_type: DriverType,
        driven_node: str,
        driven_attr: str
        ):

        sdk_node.plug(self.driverType).set(driver_type.value)
        sdk_node.plug(self.drivenNode).set(driven_node.name())
        sdk_node.plug(self.drivenAttr).set(driven_attr)


    def get_data(self, sdk_node):
        data = {}
        for field in fields(self):
            long_name = getattr(self, field.name)
            value = sdk_node.plug(long_name).get()
            data[long_name] = value
        return data
    
    # driver type によって、driver axis の処理を変える。