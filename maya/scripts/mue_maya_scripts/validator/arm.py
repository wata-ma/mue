from . import limb


def validate(targets):
    errors = limb.validate(*targets)

    if errors:
        raise ValueError(
            "Arm validation failed:\n"
            + "\n".join(errors)
        )