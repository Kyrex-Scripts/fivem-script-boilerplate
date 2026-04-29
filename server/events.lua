--[[
    server/events.lua
    Server-side network event handlers.

    SECURITY RULE: NEVER trust client-sent data. Always validate.
    A malicious client can fire any RegisterNetEvent at any time with any payload.
]]

local resourceName = GetCurrentResourceName()

--- Client -> Server: example action request.
--- Demonstrates input validation, rate limiting, and structured logging.
local lastActionByPlayer = {} -- [src] = timestamp

RegisterNetEvent(resourceName .. ':requestAction', function(payload)
    local src = source

    -- 1. Validate payload shape.
    if type(payload) ~= 'table' or type(payload.action) ~= 'string' then
        Utils.log('warn', ('Invalid payload from %d'):format(src))
        return
    end

    -- 2. Rate limit per player.
    local now = os.time()
    local last = lastActionByPlayer[src] or 0
    if (now - last) < Config.Features.cooldownSeconds then
        TriggerClientEvent(resourceName .. ':notify', src, 'warn',
            _U('cooldown_active', Config.Features.cooldownSeconds - (now - last)))
        return
    end
    lastActionByPlayer[src] = now

    -- 3. Whitelist allowed actions (NEVER execute arbitrary client-supplied strings).
    local allowed = { ping = true, status = true }
    if not allowed[payload.action] then
        Utils.log('warn', ('Disallowed action "%s" from %d'):format(payload.action, src))
        return
    end

    -- 4. Do the work.
    Utils.debug('ACTION', ('player=%d action=%s'):format(src, payload.action))
    TriggerClientEvent(resourceName .. ':notify', src, 'info', 'Action OK: ' .. payload.action)
end)

--- Cleanup per-player state on drop.
AddEventHandler('playerDropped', function()
    local src = source
    lastActionByPlayer[src] = nil
end)
