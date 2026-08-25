from typing import Literal

import cymel.main as cm

from . import settings as aux_settings


###############################
# export sdk value
###############################

def main(aux):

    settings = aux_settings.Settings()
    data = settings.get_data(aux)
    print(data)
    
