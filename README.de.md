<div align="center">

<img src="docs/assets/banner.svg" alt="Kaboomless — Bumm. Ohne Lag." width="100%">

<a href="../../releases"><img alt="Release" src="https://img.shields.io/github/v/release/MuratSamet02/Kaboomless?include_prereleases&label=release&color=ff6a2b"></a>
<a href="../../actions/workflows/build.yml"><img alt="Build" src="https://img.shields.io/github/actions/workflow/status/MuratSamet02/Kaboomless/build.yml?branch=main&label=build"></a>
<a href="../../actions/workflows/checks.yml"><img alt="Checks" src="https://img.shields.io/github/actions/workflow/status/MuratSamet02/Kaboomless/checks.yml?branch=main&label=checks"></a>
<img alt="Minecraft" src="https://img.shields.io/badge/Minecraft-26.1.2-62b47a">
<img alt="Java" src="https://img.shields.io/badge/Java-25-f89820">
<img alt="Platforms" src="https://img.shields.io/badge/Paper%20%C2%B7%20Fabric-ff2e7e">
<a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/license-MIT-blue"></a>
<a href="../../stargazers"><img alt="Stars" src="https://img.shields.io/github/stars/MuratSamet02/Kaboomless?style=flat&color=ffb02e"></a>

**Schnelle TNT-Explosions-Engine für Paper und Fabric. Gleiche Krater, keine abgebrochenen Explosionen.**

