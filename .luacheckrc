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
files['locales/'] = { globals = { 'Locales' } }

-- fxmanifest.lua uses CFX manifest directives that look like undefined globals.
files['fxmanifest.lua'] = {
    globals = {
        'fx_version', 'game', 'games', 'lua54', 'use_experimental_fxv2_oal',
        'author', 'description', 'version', 'repository', 'name',
        'shared_script', 'shared_scripts',
        'client_script', 'client_scripts',
        'server_script', 'server_scripts',
        'ui_page', 'files', 'file',
        'dependency', 'dependencies', 'provide',
        'export', 'exports', 'server_export', 'server_exports',
        'escrow_ignore', 'data_file', 'loadscreen', 'loadscreen_manual_shutdown',
        'before_level_meta', 'after_level_meta', 'replace_level_meta',
        'this_is_a_map', 'resource_manifest_version', 'clr_disable_task_scheduler',
        'convar_category',
    },
}
