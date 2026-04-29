--[[
    fxmanifest.lua
    Resource manifest for FiveM. Defines metadata, files to load, and load order.
    Docs: https://docs.fivem.net/docs/scripting-reference/resource-manifest/resource-manifest/
]]

fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'YourName <your@email.com>'
description 'A production-ready FiveM script boilerplate'
version '1.0.0'
repository 'https://github.com/yourusername/fivem-script-boilerplate'

-- Shared scripts run on both client and server. Load these first.
shared_scripts {
    'shared/config.lua',
    'shared/utils.lua',
    'locales/en.lua',
    'locales/loader.lua',
}

-- Client-side scripts. Run in the player's game client.
client_scripts {
    'client/main.lua',
    'client/events.lua',
    'client/commands.lua',
}

-- Server-side scripts. Run on the server, have access to DB, player tokens, etc.
server_scripts {
    'server/main.lua',
    'server/events.lua',
    'server/commands.lua',
}

-- NUI page (optional). Uncomment if you ship an HTML UI.
-- ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js',
    'locales/*.lua',
}

-- Dependencies. Uncomment what your script actually needs.
-- dependencies {
--     'es_extended',  -- ESX framework
--     'oxmysql',      -- DB driver
-- }

-- Mark as escrow-protected if you ever publish via Tebex; leave commented for OSS.
-- escrow_ignore { 'shared/config.lua', 'locales/*.lua' }
