from dataclasses import fields
from enum import Enum


class RigModuleSettings:
    def set_data(self, module_target, **data):
        expected_fields = {
            field.name
            for field in fields(self)
        }

        input_fields = set(data)

        missing = expected_fields - input_fields
        if missing:
            raise ValueError(
                f"Missing settings: {', '.join(sorted(missing))}"
            )

        unexpected = input_fields - expected_fields
        if unexpected:
            raise ValueError(
                f"Unexpected settings: {', '.join(sorted(unexpected))}"
            )

        for field in fields(self):
            field_name = field.name
            attr_name = getattr(self, field_name)

            value = _serialize(data[field_name])

            module_target.addAttr(
                attr_name,
                type="string",
            )
            module_target.plug(attr_name).set(value)

    def get_data(self, module_target):
        data = {}

        for field in fields(self):
            attr_name = getattr(self, field.name)
            value = module_target.plug(attr_name).get()

            if "," in value:
                value = value.split(",")

            data[attr_name] = value

        return data


def _serialize(value):
    if isinstance(value, Enum):
        value = value.value

    if isinstance(value, (list, tuple)):
        return ",".join(
            _serialize(item)
            for item in value
        )

    return str(value)