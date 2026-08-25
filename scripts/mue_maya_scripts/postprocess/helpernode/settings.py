from dataclasses import dataclass, fields

from ...rigutils.sdk import settings as sdk_settings

# export
# helper node name
# driver node name
# driver type
# twist

@dataclass(frozen=True)
class Settings:
    helperNode: str = "helperNode"
    driverType: str = "driverType"
    driverNode: str = "driverNode"
    twist: str = "twist"


    def add_attr(self, helper_node):
        helper_node.addAttr(longName=self.helperNode, type="message")
        helper_node.addAttr(longName=self.driverType, type="string")
        helper_node.addAttr(longName=self.driverNode, type="string")
        helper_node.addAttr(longName=self.twist, type="bool")


    def set_attr(
        self,
        helper_node,
        driver_type: sdk_settings.DriverType = None,
        driver_node=None,
        twist=False,
        ):
        
        helper_node.plug(self.driverType).set(driver_type.value)
        helper_node.plug(self.driverNode).set(driver_node.name())
        helper_node.plug(self.twist).set(twist)





    def get_data(self, aux):
        data = {}
        for field in fields(self)[1:]:
            long_name = getattr(self, field.name)
            value = aux.plug(long_name).get()
            data[long_name] = value
        return data