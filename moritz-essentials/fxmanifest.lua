fx_version 'cerulean'
game 'gta5'

author 'moritz'
description 'moritz-essentials: crouch, handsup, vehicle control'
version '1.0.5'

lua54 'yes'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client.lua'
}

dependencies { 'ox_lib' }
