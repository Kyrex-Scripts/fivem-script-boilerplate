--[[
    shared/utils.lua
    Pure utility functions. No side effects. Available on client AND server.
]]

Utils = {}

--- Conditional debug logger. Respects Config.Debug.
--- @param tag string Short tag for grep-ability (e.g. "MAIN", "DB").
--- @param msg string Message to log.
function Utils.debug(tag, msg)
    if Config and Config.Debug then
        print(('^3[DEBUG][%s]^7 %s'):format(tag, tostring(msg)))
    end
end

--- Standard log levels with color codes (FiveM console colors).
--- @param level 'info'|'warn'|'error'
--- @param msg string
function Utils.log(level, msg)
    local prefix = {
        info  = '^2[INFO]^7',
        warn  = '^3[WARN]^7',
        error = '^1[ERROR]^7',
    }
    print(('%s %s'):format(prefix[level] or prefix.info, tostring(msg)))
end

--- Safe table key existence check. Returns false for nil tables.
function Utils.has(t, key)
    return type(t) == 'table' and t[key] ~= nil
end

--- Round a number to N decimal places.
function Utils.round(n, decimals)
    decimals = decimals or 0
    local mult = 10 ^ decimals
    return math.floor(n * mult + 0.5) / mult
end

--- Returns distance between two vector3 points.
function Utils.dist(a, b)
    return #(a - b)
end

--- Shallow clone a table. Use for safe config copies before mutation.
function Utils.clone(t)
    local out = {}
    for k, v in pairs(t) do out[k] = v end
    return out
end
