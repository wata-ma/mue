from dataclasses import dataclass, fields

from ...rigutils.sdk import settings as sdk_settings


@dataclass(frozen=True)
class Settings:
    sdk: str = "sdk"
    createHelperNode: str = "createHelperNode"
    driverType: str = "driverType"
    driverNode: str = "driverNode"
    helperNode: str = "helperNode"
    twist: str = "twist"


    def add_attr(self, aux):
        aux.addAttr(longName=self.sdk, type="message")

        aux.addAttr(longName=self.createHelperNode, type="bool")
        aux.addAttr(longName=self.twist, type="bool")        
        aux.addAttr(longName=self.driverType, type="string")
        aux.addAttr(longName=self.driverNode, type="string")
        aux.addAttr(longName=self.helperNode, type="string")



    def set_attr(
        self,
        aux,
        create_helper_node:bool,
        twist=False,    
        driver_type: sdk_settings.DriverType = None,
        driver_node=None,
        helper_node=None
        ):
        
        aux.plug(self.createHelperNode).set(create_helper_node)
        if create_helper_node:
            aux.plug(self.twist).set(twist)
            aux.plug(self.driverType).set(driver_type.value)
            aux.plug(self.driverNode).set(driver_node.name())
            aux.plug(self.helperNode).set(helper_node.name())


    def get_data(self, aux):
        data = {}
        for field in fields(self)[1:]:
            long_name = getattr(self, field.name)
            value = aux.plug(long_name).get()
            data[long_name] = value
        return data