# Classic Plus — Complete Edition

**Nightly / experimental prerelease — v1.0.0-beta.15-fix.2**

[Download Android mod ZIP](dist/ClassicPlus_Complete_Edition_v1.0.0-beta.15-fix.2.zip) · [Nightly notes](NIGHTLY.md)

Android validation pending; 28 adapted synthetic test suites passed on combined project. Backup save. Install Complete OR individual modules, never both. No base ROM included. The root main.lua is the exact assembled entrypoint contained in ZIP; the older modular builder is a historical baseline.

---

## Prior documentation (historical)

# Classic Plus — Complete Edition
**Beta 1 · 1.0.0-beta.1 · Public testing preview**

License/documentation packaging revision 1 (identical runtime).

Three Classic Plus editions in one importable mod for Gen1recomp (API 3),
American Red/Blue/Yellow. Integration targets Gen1recomp v0.4.17; actual
Android gameplay is pending, so please back up your save before testing.

## Download and install
1. Download the ZIP from [dist](dist/ClassicPlus_Complete_Edition_v1.0.0-beta.1-license.1.zip).
2. Back up your save. Disable the separate Classic Plus Exploration, Items,
   Battle and any obsolete CP01/CP02 builds. Do not load those alongside Complete.
3. Import the ZIP through Gen1recomp's mod manager without unpacking it.
4. Enable Complete. In the mod manager, open Complete's Settings. Exploration,
   Items and Battle are all ON by default. Switch any module OFF if desired.
5. Save your preferences and restart/reload the game from the launcher. Switching
   modules mid-session is not supported: registered shops and content must
   rebuild cleanly. DexNav retains the active editions' individual settings.

### Included
| Exploration R38 | Items Alpha 2 Fix 4 | Battle Alpha 4 |
|---|---|---|
| DexNav, Local/World Map, radar, Itemfinder | Custom shops, stock replacement, item economy | Classic/Balanced/Competitive presets |
| Registered SELECT items, fishing, movement trails | Key Escape Rope, reusable TMs, passive item effects | Configurable 24-hour rematch cooldown, map markers |
| Party Moves TM/HM interface, trade/game-corner catalog | Rocket Master Ball merchant; Coin Case effects | Special one-time scientist/Dojo rematches |
| Safari passes (500/1000/2000 steps) | Shop and bag integration | League progress and compatibility exports |

The original module code is kept in `modules/`. `complete.lua` isolates save
and configuration namespaces and maps cross-module lookups. The build combines
those three identical entrypoints into one Lua file. A disabled module registers
none of its changes. Features owned by another active module remain (e.g.
Exploration's Game Corner catalog and fishing are separate from Items' shop
balance). This is not a hot toggle or a rollback of changes already saved.

### Saves and limitations
On load, Complete copies available standalone mod data into its own namespaced
save bucket once per module/campaign, keeping the old data intact and not
overwriting existing Complete state. Native saves and inventory are not reset.
This migration is tested with a synthetic host, not a real Android save;
keep your backup. Switching back to old standalone builds does not migrate
Complete's newer progress back. Native launcher option values may need
reconfiguration; stored campaign settings are copied. Actual rendering, device
input, save import and balance need playtesting. Secret refuge (R39) is not part
of this release.

### Build / test locally
Python 3: `python3 build.py` produces the importable ZIP under `dist/`.
`python3 build.py --standalones` also builds individual runtime ZIPs from the
same module sources. Lua testing instructions: [tests](tests/README.md).
For a bug: open an Issue with version, game, OS/device, enabled modules,
steps to reproduce, expected/actual behavior and a screenshot if relevant.
Do not include ROMs, passwords or private save files.

---

## Português (Brasil)
**Beta 1 de testes públicos, não versão final estável.**

A Complete reúne **Exploration R38, Items Alpha 2 Fix 4 e Battle Alpha 4**.
Faça backup do save, desative as três edições independentes e CP01/CP02
antigos; importe o ZIP sem descompactar pelo gerenciador de mods. Em Settings
da Complete, os três módulos vêm ligados. Desligue o que não quiser, salve
e reinicie o jogo pelo launcher. O menu DexNav mantém as opções internas
dos módulos ativos. Desligar não desfaz mudanças já gravadas no save.
A migração dos dados anteriores copia os dados disponíveis sem apagar o
original; a validação em Android e migração real ainda estão pendentes.
O refúgio secreto R39 permanece para uma futura atualização.

Para relatar bugs, abra uma Issue com versão do jogo, aparelho, módulos
ativos, passos, comportamento esperado/observado e print, se possível.
Não envie ROMs ou dados privados. O mod é independente e não inclui ROMs.

**Automated check:** 23,957 synthetic assertions passed. See [test results](docs/TEST_RESULTS.txt). This count is not a substitute for Android playtesting.

## License / Licença

[Classic Plus Personal Use and Distribution License v1.0](LICENSE). New packages include the license and notice. The original Beta 1 ZIP and tag remain unchanged. Prior GPL-3.0-only grants on Exploration v1.0.2 are preserved; see [historical license](LICENSES/GPL-3.0-only-legacy.txt). Third-party terms remain unaffected. Source available for non-commercial personal use, not OSI open source.
