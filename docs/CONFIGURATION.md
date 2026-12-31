# Configuration reference

Paper reads `plugins/Kaboomless/config.yml`; Fabric/NeoForge/Forge read `config/tntoptimizer.json`. Most options can be changed in game (Paper: `/tntopt`; Fabric: Mod Menu). The Paper config is reloaded with `/tntopt reload`.

#### Paper — `/tntopt`

| Command | Description |
|---|---|
| `/tntopt` | Opens the settings menu |
| `/tntopt reload` | Reloads `config.yml` |
| `/tntopt stats` | Shows statistics |
| `/tntopt debug` | Diagnostics: tick times, queues, TPS |
| `/tntopt preset <name>` | Applies a preset: `vanilla`, `balanced`, `performance`, `lowend` |
| `/tntopt bench [power] [runs]` (console: `bench <world> <x> <y> <z> [power] [runs]`) | Read-only benchmark at your position: vanilla-style vs our algorithms (time, world reads, crater) |
| `/tntopt lang <code>` | Sets the language (auto/en/tr/de/es/ru) |

Permission: `tntoptimizer.admin` (default: op)

| Setting | Default | Description |
|---|---|---|
| `enabled` | `true` | Master switch |
| `tnt-only` | `true` | TNT and TNT minecarts only |
| `engine` | `true` | Fast engine. Vanilla runs when off |
| `algorithm` | `AUTO` | AUTO / WAVEFRONT / RAY_CACHE / VANILLA |
| `auto-wavefront-max-power` | `5.0` | WAVEFRONT limit used by AUTO |
| `blocks-per-tick` | `20000` | Blocks removed per tick |
| `drop-percent` | `100` | Drop rate (%) |
| `merge-drops` | `true` | Drops fall as one stack |
| `explosions-per-tick` | `0` | Explosion budget per tick (0 = unlimited). Excess is deferred |
| `effects-per-tick` | `6` | Sounds/particles per tick |
| `adaptive` | `true` | Tightens grouping and budgets when TPS drops |
| `dense-grouping` | `true` | Group nearby blasts when too many happen in one tick |
| `dense-threshold` | `12` | Blasts per tick before grouping starts |
| `group-cell` | `1.5` | Grouping cell size in blocks (larger = stricter) |
| `merge-tnt` | `true` | Merge identical TNT into one entity |
| `merge-min` | `24` | Start scanning when this many TNT are tracked |
| `tick-time-budget-ms` | `12` | Max time the plugin may use per tick (ms) |
| `max-velocity` | `10.0` | Max velocity an explosion can give an entity (0 = off) |
| `metrics-plugin-id` | `0` | bStats plugin ID (0 = off, nothing is sent). Only effective in the bStats build; admins can disable via plugins/bStats/config.yml |
| `language` | `auto` | `auto` (each player's client language), `en`, `tr`, `de`, `es` or `ru` |

#### Fabric — Mod Menu or `config/tntoptimizer.json`

Algorithm, scope (TNT only / all explosions), AUTO limit, resistance factor, adaptive rays, automatic adaptation, identical TNT merging, client particle limit and distance, TNT render limit, budget and distance.

### Additional Paper settings

| Setting | Default | Description |
|---|---|---|
| `worlds.mode` | `blacklist` | `blacklist`: listed worlds stay vanilla. `whitelist`: only listed worlds are optimized |
| `worlds.list` | `[]` | World names (manage with `/tntopt worlds add/remove`) |
| `respect-gamerules` | `true` | Honor the block-drops rule (`doTileDrops` / `blockDrops`) and `tntExplosionDropDecay` |
| `update-check.enabled` | `false` | Ask the GitHub releases API (async, every 12 h) and tell admins about a newer version. Never downloads anything |
| `update-check.repo` | `""` | `owner/repository` for the update check |

Permission `tntoptimizer.bypass` (default: nobody) gives a player the plain vanilla path for TNT they ignite.

### Fabric / NeoForge / Forge — `config/tntoptimizer.json`

| Key | Default | Description |
|---|---|---|
| `enabled` | `true` | Master switch |
| `allExplosions` | `false` | `false`: TNT only; `true`: every explosion |
| `algorithm` | `AUTO` | `AUTO` / `WAVEFRONT` / `RAY_CACHE` / `VANILLA` |
| `autoMaxPower` | `5.0` | `WAVEFRONT` limit used by `AUTO` |
| `resistanceFactor` | `1.0` | Scales block resistance |
| `adaptiveRays` | `true` | Fewer rays for far-away or low-power blasts |
| `adaptive` | `true` | Tighten limits when TPS drops |
| `mergeTnt` | `true` | Merge identical TNT |
| `maxMergedExplosions` | `128` | Cap per merged TNT |
| `reduceParticles` · `particleBudget` · `particleCullDistance` | `true` · `200` · `64` | Client explosion-particle limits |
| `limitTntRender` · `tntRenderBudget` · `tntRenderDistance` | `true` · `150` · `64` | Client rendered-TNT limits |
| `deferBlocks` · `deferBlocksPerTick` | `false` · `20000` | **Experimental.** Spread block removal of huge blasts over ticks. Benefit unmeasured |
| `denseDefer` · `denseDeferThreshold` | `false` · `24` | **Experimental.** Defer blasts above the per-tick threshold to later ticks (never cancelled). Not the same as Paper's grouping |
