# FiveM Script Boilerplate

A production-ready boilerplate for building [FiveM](https://fivem.net/) resources. Opinionated structure, security-first defaults, and conventions that scale from a single command to a full gameplay system.

[![Lua Lint](https://github.com/yourusername/fivem-script-boilerplate/actions/workflows/lint.yml/badge.svg)](https://github.com/yourusername/fivem-script-boilerplate/actions/workflows/lint.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

---

## Features

- ✅ **Manifest v2** (`fx_version 'cerulean'`, Lua 5.4)
- ✅ **Clean separation** of `client/`, `server/`, `shared/`, `html/`, `locales/`
- ✅ **Config-driven** — every tunable lives in `shared/config.lua`
- ✅ **i18n support** — `_U('key', args...)` translation helper
- ✅ **Security-first event handlers** — payload validation, rate limiting, action whitelists
- ✅ **Ace permissions** for admin commands
- ✅ **Exports** for inter-resource communication
- ✅ **NUI scaffolding** (HTML/CSS/JS) with Lua <-> JS bridge
- ✅ **Framework-agnostic** — works standalone, easy to plug into ESX or QBCore
- ✅ **CI lint** via GitHub Actions
- ✅ **Issue & PR templates**

---

## Project Structure

```
fivem-script-boilerplate/
├── fxmanifest.lua          # Resource manifest (entry point)
├── shared/
│   ├── config.lua          # All tunable values
│   └── utils.lua           # Pure utilities (debug, log, math)
├── client/
│   ├── main.lua            # Client entry / lifecycle
│   ├── events.lua          # Net event handlers
│   └── commands.lua        # Local chat commands
├── server/
│   ├── main.lua            # Server entry / lifecycle
│   ├── events.lua          # Net event handlers (validated!)
│   └── commands.lua        # Admin / ace-gated commands
├── locales/
│   ├── en.lua              # English strings
│   └── loader.lua          # _U() resolver
├── html/                   # Optional NUI
│   ├── index.html
│   ├── style.css
│   └── script.js
└── .github/                # Issue/PR templates + CI
```

---

## Quick Start

### 1. Use as a template

Click **"Use this template"** on GitHub or:

```bash
git clone https://github.com/yourusername/fivem-script-boilerplate.git my-resource
cd my-resource
rm -rf .git && git init
```

### 2. Rename the resource

Rename the folder to your resource name. The folder name **is** the resource name in FiveM.

### 3. Update `fxmanifest.lua`

Edit `author`, `description`, `version`, and `repository`.

### 4. Drop into your server

```
[your-server]/resources/[my-category]/my-resource/
```

### 5. Add to `server.cfg`

```cfg
ensure my-resource
```

### 6. Test in-game

```
/example          # local client command
/rl_example       # admin-only (requires ace permission)
```

---

## Configuration

All tunables live in [`shared/config.lua`](shared/config.lua). Edit there, never hardcode in client/server files.

```lua
Config.Debug    = true
Config.Locale   = 'en'
Config.Features = {
    enableNotifications = true,
    cooldownSeconds     = 5,
}
```

To enable admin commands, in your `server.cfg`:

```cfg
add_ace group.admin command.rl_example allow
add_principal identifier.steam:110000100000000 group.admin
```

---

## Adding a New Locale

1. Copy `locales/en.lua` to `locales/fr.lua` (or whichever code).
2. Translate the values, keep the keys.
3. Add the file to `fxmanifest.lua` shared_scripts.
4. Set `Config.Locale = 'fr'`.

---

## Security Notes

This boilerplate follows three rules everyone forgets:

1. **Never trust the client.** Every `RegisterNetEvent` on the server validates types, ranges, and whitelists actions. Clients are adversarial.
2. **Rate limit per player.** `server/events.lua` shows the pattern.
3. **Ace permissions, not name checks.** Admin commands gate on `IsPlayerAceAllowed`, not username strings.

---

## Exports

| Side   | Export       | Description                          |
|--------|--------------|--------------------------------------|
| Client | `isReady()`  | Returns true when client is loaded   |
| Server | `getVersion()` | Returns the resource version       |

Use from another resource:

```lua
local v = exports['fivem-script-boilerplate']:getVersion()
```

---

## Contributing

PRs welcome! See [`.github/PULL_REQUEST_TEMPLATE.md`](.github/PULL_REQUEST_TEMPLATE.md). Run `luacheck` locally before pushing — CI will block otherwise.

```bash
luacheck . --globals Config Utils Locales _U exports
```

---

## License

MIT — see [LICENSE](LICENSE). Use it commercially, fork it, sell it, whatever.

---

## Credits

Built for the FiveM community. Inspired by patterns from ESX, QBCore, and ox_lib codebases.
