# 1.0.0-beta.15-fix.12-preview.1

- Register MAP STYLE on a single field shortcut to alternate Classic and Dragon. Each style keeps its settings. L1 and R1 no longer force separate styles; each is assignable.
- ZOOM OUT and ZOOM IN are separate field actions: adjust the outdoor or indoor tile-view range by two tiles (8–48). They switch to fixed manual range so zoom affects the visible tiles. The configured HUD size, HUD scale and radar size are preserved. Small/adaptive maps may change viewport shape when switching to fixed manual range.
- SELECT + X/Y, bare L1/R1, and L3/R3 with or without SELECT are separate slots. Stick clicks require controller/runtime support. Existing field shortcuts and contextual inherit/NONE are preserved. Battle registrations remain item-only.
- Optional bare L2/R2 map zoom remains enabled by default; disable L2/R2 MAP ZOOM to assign those triggers freely. Registered zoom actions work regardless of that toggle.
- Settings: DexNav > Mod Settings > Exploration > Field Shortcuts > Registered Shortcuts. MAP STYLE and tile zoom settings remain accessible in map settings. Speed remains in the native game menu.
- Compatible IDs preserved. Back up your save and install Complete OR standalone editions. Test preview: real Android/controller behavior is not yet verified.

# 1.0.0-beta.15-fix.11.2

**Critical loader hotfix:** Fix 11 / 11.1 exceed the Lua 5.1 limit of 60 upvalues in the Items entrypoint, causing the entire mod to fail before save validation. Split profile setup and custom item registration into a separate closure; the entrypoint has 50 Lua 5.1 upvalues. Mod ID and custom item IDs are unchanged. No gameplay or rate changes. Use a backup save from before item removal.

- Lua 5.1 compilation and 660 registry assertions passed, plus 373 additional checks. Android pending.

# 1.0.0-beta.15-fix.11.1

- Complete Fix 11.1 incorporates the Fix 11 field/controller and habitat features. Custom item IDs are registered before optional Items setup; disabling Items or selecting Original retains inert Link Cord/Bottle Cap/Gold Bottle Cap IDs without creating quantities. Active profiles retain normal item effects and Celadon stock. Standalone Exploration help synchronized; Items 11.1 source matches the integrated module.
- 1229 passing synthetic assertions. Android validation pending.

# Fix 11 — field moves, fishing, controller and radar

- FIELD MOVES replaces FIELD HMs, retaining saved registrations. Acquired (Bag/PC), learned or available HMs appear; unavailable moves are gray and cannot execute. DIG/TELEPORT retain their selected modes; FLY, CUT, SURF, STRENGTH and FLASH respect native requirements.
- FISHING: one registered shortcut opens OLD ROD, GOOD ROD and SUPER ROD. Unowned or unavailable rods are gray. Individual rod shortcuts remain available.
- SELECT + START, L1, R1, L2 and R2: independent contextual registered shortcuts. Bare L1/R1 switch Classic/Dragon; bare L2/R2 retain zoom. SELECT + START no longer opens the native START menu; bare START and native soft reset remain intact.
- Overworld PokéRadar: size 50 and AUTO SIZE off on upgrade. Scale is no longer limited by map width; reposition when necessary. Scale can decrease only when no non-overlapping screen position physically fits. Manual adjustments and START radar remain independent.
- Stackable passives from living Pokémon in slots 4–6: Meowth/Persian outdoors, Diglett/Dugtrio in caves, Paras/Parasect in forests, Rattata/Raticate in other dungeons; Psyduck/Golduck for fishing/Surf. Treasure: +25 percentage points per slot (Viola +10), one common consumable max per eligible battle. Fishing failed-bite rescue +25/+15 pp, Surf speed +25%/+15% per slot (2x cap). Ditto: +100%/+50% rarest encounter weight per slot. Legacy Repel, healing, escape and sleep passives retained. Integrated Items updated; standalone Items and Battle remain on their prior versions.
Settings: DexNav > Mod Settings > Exploration > Field Shortcuts > Registered Shortcuts. Unlock Advanced / Spoilers if needed.

Validation: 569 synthetic assertions in this edition; Lua syntax and ZIP integrity checked. Real Android/physical Bluetooth testing pending. Back up your save. Use Complete OR standalone editions, never both.

- [PT-BR](FIX11_PT-BR.md) / [EN](FIX11_EN.md) / [Test report](TEST_RESULTS_FIX11.json)

# Fix 10 — controller shortcuts

- Bare L1/R1 switch Classic/Dragon; SELECT + L1/R1/L2/R2 register independent contextual field shortcuts. Bare L2/R2 zoom; native speed controls remain blocked. Existing preferences and profiles preserved. 828 synthetic assertion executions; Android/Bluetooth validation pending.
- [PT-BR](FIX10_PT-BR.md) / [EN](FIX10_EN.md) / [Test report](TEST_RESULTS_FIX10.json)

# Fix 9 — main publication

