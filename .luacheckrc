-- .luacheckrc
-- Linter configuration for FiveM Lua resources.

std = 'lua54'

-- Ignore line length (FiveM scripts often have long event names).
max_line_length = false

-- Recognize FiveM and our project globals so luacheck doesn't complain.
globals = {
    -- Project globals
    'Config', 'Utils', 'Locales', '_U',

    -- FiveM client/server globals (subset, add more as needed)
    'CreateThread', 'Wait', 'Citizen',
    'AddEventHandler', 'RegisterNetEvent', 'TriggerEvent', 'TriggerServerEvent', 'TriggerClientEvent',
    'GetCurrentResourceName', 'GetResourceMetadata',
    'RegisterCommand', 'IsPlayerAceAllowed',
    'GetPlayerName', 'PlayerPedId', 'GetEntityCoords', 'GetGameTimer',
    'SetNotificationTextEntry', 'AddTextComponentString', 'DrawNotification',
    'exports', 'source', 'vector3', 'vector4',
}

-- Don't warn about unused 'self' or arguments starting with underscore.
unused_args = false
self = false

-- Per-file overrides if needed.
files['locales/'] = { read_globals = { 'Locales' } }
