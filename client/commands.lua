--[[
    client/commands.lua
    Client-registered chat commands. Use these for purely-local actions.
    For anything that touches DB, money, inventory — register the command on the SERVER.
]]

local lastUsed = 0

RegisterCommand(Config.Commands.example, function(_, args)
    local now = GetGameTimer() / 1000
    if (now - lastUsed) < Config.Features.cooldownSeconds then
        local remaining = math.ceil(Config.Features.cooldownSeconds - (now - lastUsed))
        Utils.log('warn', _U('cooldown_active', remaining))
        return
    end
    lastUsed = now

    -- Example body. Replace with your own logic.
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    Utils.log('info', ('Example command at %s'):format(coords))
end, false) -- false = anyone can run it client-side

-- Optional: chat suggestion (autocomplete in the F8/T chat).
TriggerEvent('chat:addSuggestion', '/' .. Config.Commands.example, _U('cmd_example_help'))
