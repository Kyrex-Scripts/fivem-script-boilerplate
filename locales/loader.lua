--[[
    locales/loader.lua
    Resolves Config.Locale to the loaded translation table and exposes _U().
]]

Locales = Locales or {}

--- Translate a key with optional sprintf-style args.
--- Falls back to the key itself if the translation is missing.
--- Example: _U('welcome', playerName) where en.welcome = 'Welcome, %s!'
function _U(key, ...)
    local lang = (Config and Config.Locale) or 'en'
    local pack = Locales[lang] or Locales.en or {}
    local value = pack[key]

    if value == nil then
        return ('[missing:%s:%s]'):format(lang, tostring(key))
    end

    if select('#', ...) > 0 then
        local ok, formatted = pcall(string.format, value, ...)
        return ok and formatted or value
    end

    return value
end
