from . import limb

def validate(targets):
    """_summary_

    Args:
        targets (_type_): root, mid, end
    """
    
    error_ls = limb.validate(*targets)

    print(error_ls)
