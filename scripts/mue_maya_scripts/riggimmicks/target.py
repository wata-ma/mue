import cymel.main as cm


def get_joint_orient_inverse_matrix(target):
    """
    return cm.Matrix
    """
    return cm.E(target.jointOrient.get()).asM().inverse()