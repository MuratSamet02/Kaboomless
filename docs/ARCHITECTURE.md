# Architecture

## Modules

| Module | Role |
|---|---|
| `common/` | Pure Java, no Minecraft dependency: algorithms (`RAY_CACHE`, `WAVEFRONT`, vanilla baseline), stacked/grouped explosions, adaptive scale, i18n, `SelfTest` |
| `paper/` | Paper plugin: event handling (`Explosions`), settings GUI, commands, API, update checker |
| `paperfolia/` · `paper121/` · `paperstats/` | Folia (lean), Paper 1.21.x, Paper + optional bStats — built from the same sources with different excludes/flags |
| `paperintegrations/` | Separate add-on plugin: PlaceholderAPI expansion and WorldGuard flag, talking to Kaboomless only through `TntOptimizerApi` |
| `fabric/` · `fabric121/` | Fabric mod: mixins around explosion block selection and primed TNT, config screen |
| `neoforge/` · `forge/` | Experimental loader ports sharing the Fabric core logic |
| `tools/` | `Compile.java`, `Check.java`, `gen_i18n.py`, smoke tests, release notes, publish helper |

## Data flow (Paper)

```mermaid
sequenceDiagram
  participant W as World
  participant E as Explosions (listener)
  participant C as common engine
  participant Q as Block queue
  W->>E: ExplosionPrimeEvent
  E->>E: exempt? (world filter / bypass / API exemptions)
  E->>C: compute crater (RAY_CACHE or WAVEFRONT)
  C-->>E: positions (+ stacked count k)
  E->>Q: enqueue block removal (time-budgeted)
  Q->>W: remove blocks over ticks, merged drops, limited effects
  E->>W: damage + knockback (scaled by k)
```

## Design rules

1. Never cancel an explosion; defer or make it cheaper.
2. `RAY_CACHE` is a pure optimization: identical crater, verified by fuzz tests against the vanilla baseline.
3. Optional/experimental behaviour is off by default, isolated (separate mixin config, separate module, reflection with fallbacks) and labelled.
4. Fabric keeps vanilla's explosion code and replaces only block selection; any error falls back to vanilla.
5. Player-visible text lives in one table (`tools/gen_i18n.py`) and is generated for Paper and the Fabric lang files.
6. Keep identifiers stable across the rename: `/tntopt`, `tntoptimizer.*`, mod id `tntoptimizer`, package `dev.tntoptimizer`.

## Quality gates

- `common/` `SelfTest`: golden craters, fuzz (RAY_CACHE = vanilla), invariants, world-boundary, translation consistency.
- CI smoke tests boot real Paper and Fabric servers, detonate TNT and scan logs.
- Experimental jobs are `continue-on-error` so they can never block a release of the verified builds.
