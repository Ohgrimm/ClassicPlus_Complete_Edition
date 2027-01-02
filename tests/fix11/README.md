Run from root: texlua tests/fix11/test_shortcuts.lua main.lua; texlua tests/fix11/test_field_radar.lua main.lua. Uses synthetic engine fixtures, not device validation.

Integrated Items passives: texlua tests/fix11/test_support.lua main.lua.

Hotfix registry: texlua tests/fix11/test_item_registry.lua main.lua complete (full synthetic coordinator startup).

**Mandatory Lua 5.1 gate:** from repo root run `lua5.1 tests/fix11/test_lua51_boot.lua main.lua complete` before building release ZIPs. Do not substitute newer Lua.
