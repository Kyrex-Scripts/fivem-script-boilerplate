--[[
    shared/config.lua
    Single source of truth for all tunable values. NEVER hardcode anywhere else.
]]

Config = {}

-- General
Config.Debug              = false      -- Set true to enable verbose logging.
Config.Locale             = 'en'       -- See /locales for available languages.
Config.Framework          = 'standalone' -- 'standalone' | 'esx' | 'qbcore'

-- Command names. Configurable so server owners can rebind without editing code.
Config.Commands = {
    example = 'example',  -- /example
    reload  = 'rl_example', -- /rl_example (admin only)
}

-- Permissions. Use ace permissions on your server for these.
Config.AdminAce = 'group.admin'

-- Example feature toggles
Config.Features = {
    enableNotifications = true,
    enableNUI           = false,
    cooldownSeconds     = 5,
}

-- Sample positional data
Config.Locations = {
    -- vector4(x, y, z, heading)
    spawnPoint = vector4(-269.4, -955.4, 31.2, 205.0),
}
