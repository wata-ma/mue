from ...rigutils.sdk import main as sdk
from ...rigutils.sdk import settings as sdk_settings


def add(
    driver_node,
    driven_node,
    driver_type,
    axis,
    s=False,
    r=False,
    t=False
):
    """既存のDriven NodeにSDKノードを追加する。"""

    if not any((s, r, t)):
        raise ValueError(
            "Select at least one driven attribute."
        )

    axis = axis.lower()

    if driver_type == sdk_settings.DriverType.POSITION:
        if axis not in ("x", "y", "z"):
            raise ValueError("Invalid position driver axis.")

        driver_attr = driver_node.plug("t" + axis)

        return sdk.initialize_sdk(
            driver_attr,
            driven_node,
            driver_type,
            s=s,
            r=r,
            t=t
        )

    if axis not in ("y", "z"):
        raise ValueError("Invalid rotation driver axis.")

    if driver_type == sdk_settings.DriverType.ONE_AXIS_ROT:
        driver_attr = driver_node.plug("r" + axis)

        return sdk.initialize_sdk_for_one_axis_rot(
            driver_attr,
            driven_node,
            s=s,
            r=r,
            t=t
        )

    if driver_type == sdk_settings.DriverType.THREE_AXIS_ROT:
        driver_input = sdk.initialize_bend_driver(
            driver_node,
            ry=axis == "y",
            rz=axis == "z"
        )

        sdk_nodes = []

        if t:
            sdk_nodes.append(
                sdk.initialize_bend_pos_driven(
                    driver_input,
                    driven_node
                )
            )

        if r:
            sdk_nodes.append(
                sdk.initialize_bend_rot_driven(
                    driver_input,
                    driven_node
                )
            )

        if s:
            sdk_nodes.append(
                sdk.initialize_bend_scale_driven(
                    driver_input,
                    driven_node
                )
            )

        return (
            sdk_nodes[0]
            if len(sdk_nodes) == 1
            else sdk_nodes
        )

    raise ValueError(f"Unsupported driver type: {driver_type}")
