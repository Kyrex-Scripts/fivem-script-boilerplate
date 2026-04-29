--[[
    server/commands.lua
    Server-registered commands. Use the third arg `true` to restrict to ace-permissioned users.

    Set up the ace in your server.cfg, e.g.:
        add_ace group.admin command.rl_example allow
        add_principal identifier.steam:XXXX group.admin
]]

RegisterCommand(Config.Commands.reload, function(source, _args, _raw)
    -- source 0 = console; allow console always.
    if source ~= 0 and not IsPlayerAceAllowed(source, 'command.' .. Config.Commands.reload) then
        TriggerClientEvent('chat:addMessage', source, {
            args = { 'System', _U('no_permission') }
        })
        return
    end

    -- Re-load config. In real usage, you'd re-read external state, refresh caches, etc.
    Utils.log('info', _U('reload_complete'))

    if source ~= 0 then
        TriggerClientEvent('chat:addMessage', source, {
            args = { 'System', _U('reload_complete') }
        })
    end
end, true) -- restricted = true; ace check is what actually gates it
