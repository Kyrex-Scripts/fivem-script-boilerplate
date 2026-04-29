--[[
    client/main.lua
    Client-side entry point. Runs in each player's game.
]]

local resourceName = GetCurrentResourceName()
local isReady = false

-- Lifecycle: resource has finished loading on this client.
AddEventHandler('onClientResourceStart', function(name)
    if name ~= resourceName then return end
    isReady = true
    Utils.log('info', ('[%s] client started'):format(resourceName))
end)

-- Lifecycle: resource is being stopped. Clean up threads, blips, peds, props here.
AddEventHandler('onClientResourceStop', function(name)
    if name ~= resourceName then return end
    isReady = false
    -- TODO: cleanup any spawned entities, NUI focus, blips, etc.
end)

-- Example: a simple ticking thread. Replace with your own logic.
CreateThread(function()
    while not isReady do Wait(500) end

    while isReady do
        -- Heartbeat-style work goes here. Keep Wait > 0 to avoid hogging the main thread.
        Wait(60000) -- 60s
        Utils.debug('CLIENT', 'tick')
    end
end)

-- Export an example function so other resources can call into us.
-- Usage from another resource:  exports['fivem-script-boilerplate']:isReady()
exports('isReady', function()
    return isReady
end)
