<div align="center">

<img src="docs/assets/banner.svg" alt="Kaboomless — Boom. Without the lag." width="100%">

<a href="../../releases"><img alt="Release" src="https://img.shields.io/github/v/release/MuratSamet02/Kaboomless?include_prereleases&label=release&color=ff6a2b"></a>
<a href="../../actions/workflows/build.yml"><img alt="Build" src="https://img.shields.io/github/actions/workflow/status/MuratSamet02/Kaboomless/build.yml?branch=main&label=build"></a>
<a href="../../actions/workflows/checks.yml"><img alt="Checks" src="https://img.shields.io/github/actions/workflow/status/MuratSamet02/Kaboomless/checks.yml?branch=main&label=checks"></a>
<img alt="Minecraft" src="https://img.shields.io/badge/Minecraft-26.1.2-62b47a">
<img alt="Java" src="https://img.shields.io/badge/Java-25-f89820">
<img alt="Platforms" src="https://img.shields.io/badge/Paper%20%C2%B7%20Fabric-ff2e7e">
<a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/license-MIT-blue"></a>
<a href="../../stargazers"><img alt="Stars" src="https://img.shields.io/github/stars/MuratSamet02/Kaboomless?style=flat&color=ffb02e"></a>

**A fast TNT explosion engine for Paper and Fabric.**
Same craters. No cancelled blasts. A server that keeps its TPS when the TNT starts flying.

