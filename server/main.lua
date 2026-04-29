--[[
    server/main.lua
    Server-side entry point. Runs ONCE on the server (shared across all players).
]]

local resourceName = GetCurrentResourceName()

AddEventHandler('onResourceStart', function(name)
    if name ~= resourceName then return end
    Utils.log('info', ('[%s] server started (v%s)'):format(
        resourceName,
        GetResourceMetadata(resourceName, 'version', 0) or '?'
    ))
end)

AddEventHandler('onResourceStop', function(name)
    if name ~= resourceName then return end
    -- TODO: persist state, close DB pools, etc.
end)

--- Greet players when they finish connecting.
AddEventHandler('playerJoining', function()
    local src = source
    local name = GetPlayerName(src) or 'player'
    TriggerClientEvent(resourceName .. ':greet', src, name)
end)

-- Server-side export example.
-- Usage:  exports['fivem-script-boilerplate']:getVersion()
exports('getVersion', function()
    return GetResourceMetadata(resourceName, 'version', 0)
end)
