# Compatibility

## What the symbols mean

- ✅ **Verified** — builds in CI **and** passes a smoke test on a real server (`checks.yml`: `paper-smoke`, `fabric-smoke`), and is used by the maintainers.
- 🧪 **Experimental** — builds in CI, not field-verified. Reports welcome: use the [compatibility report](../../../issues/new?template=compatibility_report.yml) form.

## Matrix

| Edition | Minecraft | Java | Status | Notes |
|---|---|---|:---:|---|
| Paper plugin | 26.1.2 | 25 | ✅ | Full feature set. Paper only; Spigot/Bukkit unsupported |
| Fabric mod | 26.1.2 | 25 | ✅ | Fabric Loader 0.18.4+. Fabric API not required. Mod Menu optional |
| Paper plugin | 1.21.4 · 1.21.8 · 1.21.11 | 21 | 🧪 | Compatibility builds |
| Fabric mod | 1.21.4 · 1.21.8 · 1.21.11 | 21 | 🧪 | Compatibility builds |
| Folia | 26.1.2 | 25 | 🧪 | Lean engine: no GUI, grouping, merging or adaptation |
| NeoForge | 26.1.2 | 25 | 🧪 | Engine and settings file |
| Forge | 26.1.2 | 25 | 🧪 | Engine and settings file, no in-game screen |
| Integrations add-on | Paper 26.1.2 | 25 | 🧪 | Needs Kaboomless; PlaceholderAPI and WorldGuard are optional |

## Other plugins and mods

Anything that rewrites explosion code (other explosion optimizers, some anti-grief or physics plugins) can conflict. If you see odd craters, test with only Kaboomless first, then add others back. WorldGuard's own protection flags keep working because they act on the standard Bukkit explosion events.
