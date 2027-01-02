Run from root: texlua tests/fix11/test_shortcuts.lua main.lua; texlua tests/fix11/test_field_radar.lua main.lua. Uses synthetic engine fixtures, not device validation.

Integrated Items passives: texlua tests/fix11/test_support.lua main.lua.

Hotfix registry: texlua tests/fix11/test_item_registry.lua main.lua complete (full synthetic coordinator startup).

**Mandatory Lua 5.1 gate:** from repo root run `lua5.1 tests/fix11/test_lua51_boot.lua main.lua complete` before building release ZIPs. Do not substitute newer Lua.

Fix 12: tests cover assignable map actions, both tile zoom directions and preserved HUD settings, bare and SELECT X/Y/L1/R1/L2/R2/L3/R3, logical/SDL/raw input, contexts, and legacy controls. Physical controller and Android verification remain pending.