[**⬇ Herunterladen**](../../releases) · [**🧪 Explosionslabor**](https://MuratSamet02.github.io/Kaboomless/) · [**📚 Doku**](docs/README.md) · [**🐞 Fehler melden**](../../issues/new/choose) · [**💬 Diskussionen**](../../discussions)

[English](README.md) · [Türkçe](README.tr.md) · **Deutsch** · [Español](README.es.md) · [Русский](README.ru.md)

</div>

---


**Schnelle Explosions-Engine für riesige TNT-Explosionen — Paper-Plugin & Fabric-Mod**

### ✨ Funktionen

- ⚡ **Schnelle Explosionsberechnung:** ersetzt die 1352-Strahlen-Berechnung von Vanilla durch Algorithmen, die deutlich weniger Blöcke lesen.
- 💣 **Keine Explosion wird abgebrochen:** Jedes TNT explodiert. Optional (Paper) wird Überlast verschoben, nie gelöscht.
- 🧱 **Zusammenführen identischer TNT:** TNT mit gleicher Position, Geschwindigkeit und Zündschnur wird zu einer Entity (exaktes Ergebnis).
- 📚 **Gestapelte Explosionen:** k identische Explosionen werden in einem Durchgang berechnet, mit demselben Krater wie k einzelne (WAVEFRONT).
- 🌋 **Gruppierung dichter Explosionen (Paper):** Passieren viele Explosionen in einem Tick, werden nahe zusammengefasst und gemeinsam berechnet.
- 🤖 **Adaptiv:** wird strenger, wenn die TPS fallen, und lockert sich bei Erholung.
- ⏱️ **Zeitbudget:** Riesige Explosionen werden auf mehrere Ticks verteilt, der Haupt-Thread hängt nicht.
- 🖥️ **Einstellungen im Spiel:** `/tntopt`-Menü auf Paper, **Mod Menu**-Bildschirm auf Fabric.
- 🎮 **Client-FPS-Hilfe (Fabric):** begrenzt Explosionspartikel und gerendertes TNT.
- 🧩 Fabric API wird **nicht benötigt**. Mod Menu ist optional.
- 🌍 **Mehrsprachig:** English, Türkçe, Deutsch, Español, Русский. Paper/Folia: Einstellung `language` (oder `auto` = Client-Sprache jedes Spielers); die Mods folgen der Minecraft-Sprache.

### 📦 Download

Auf der [Releases](../../releases)-Seite gibt es zwei getrennte Versionen:

| Edition | Datei | Ablegen in |
|---|---|---|
| **Paper** | `Kaboomless-Paper-x.y.z.jar` | Ordner `plugins/` des Servers |
| **Fabric** | `Kaboomless-Fabric-x.y.z.jar` | Ordner `mods/` (Server oder Client) |

> Experimentelle Builds (Paper/Fabric 1.21.x, Folia, NeoForge und Forge 26.1.2) können den Releases beigefügt sein; sie sind noch nicht verifiziert. Folia ist ein reduzierter Build: keine GUI, Gruppierung, Zusammenführung oder Anpassung.

### 🔧 Installation

**Paper**
1. Die Jar in `plugins/` legen und den Server starten.
2. Im Spiel `/tntopt` eingeben, das Einstellungsmenü öffnet sich.

**Fabric**
1. Fabric Loader (0.18.4+) installieren und die Jar in `mods/` legen.
2. Auf dem Client [Mod Menu](https://modrinth.com/mod/modmenu) für den Einstellungsbildschirm installieren.
3. Auf einem Dedicated Server `config/tntoptimizer.json` bearbeiten.

> Die Paper-Version ist nur für **Paper** geschrieben. Spigot/Bukkit wird nicht unterstützt.

### 🧠 Funktionsweise

| Algorithmus | Beschreibung |
|---|---|
| **AUTO** | Nutzt WAVEFRONT bei Stärke ≤ 5, RAY_CACHE bei größeren Explosionen *(Standard)* |
| **WAVEFRONT** | Energie breitet sich Block für Block aus, jeder Block wird nur einmal gelesen. Am schnellsten bei kleinen Explosionen; der Krater ähnelt Vanilla, ist aber nicht identisch |
| **RAY_CACHE** | Gleiche Strahlenlogik wie Vanilla, wiederholte Lesezugriffe entfallen. Der Krater ist **identisch mit Vanilla** |
| **VANILLA** | Ändert nichts |

In einem internen Test (flaches Gelände, Stärke 4) sanken die Weltzugriffe von etwa **10.000 auf 610**. Reale Serverwerte hängen von Hardware, Karte und TNT-Anzahl ab — wir empfehlen einen Vorher/Nachher-Vergleich mit [spark](https://spark.lucko.me/).

**Nur Paper:** Blockentfernung mit Zeitbudget auf Ticks verteilt, Drops zusammengefasst, Sounds und Partikel begrenzt, dichte Explosionen gruppiert.
**Nur Fabric:** Der Vanilla-Explosionscode läuft weiter; nur die Berechnung „welche Blöcke betroffen sind“ (und das Zusammenführen identischer TNT) wird ersetzt. Bei Fehlern fällt die Mod auf Vanilla zurück.

### ⚙️ Einstellungen

#### Paper — `/tntopt`

| Befehl | Beschreibung |
|---|---|
| `/tntopt` | Öffnet das Einstellungsmenü |
| `/tntopt reload` | Lädt `config.yml` neu |
| `/tntopt stats` | Zeigt Statistiken |
| `/tntopt debug` | Diagnose: Tick-Zeiten, Warteschlangen, TPS |
| `/tntopt preset <name>` | Wendet ein Preset an: `vanilla`, `balanced`, `performance`, `lowend` |
| `/tntopt bench [power] [runs]` (console: `bench <world> <x> <y> <z> [power] [runs]`) | Schreibgeschützter Benchmark an deiner Position: Vanilla-Stil vs. unsere Algorithmen (Zeit, Lesezugriffe, Krater) |
| `/tntopt lang <code>` | Stellt die Sprache ein (auto/en/tr/de/es/ru) |

Berechtigung: `tntoptimizer.admin` (Standard: OP)

| Einstellung | Standard | Beschreibung |
|---|---|---|
| `enabled` | `true` | Hauptschalter |
| `tnt-only` | `true` | Nur TNT und TNT-Loren |
| `engine` | `true` | Schnelle Engine. Bei „aus“ läuft Vanilla |
| `algorithm` | `AUTO` | AUTO / WAVEFRONT / RAY_CACHE / VANILLA |
| `auto-wavefront-max-power` | `5.0` | WAVEFRONT-Grenze bei AUTO |
| `blocks-per-tick` | `20000` | Pro Tick entfernte Blöcke |
| `drop-percent` | `100` | Drop-Rate (%) |
| `merge-drops` | `true` | Drops fallen als ein Stapel |
| `explosions-per-tick` | `0` | Explosionsbudget pro Tick (0 = unbegrenzt). Überschuss wird verschoben |
| `effects-per-tick` | `6` | Sounds/Partikel pro Tick |
| `adaptive` | `true` | Verschärft Gruppierung und Budgets, wenn die TPS fallen |
| `dense-grouping` | `true` | Fasst nahe Explosionen zusammen, wenn zu viele in einem Tick passieren |
| `dense-threshold` | `12` | Explosionen pro Tick, ab denen gruppiert wird |
| `group-cell` | `1.5` | Gruppierungszelle in Blöcken (größer = strenger) |
| `merge-tnt` | `true` | Führt identische TNT zu einer Entity zusammen |
| `merge-min` | `24` | Scan beginnt, wenn so viele TNT verfolgt werden |
| `tick-time-budget-ms` | `12` | Maximale Zeit des Plugins pro Tick (ms) |
| `max-velocity` | `10.0` | Maximale Geschwindigkeit, die eine Explosion einer Entity gibt (0 = aus) |
| `metrics-plugin-id` | `0` | bStats-Plugin-ID (0 = aus, es wird nichts gesendet). Nur im bStats-Build wirksam; Admins können es über plugins/bStats/config.yml abschalten |
| `language` | `auto` | `auto` (Client-Sprache jedes Spielers), `en`, `tr`, `de`, `es` oder `ru` |

#### Fabric — Mod Menu oder `config/tntoptimizer.json`

Algorithmus, Umfang (nur TNT / alle Explosionen), AUTO-Grenze, Widerstandsfaktor, adaptive Strahlen, automatische Anpassung, Zusammenführen identischer TNT, Client-Partikelgrenze und -distanz sowie TNT-Render-Grenze, -Budget und -Distanz.

### ⚠️ Bekannte Unterschiede

- **WAVEFRONT**-Krater weichen leicht von Vanilla ab und können in harten Blöcken (z. B. Stein) kleiner ausfallen. Für identische Krater `RAY_CACHE` wählen.
- **Auf Paper** sind Schaden und Rückstoß eine Annäherung an die Vanilla-Formel (keine Rüstungs-/Verzauberungseffekte). TNT-Kanonen vorher auf dem eigenen Server testen.
- **Auf Fabric** nutzt die Blockentfernung weiter den Vanilla-Code; sehr große Explosionen werden dort nicht beschleunigt.
- **Gruppierung (Paper)** berechnet dichte Explosionen zu Beginn des nächsten Ticks; unterhalb der Schwelle läuft der Vanilla-Weg unverändert.
- **Zusammenführen auf Fabric** wendet pro zusammengeführtem TNT höchstens 128 Explosionen an (und etwa 30 ms pro Tick).
- **Spielregeln (Paper):** Die Engine beachtet die Block-Drop-Regel (`doTileDrops`/`blockDrops`) und `tntExplosionDropDecay` (`respect-gamerules: true`); per Reflexion gelesen, bei abweichender API gelten Vanilla-Standardwerte.
- **Integrationen (experimentell):** Entwickler-API (`TntOptimizerApi` über `ServicesManager`), optionales Zusatz-JAR mit PlaceholderAPI-Platzhaltern (`%tntopt_scale%`, `_tps`, `_fast`, …) und WorldGuard-Flag `tnt-optimizer`; siehe `docs/API.md`.
- Andere Plugins/Mods, die den Explosionscode ändern, können Konflikte verursachen.

### ❓ FAQ

**Werden Explosionen abgebrochen?** Nein. Die Budget-Einstellung auf Paper verschiebt überschüssige Explosionen auf den nächsten Tick, statt sie zu löschen.

**Der Krater unterscheidet sich von Vanilla. Was tun?** `algorithm` auf `RAY_CACHE` setzen.

**Muss ich es auch auf dem Client installieren?** Für einen Fabric-Server nicht. Für Partikelgrenze und Einstellungsbildschirm kann es auf dem Client installiert werden.

### 🛠️ Kompilieren

Benötigt JDK 25 und Gradle.

```bash
gradle :paper:build     # paper/build/libs/
gradle :fabric:build    # fabric/build/libs/
```

```
common/   gemeinsamer schneller Explosionskern (Minecraft-unabhängig)
paper/    Paper-Plugin
fabric/   Fabric-Mod + Mod-Menu-Bildschirm
```

GitHub Actions erstellt bei jedem Push auf `main` getrennte **Paper**- und **Fabric**-Releases.

### 🐞 Probleme melden

Eröffne ein [Issue](../../issues) mit Minecraft-/Paper-/Fabric-Version, Fehlerlog und deinen Einstellungen.

### 📄 Lizenz

MIT

---

> Alle technischen Details (Architektur, vollständige Einstellungsliste, API, Kompatibilität) stehen in der englischen Doku: [docs/](docs/README.md).

<div align="center"><sub>Bumm. Ohne Lag. · [MIT](LICENSE)</sub></div>
