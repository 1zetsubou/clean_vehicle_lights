fx_version 'cerulean'
game 'gta5'
lua54 'yes'
use_experimental_fxv2_oal 'yes'

name 'clean_vehicle_lights'
description 'Standalone server-synced vehicle corona reducer/disabler & emissive balancer for vanilla and addon vehicles (cars, bikes, boats)'
version '1.0.0'

shared_scripts {
    'config/shared.lua',
    'config/presets.lua',
}

client_scripts {
    'client/visuals.lua',
    'client/main.lua',
}