- See bilingual FIX9 notes and synthetic test report. Field controls and shared advanced menu integration. Android validation pending.

# Fix 8 Preview 2 — SELECT hotfix

- Restore the missing stats header coordinate; verify actual HUD rendering and SELECT navigation in both languages. All other behavior unchanged. Android validation pending.

# Fix 8 Preview 1 — experimental

- Contextual Bag and passives (Items), DexNav PT-BR, field item/menu shortcuts, map controls, two-way MOVESET/MOVE7, new-game avatar selection and configurable NG+ (Exploration). Complete integrates both; Battle stays at Fix 7 Preview 1.
- See FIX8_EN.md / FIX8_PT-BR.md. Android validation pending.

# Fix 7 Preview 1 — experimental

- Configurable Nuzlocke, player profile, original avatar sheets, and developer NG+ preparation according to installed modules. See HOTFIX7_EN.md / HOTFIX7_PT-BR.md for scope and limitations.
- No Android validation; existing Fix 6 retains its published status.

# Hotfix 6 — 1.0.0-beta.15-fix.6

- Exploration: controle e atalhos em guia bilíngue, acessível antes do desbloqueio.
- Battle: No Badge Boost (Balanced sem bônus de atributos de insígnias).
- CP Items unchanged (Fix 5). 35/35 synthetic suites passed; Android pending.
- [PT-BR](HOTFIX6_PT-BR.md) / [EN](HOTFIX6_EN.md)

# Hotfix 5 — 1.0.0-beta.15-fix.5 (experimental)

- Correções de interface, atalhos, Bag e novos passivos configuráveis nas edições correspondentes.
- UI, contextual shortcuts, inventory fixes and configurable party support in the corresponding modules.
- [PT-BR](HOTFIX5_PT-BR.md) / [EN](HOTFIX5_EN.md)
- 35/35 synthetic suites passed; Android pending.

# Complete 1.0.0-beta.15 — experimental / nightly

Carries Beta 14; optional existing LUCKY_EGG in first 6 slots grants x1.5 XP, never double-stacks with EXP.ALL Lucky Boost. No new Lucky Egg item ID (absent in native Gen 1); existing EXP.ALL x1.5 default retained. All earlier CP features carried forward.

Based on Android-reported Beta 10. Source syntax and synthetic tests are not Android validation. Back up save before swapping; install ONE Complete at a time, never with standalone modules. No GitHub publication.

# Beta 10 — recovery consolidation (2026-12-31)
Based on Rebuild 3.4, reported working on Android by the user. Runtime code unchanged except exported Complete version. All module versions, IDs, settings, save migration, prices and shops preserved. Poké Doll remains a normal consumable priced 100; no mother gift or Key Item conversion. Beta 9 NPC placement adjustment is deliberately not imported, to preserve the approved runtime. No new mechanics. Comparison against Beta 9 found only the discarded Doll changes, NPC placement adjustment, metadata and whitespace. Lua 5.4 syntax and archive integrity checked; no native engine execution or individual feature validation in this release. Keep the approved 3.4 archive and save backup.

Rebuild 2: Exploration factory from Complete Beta 9 (R41). Items and Battle factories byte-identical to approved Rebuild 1. Coordinator only changes version metadata. Lua 5.4 syntax and ZIP integrity checked; runtime and Android not tested. Keep previous save backup. New Items-dependent features may not work yet.

# Changelog

## Beta 1 — license/documentation revision 1 (2026-12-31)
- Apply the new Classic Plus Personal Use and Distribution License v1.0 to authorized material only; preserve earlier grants and third-party terms.
- Add revised bilingual standalone documentation and a reproducible licensed distribution archive.
- Runtime and mod ID/version unchanged; original Beta 1 ZIP and release remain intact.
## 1.0.0-beta.1 — public testing preview
- Integrates the original R38, Items Alpha 2 Fix 4 and Battle Alpha 4 entrypoints.
- Three default-on independent module switches in the native mod manager.
- Conflicts prevent concurrent loading with any standalone edition.
- Unified namespaced native settings and per-campaign save data.
- Copies available legacy campaign data once, preserving old buckets.
- Keeps DexNav settings and cross-edition links, including Rocket League credits.
- Includes modular build script, sources, tests and Portuguese/English instructions.
- R38 includes transport-dependent trails, Safari passes, and Battle's special rematches.
- R39 secret refuge deferred. Android real-game verification pending.

## Rebuild 3.1
- Restore EXP.ALL full share and optional x1.5 boost from Beta 9.
- Preserve existing Items registry, shops, Battle and Exploration.

Rebuild 3.2: six passive slots, ball and rod bonuses, Nugget payouts, Flute wake. Shops and custom item registrations unchanged. Registry simulation passed; Android pending.

Rebuild 3.4: based on Android-approved 3.2. Adds movement speed choices, cave darkness, expanded Dig/Rope permissions. All 3.3 Poké Doll changes excluded. Lua 5.3 syntax checked; Android and native API behavior untested.