[**⬇ Download**](../../releases) · [**🧪 Explosion Lab**](https://MuratSamet02.github.io/Kaboomless/) · [**📚 Docs**](docs/README.md) · [**🐞 Report a bug**](../../issues/new/choose) · [**💬 Discussions**](../../discussions)

**English** · [Türkçe](README.tr.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Русский](README.ru.md)

</div>

---

<details>
<summary><b>📑 Table of contents</b></summary>

- [Why Kaboomless](#-why-kaboomless)
- [At a glance](#-at-a-glance)
- [Features](#-features)
- [Try it](#-try-it)
- [Quick start](#-quick-start)
- [How it works](#-how-it-works)
- [Commands & permissions](#%EF%B8%8F-commands--permissions)
- [Configuration](#%EF%B8%8F-configuration)
- [Integrations & API](#-integrations--api)
- [Compatibility](#-compatibility)
- [Honest limits](#%EF%B8%8F-honest-limits)
- [Measuring it yourself](#-measuring-it-yourself)
- [FAQ](#-faq)
- [Project layout](#%EF%B8%8F-project-layout)
- [Building from source](#%EF%B8%8F-building-from-source)
- [Contributing & community](#-contributing--community)
- [License](#-license)

</details>

## 💥 Why Kaboomless

Vanilla Minecraft computes every explosion by casting about 1,300 rays and re-reading the same blocks again and again. With a TNT cannon, a duper or a griefer's cannon swarm, that is what freezes a server.

Kaboomless replaces that calculation with a far cheaper one — and follows one rule above all others: **it never cancels an explosion.** It makes each one cheaper, merges what is identical, and spreads what is left over a few ticks.

| | Vanilla | Kaboomless |
|---|:---:|:---:|
| Crater | reference | **identical** (`RAY_CACHE`) or very close (`WAVEFRONT`, small blasts only) |
| Cancelled explosions | – | **never** |
| Identical TNT | thousands of entities | merged into one, exact result |
| Dense bursts | all in one tick | grouped, then spread across ticks |
| Reacts to a struggling server | no | **yes** — limits tighten with TPS |
| In-game settings | – | GUI (Paper) / Mod Menu screen (Fabric) |

## 🎯 At a glance

| Edition | Minecraft | Status | Install into |
|---|---|---|---|
| **Paper plugin** | 26.1.2 | ✅ primary — smoke-tested in CI | `plugins/` |
| **Fabric mod** | 26.1.2 | ✅ primary — smoke-tested in CI | `mods/` (Mod Menu optional) |
| Paper 1.21.x · Folia · NeoForge · Forge | various | 🧪 experimental — builds in CI, not field-verified | see [Compatibility](docs/COMPATIBILITY.md) |
| Integrations add-on (PlaceholderAPI + WorldGuard) | Paper 26.1.2 | 🧪 experimental | `plugins/`, next to the main jar |

## ✨ Features

| | |
|---|---|
| ⚡ **Cheaper maths** | `RAY_CACHE` keeps vanilla's rays but looks each block up once instead of dozens of times. `WAVEFRONT` sweeps small blasts even faster. `AUTO` picks per blast. |
| 🧱 **Identical TNT merging** | TNT with the same position, velocity and fuse becomes one entity with the exact same total result. |
| 📚 **Stacked & grouped blasts** | k identical blasts are computed in a single pass; dense bursts in one tick are grouped (Paper). |
| ⏱️ **Time-budgeted** | Block removal is spread over ticks so the main thread never stalls on one huge blast. |
| 🤖 **Self-tuning** | A scale factor follows TPS: relaxed when healthy, tighter when struggling — never cancelling. |
| 🖥️ **Settings in game** | `/tntopt` chest GUI on Paper, Mod Menu screen on Fabric, presets for survival / cannons / servers. |
| 🌍 **Per-world control** | Whitelist or blacklist worlds; `tntoptimizer.bypass` gives trusted players the plain vanilla path. |
| 🧩 **Open integrations** | Public API, PlaceholderAPI placeholders and a WorldGuard region flag (optional add-on jar). |
| 🌐 **5 languages** | English · Türkçe · Deutsch · Español · Русский — messages follow each player's client language. |
| 🎮 **Client FPS help (Fabric)** | Limits explosion particles and rendered TNT. Fabric API is **not** required. |

## 🧪 Try it

The project site has an interactive **Explosion Lab**: a tiny 2D model that runs the vanilla-style rays and the cached version on the *same* terrain and shows that the crater is identical while the number of world reads collapses.

👉 **https://MuratSamet02.github.io/Kaboomless/** *(enable GitHub Pages once — see [docs/REPO_SETUP.md](docs/REPO_SETUP.md))*

## 🚀 Quick start

<table>
<tr><td width="50%" valign="top">

### Paper

1. Download `Kaboomless-Paper-x.y.z.jar` from [Releases](../../releases).
2. Drop it into `plugins/` and start the server.
3. In game: `/tntopt` (alias `/kaboomless`).

*Paper only — Spigot/Bukkit are not supported.*

</td><td width="50%" valign="top">

### Fabric

1. Install Fabric Loader 0.18.4+.
2. Drop `Kaboomless-Fabric-x.y.z.jar` into `mods/`.
3. Optional: [Mod Menu](https://modrinth.com/mod/modmenu) for the settings screen; on a dedicated server edit `config/tntoptimizer.json`.

*Fabric API is not required.*

</td></tr>
</table>

> **Coming from "TNT Optimizer"?** Delete the old jar. On Paper your old `plugins/TNTOptimizer/` settings are imported once, automatically. Commands and permissions did not change.

## 🧠 How it works

```mermaid
flowchart LR
  A[TNT primed] --> B{World exempt or<br/>bypass permission?}
  B -- yes --> V[Plain vanilla path]
  B -- no --> C[Merge identical TNT]
  C --> D{Dense tick?}
  D -- yes --> E[Group nearby blasts]
  D -- no --> F[Pick algorithm]
  E --> F
  F -- "power ≤ 5" --> W[WAVEFRONT]
  F -- larger --> R[RAY_CACHE]
  W --> G[Time-budgeted block removal]
  R --> G
  G --> H[Drops · effects · knockback]
```

| Algorithm | What it does |
|---|---|
| **AUTO** | `WAVEFRONT` for power ≤ 5, `RAY_CACHE` above *(default)* |
| **RAY_CACHE** | Vanilla's ray logic with repeated lookups skipped — crater **identical to vanilla** (verified by fuzz tests) |
| **WAVEFRONT** | Energy spreads block by block, each block read once. Fastest for small blasts; crater close to vanilla but **not** identical |
| **VANILLA** | Changes nothing — useful for comparison |

**Paper** also budgets block removal over ticks, merges drops, limits sounds/particles and groups dense bursts. **Fabric** keeps vanilla's explosion code and only replaces *which blocks are affected* (plus identical-TNT merging); on any error it falls back to vanilla.

## 🕹️ Commands & permissions

| Command | Description |
|---|---|
| `/tntopt` | Settings menu |
| `/tntopt reload` | Reload `config.yml` |
| `/tntopt stats` | Live counters |
| `/tntopt debug` | Tick times, queues, TPS |
| `/tntopt preset <name>` | `vanilla` · `balanced` · `performance` · `lowend` |
| `/tntopt bench [power] [runs]` | Read-only benchmark at your position. Console: `bench <world> <x> <y> <z> [power] [runs]` |
| `/tntopt worlds [mode / add / remove]` | World filter |
| `/tntopt lang <code>` | `auto` · `en` · `tr` · `de` · `es` · `ru` |

| Permission | Default | Meaning |
|---|---|---|
| `tntoptimizer.admin` | op | Use the commands |
| `tntoptimizer.bypass` | nobody (not even ops) | TNT this player ignites takes the plain vanilla path |

## ⚙️ Configuration

Everything is editable in game. The files live at `plugins/Kaboomless/config.yml` (Paper) and `config/tntoptimizer.json` (Fabric). The full reference with every key and default is in **[docs/CONFIGURATION.md](docs/CONFIGURATION.md)**.

```yaml
enabled: true
algorithm: AUTO            # AUTO | WAVEFRONT | RAY_CACHE | VANILLA
blocks-per-tick: 20000
adaptive: true
merge-tnt: true
worlds:
  mode: blacklist          # blacklist = listed worlds stay vanilla
  list: []
respect-gamerules: true    # doTileDrops / tntExplosionDropDecay
language: auto
```

## 🔌 Integrations & API

An optional add-on jar, `Kaboomless-Integrations-x.y.z.jar`, adds:

| PlaceholderAPI | Value |
|---|---|
| `%tntopt_scale%` | adaptive scale, percent |
| `%tntopt_tps%` | observed TPS |
| `%tntopt_fast%` · `%tntopt_grouped%` · `%tntopt_merged%` · `%tntopt_deferred%` | counters |
| `%tntopt_removed%` · `%tntopt_queue%` · `%tntopt_tracked%` | removed blocks, pending work, tracked TNT |

**WorldGuard:** `/rg flag <region> tnt-optimizer deny` makes TNT in that region use the plain vanilla path. WorldGuard's own protection flags keep working.

**Developer API** (Paper):

```java
TntOptimizerApi api = Bukkit.getServicesManager().load(TntOptimizerApi.class);
if (api != null) {
    double tps = api.getTps();
    api.addExemption(loc -> myRegions.contains(loc)); // true = vanilla path there
}
```

Details: [docs/API.md](docs/API.md).

## 🧭 Compatibility

| Platform | 26.1.2 | Older | Notes |
|---|:---:|:---:|---|
| Paper | ✅ | 🧪 1.21.4 / 1.21.8 / 1.21.11 | full feature set |
| Fabric | ✅ | 🧪 1.21.4 / 1.21.8 / 1.21.11 | engine, merging, config screen |
| Folia | 🧪 | – | lean engine only (no GUI, grouping, merging) |
| NeoForge | 🧪 | – | engine and settings file |
| Forge | 🧪 | – | engine and settings file |

✅ verified (builds and passes a real-server smoke test in CI) · 🧪 experimental (builds in CI, not field-verified). Other plugins/mods that rewrite explosion code can conflict. More in [docs/COMPATIBILITY.md](docs/COMPATIBILITY.md).

## ⚠️ Honest limits

- **WAVEFRONT** craters differ slightly from vanilla and can be smaller in hard blocks. Pick `RAY_CACHE` for identical craters.
- **Paper:** damage and knockback approximate vanilla's formula (no armor/enchantment effects). Test cannon builds on your server first.
- **Fabric:** block removal still uses vanilla code, so very large blasts are not accelerated there. Two experimental, **off-by-default** options spread work over ticks (`deferBlocks`, `denseDefer`); their benefit is unmeasured.
- **Grouping (Paper)** computes dense blasts at the start of the next tick; below the threshold the vanilla path runs untouched.
- **Fabric merging** applies at most 128 explosions per merged TNT (and about 30 ms per tick).

## 📏 Measuring it yourself

We deliberately do not publish headline "×N faster" numbers: they depend on hardware, map and TNT count.

- `/tntopt bench` runs vanilla-style rays and our algorithms on *your* terrain and prints time, world reads and crater.
- Every CI run boots a real Paper and Fabric server and prints the same table in the job summary.
- For whole-server comparisons use [spark](https://spark.lucko.me/) before and after.
- In one internal test (flat terrain, power 4) world reads dropped from about 10,000 to 610 — an illustration, not a promise.

## ❓ FAQ

<details><summary><b>Are explosions cancelled?</b></summary>

No. The Paper budget defers extra explosions to the next tick instead of deleting them.
</details>

<details><summary><b>The crater differs from vanilla. What now?</b></summary>

Set `algorithm: RAY_CACHE`. Only `WAVEFRONT` (small blasts, picked automatically by `AUTO`) is allowed to differ.
</details>

<details><summary><b>Do I need it on the client too?</b></summary>

Not for a Fabric server. Install it on the client for the particle/TNT-render limits and the settings screen.
</details>

<details><summary><b>Does it work with WorldGuard / PlaceholderAPI?</b></summary>

Yes, through the optional Integrations add-on jar. WorldGuard's own protection flags keep working.
</details>

<details><summary><b>Why are some builds marked experimental?</b></summary>

The Paper and Fabric 26.1.2 builds are verified in CI; the others only build there. See [Compatibility](#-compatibility).
</details>

More in [docs/FAQ.md](docs/FAQ.md).

## 🗂️ Project layout

```text
common/            pure-Java engine, algorithms, i18n, SelfTest (no Minecraft dependency)
paper/             Paper plugin            paperfolia/   Folia (lean)
paper121/          Paper 1.21.x builds     paperstats/   Paper + optional bStats
paperintegrations/ PlaceholderAPI + WorldGuard add-on
fabric/ fabric121/ Fabric mod (26.1.2 and 1.21.x)
neoforge/ forge/   experimental loaders
tools/             static checks, i18n generator, smoke tests, release notes
docs/              documentation and the project site (docs/site)
.github/           workflows, issue and PR templates
```

Architecture notes: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## 🛠️ Building from source

Requires **JDK 25** and Gradle.

```bash
gradle :paper:build              # Paper plugin   → paper/build/libs/
gradle :fabric:build             # Fabric mod     → fabric/build/libs/
java tools/Compile.java /tmp/o common/src && java -cp /tmp/o dev.tntoptimizer.core.SelfTest   # core tests
```

Experimental modules are switched on with flags (`-Pfolia=true`, `-Pneoforge=true`, `-Pforge=true`, `-Pbstats=true`, `-Pintegrations=true`). GitHub Actions builds everything on each push to `main`; see [docs/RELEASING.md](docs/RELEASING.md).

## 🤝 Contributing & community

- 🐞 [Report a bug](../../issues/new?template=bug_report.yml) · 💡 [Request a feature](../../issues/new?template=feature_request.yml) · 🧪 [Report compatibility](../../issues/new?template=compatibility_report.yml)
- 📖 [CONTRIBUTING.md](CONTRIBUTING.md) · 🤲 [Code of Conduct](CODE_OF_CONDUCT.md) · 🔐 [Security policy](SECURITY.md) · 🆘 [Support](SUPPORT.md)
- 🗺️ [Roadmap](docs/ROADMAP.md) · 📝 [Changelog](CHANGELOG.md) · 🌐 [Translating](docs/TRANSLATING.md)

## 📄 License

[MIT](LICENSE) © Kaboomless contributors

<div align="center"><sub>Boom. Without the lag.</sub></div>
