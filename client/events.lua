--[[
    client/events.lua
    Client-side network event handlers.
    Convention: prefix all events with the resource name to avoid collisions.
]]

local resourceName = GetCurrentResourceName()

--- Server -> Client: a generic notification.
RegisterNetEvent(resourceName .. ':notify', function(level, message)
    if not Config.Features.enableNotifications then return end

    -- Replace with ESX/QB/ox_lib notification if you use a framework.
    SetNotificationTextEntry('STRING')
    AddTextComponentString(tostring(message))
    DrawNotification(false, true)

    Utils.debug('NOTIFY', ('[%s] %s'):format(level, message))
end)

--- Server -> Client: greet the player on join.
RegisterNetEvent(resourceName .. ':greet', function(playerName)
    Utils.log('info', _U('welcome', playerName))
end)
