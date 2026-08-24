from dataclasses import dataclass, fields

import maya.cmds as cmds

import cymel.main as cm

from . import helper_joint, aux_joint
from ..rigutils import node, sdk


@dataclass
class SDKSettings:
    sdk: str = "sdk"
    drivenAttr: str = "drivenAttr"    # export するときの判別用。このアトリビュートはエクスポートしない。
    driverType: str = "driverType"
    helperNode: str = "helperNode"
    twist: str = "twist"


    def add_attr(self, aux):
        aux.addAttr(longName=self.sdk, type="message")
        aux.addAttr(longName=self.driverType, type="string")
        aux.addAttr(longName=self.drivenAttr, type="string")
        aux.addAttr(longName=self.helperNode, type="string")
        aux.addAttr(longName=self.twist, type="bool")


    def set_attr(
        self,
        aux,
        create_helper_node,
        parent,
        driven_attr,
        twist):
        
        aux.plug(self.parent).set(parent.name())
        aux.plug(self.driverType).set("bendDriver")
        aux.plug(self.drivenAttr).set(driven_attr)
        if create_helper_node:
            aux.plug(self.helperNode).set(parent.name())
            aux.plug(self.twist).set(twist)
        elif not create_helper_node:
            if node.is_helper_joint(parent):
                aux.plug(self.helperNode).set(parent.name())


    def get_data(self, aux):
        data = {}
        for field in fields(self)[2:]:
            long_name = getattr(self, field.name)
            value = aux.plug(long_name).get()
        

            data[long_name] = value
        return data
    
    
def build(
    driver_node,
    driver_ry,
    driver_rz,
    aux_name,
    parent,
    create_helper_node,
    twist,
    driven_s,
    driven_r,
    driven_t):

    # TODO: raise error if helper node already exists and create helper node box is checked.

    sdk_driver = sdk.initialize_bend_driver(driver_node, driver_ry, driver_rz)
    if create_helper_node:
        parent = helper_joint.build_half_bend_joint_if_not_exists(driver_node, parent, twist)        
    if driven_s:
        driven_attr = "s"
    if driven_r:
        driven_attr = "r"
    if driven_t:
        driven_attr = "t"
    if cmds.objExists(aux_name):
        aux = cm.O(aux_name)
        settings = SDKSettings()
        orig_driven_attr = aux.plug(settings.drivenAttr).get()
        aux.plug(settings.drivenAttr).set(orig_driven_attr + "," + driven_attr)
        
    else:
        aux = aux_joint.create(aux_name, parent)

        settings = SDKSettings()
        settings.add_attr(aux)
        settings.set_attr(
            aux,
            create_helper_node,
            parent,
            driven_attr,
            twist)         
    sdk.initialize_bend_driven(sdk_driver, aux, driven_s, driven_r, driven_t)

