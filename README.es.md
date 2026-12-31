<div align="center">

<img src="docs/assets/banner.svg" alt="Kaboomless — Boom. Sin lag." width="100%">

<a href="../../releases"><img alt="Release" src="https://img.shields.io/github/v/release/MuratSamet02/Kaboomless?include_prereleases&label=release&color=ff6a2b"></a>
<a href="../../actions/workflows/build.yml"><img alt="Build" src="https://img.shields.io/github/actions/workflow/status/MuratSamet02/Kaboomless/build.yml?branch=main&label=build"></a>
<a href="../../actions/workflows/checks.yml"><img alt="Checks" src="https://img.shields.io/github/actions/workflow/status/MuratSamet02/Kaboomless/checks.yml?branch=main&label=checks"></a>
<img alt="Minecraft" src="https://img.shields.io/badge/Minecraft-26.1.2-62b47a">
<img alt="Java" src="https://img.shields.io/badge/Java-25-f89820">
<img alt="Platforms" src="https://img.shields.io/badge/Paper%20%C2%B7%20Fabric-ff2e7e">
<a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/license-MIT-blue"></a>
<a href="../../stargazers"><img alt="Stars" src="https://img.shields.io/github/stars/MuratSamet02/Kaboomless?style=flat&color=ffb02e"></a>

**Motor rápido de explosiones de TNT para Paper y Fabric. Mismos cráteres, ninguna explosión cancelada.**

[**⬇ Descargar**](../../releases) · [**🧪 Laboratorio de explosiones**](https://MuratSamet02.github.io/Kaboomless/) · [**📚 Documentación**](docs/README.md) · [**🐞 Informar de un error**](../../issues/new/choose) · [**💬 Debates**](../../discussions)

[English](README.md) · [Türkçe](README.tr.md) · [Deutsch](README.de.md) · **Español** · [Русский](README.ru.md)

</div>

---


**Motor de explosiones rápido para grandes explosiones de TNT — plugin de Paper y mod de Fabric**

### ✨ Características

- ⚡ **Cálculo de explosiones rápido:** sustituye el cálculo de 1352 rayos de vanilla por algoritmos que leen muchos menos bloques.
- 💣 **Ninguna explosión se cancela:** todo el TNT explota. Opcionalmente (Paper) la sobrecarga se aplaza, nunca se elimina.
- 🧱 **Fusión de TNT idéntico:** el TNT con la misma posición, velocidad y mecha se convierte en una sola entidad (resultado exacto).
- 📚 **Explosiones apiladas:** k explosiones idénticas se calculan de una vez, con el mismo cráter que k explosiones por separado (WAVEFRONT).
- 🌋 **Agrupación de explosiones densas (Paper):** cuando hay muchas explosiones en un tick, las cercanas se agrupan y se calculan juntas.
- 🤖 **Adaptativo:** se endurece cuando bajan los TPS y se relaja al recuperarse el servidor.
- ⏱️ **Presupuesto de tiempo:** las explosiones enormes se reparten en varios ticks para que el hilo principal no se bloquee.
- 🖥️ **Ajustes dentro del juego:** menú `/tntopt` en Paper, pantalla de **Mod Menu** en Fabric.
- 🎮 **Ayuda para los FPS del cliente (Fabric):** limita las partículas de explosión y el TNT renderizado.
- 🧩 **No** requiere Fabric API. Mod Menu es opcional.
- 🌍 **Multilingüe:** English, Türkçe, Deutsch, Español, Русский. Paper/Folia: ajuste `language` (o `auto` = idioma del cliente de cada jugador); los mods siguen el idioma de Minecraft.

### 📦 Descarga

En la página de [Releases](../../releases) hay dos versiones separadas:

| Edición | Archivo | Dónde instalar |
|---|---|---|
| **Paper** | `Kaboomless-Paper-x.y.z.jar` | carpeta `plugins/` del servidor |
| **Fabric** | `Kaboomless-Fabric-x.y.z.jar` | carpeta `mods/` (servidor o cliente) |

> Las compilaciones experimentales (Paper/Fabric 1.21.x, Folia, NeoForge y Forge 26.1.2) pueden adjuntarse a los releases; aún no están verificadas. Folia es una versión reducida: sin GUI, agrupación, fusión ni adaptación.

### 🔧 Instalación

**Paper**
1. Pon el jar en `plugins/` e inicia el servidor.
2. En el juego escribe `/tntopt` para abrir el menú de ajustes.

**Fabric**
1. Instala Fabric Loader (0.18.4+) y pon el jar en `mods/`.
2. En el cliente instala [Mod Menu](https://modrinth.com/mod/modmenu) para la pantalla de ajustes.
3. En un servidor dedicado edita `config/tntoptimizer.json`.

> La versión de Paper está escrita solo para **Paper**. Spigot/Bukkit no son compatibles.

### 🧠 Cómo funciona

| Algoritmo | Descripción |
|---|---|
| **AUTO** | Usa WAVEFRONT con potencia ≤ 5 y RAY_CACHE en explosiones mayores *(por defecto)* |
| **WAVEFRONT** | La energía se propaga bloque a bloque y cada bloque se lee una sola vez. Lo más rápido en explosiones pequeñas; el cráter es parecido al de vanilla, pero no idéntico |
| **RAY_CACHE** | Misma lógica de rayos que vanilla, se omiten las lecturas repetidas. El cráter es **idéntico al de vanilla** |
| **VANILLA** | No cambia nada |

En una prueba interna (terreno plano, potencia 4) las lecturas del mundo bajaron de unas **10.000 a 610**. Los resultados reales dependen del hardware, el mapa y la cantidad de TNT; recomendamos comparar antes y después con [spark](https://spark.lucko.me/).

**Solo Paper:** la eliminación de bloques tiene presupuesto de tiempo y se reparte en ticks, los drops se combinan, se limitan sonidos y partículas y se agrupan las explosiones densas.
**Solo Fabric:** el código de explosión de vanilla sigue ejecutándose; solo se reemplaza el cálculo de «qué bloques se ven afectados» (y la fusión de TNT idéntico). Si hay un error, el mod vuelve a vanilla.

### ⚙️ Ajustes

#### Paper — `/tntopt`

| Comando | Descripción |
|---|---|
| `/tntopt` | Abre el menú de ajustes |
| `/tntopt reload` | Recarga `config.yml` |
| `/tntopt stats` | Muestra estadísticas |
| `/tntopt debug` | Diagnóstico: tiempos de tick, colas, TPS |
| `/tntopt preset <name>` | Aplica un preajuste: `vanilla`, `balanced`, `performance`, `lowend` |
| `/tntopt bench [power] [runs]` (console: `bench <world> <x> <y> <z> [power] [runs]`) | Benchmark de solo lectura en tu posición: estilo vanilla frente a nuestros algoritmos (tiempo, lecturas, cráter) |
| `/tntopt lang <code>` | Establece el idioma (auto/en/tr/de/es/ru) |

Permiso: `tntoptimizer.admin` (por defecto: op)

| Ajuste | Valor por defecto | Descripción |
|---|---|---|
| `enabled` | `true` | Interruptor general |
| `tnt-only` | `true` | Solo TNT y vagonetas con TNT |
| `engine` | `true` | Motor rápido. Si está apagado, funciona vanilla |
| `algorithm` | `AUTO` | AUTO / WAVEFRONT / RAY_CACHE / VANILLA |
| `auto-wavefront-max-power` | `5.0` | Límite de WAVEFRONT en AUTO |
| `blocks-per-tick` | `20000` | Bloques eliminados por tick |
| `drop-percent` | `100` | Tasa de drops (%) |
| `merge-drops` | `true` | Los drops caen en una sola pila |
| `explosions-per-tick` | `0` | Presupuesto de explosiones por tick (0 = ilimitado). El exceso se aplaza |
| `effects-per-tick` | `6` | Sonidos/partículas por tick |
| `adaptive` | `true` | Endurece la agrupación y los presupuestos cuando bajan los TPS |
| `dense-grouping` | `true` | Agrupa explosiones cercanas si hay demasiadas en un tick |
| `dense-threshold` | `12` | Explosiones por tick a partir de las cuales se agrupa |
| `group-cell` | `1.5` | Tamaño de la celda de agrupación en bloques (mayor = más estricto) |
| `merge-tnt` | `true` | Fusiona TNT idéntico en una sola entidad |
| `merge-min` | `24` | Empieza a escanear cuando se siguen tantos TNT |
| `tick-time-budget-ms` | `12` | Tiempo máximo que el plugin puede usar por tick (ms) |
| `max-velocity` | `10.0` | Velocidad máxima que una explosión puede dar a una entidad (0 = desactivado) |
| `metrics-plugin-id` | `0` | ID del plugin en bStats (0 = desactivado, no se envía nada). Solo funciona en la compilación con bStats; los admins pueden desactivarlo en plugins/bStats/config.yml |
| `language` | `auto` | `auto` (idioma del cliente de cada jugador), `en`, `tr`, `de`, `es` o `ru` |

#### Fabric — Mod Menu o `config/tntoptimizer.json`

Algoritmo, alcance (solo TNT / todas las explosiones), límite de AUTO, factor de resistencia, rayos adaptativos, adaptación automática, fusión de TNT idéntico, límite y distancia de partículas del cliente, y límite, presupuesto y distancia de renderizado de TNT.

### ⚠️ Diferencias conocidas

- Los cráteres de **WAVEFRONT** difieren un poco de vanilla y pueden ser menores en bloques duros (p. ej. piedra). Elige `RAY_CACHE` para cráteres idénticos.
- **En Paper**, el daño y el retroceso aproximan la fórmula de vanilla (sin efectos de armadura/encantamientos). Prueba primero los cañones de TNT en tu servidor.
- **En Fabric**, la eliminación de bloques sigue usando el código de vanilla, así que las explosiones muy grandes no se aceleran ahí.
- **La agrupación (Paper)** calcula las explosiones densas al inicio del siguiente tick; por debajo del umbral el camino de vanilla se ejecuta sin cambios.
- **La fusión en Fabric** aplica como máximo 128 explosiones por TNT fusionado (y unos 30 ms por tick).
- **Reglas de juego (Paper):** el motor respeta la regla de drops de bloques (`doTileDrops`/`blockDrops`) y `tntExplosionDropDecay` (`respect-gamerules: true`); se leen por reflexión y, si la API difiere, se usan los valores vanilla.
- **Integraciones (experimental):** API para desarrolladores (`TntOptimizerApi` vía `ServicesManager`), jar adicional opcional con marcadores de PlaceholderAPI (`%tntopt_scale%`, `_tps`, `_fast`, …) y bandera de WorldGuard `tnt-optimizer`; ver `docs/API.md`.
- Otros plugins/mods que cambien el código de explosiones pueden entrar en conflicto.

### ❓ Preguntas frecuentes

**¿Se cancelan las explosiones?** No. El ajuste de presupuesto de Paper aplaza las explosiones sobrantes al siguiente tick en lugar de eliminarlas.

**El cráter es distinto al de vanilla. ¿Qué hago?** Pon `algorithm` en `RAY_CACHE`.

**¿Debo instalarlo también en el cliente?** No para un servidor Fabric. Puedes instalarlo en el cliente para el límite de partículas y la pantalla de ajustes.

### 🛠️ Compilación

Requiere JDK 25 y Gradle.

```bash
gradle :paper:build     # paper/build/libs/
gradle :fabric:build    # fabric/build/libs/
```

```
common/   núcleo rápido de explosiones compartido (independiente de Minecraft)
paper/    plugin de Paper
fabric/   mod de Fabric + pantalla de Mod Menu
```

GitHub Actions crea releases separados de **Paper** y **Fabric** en cada push a `main`.

### 🐞 Reportar problemas

Abre un [issue](../../issues) con tu versión de Minecraft/Paper/Fabric, el registro de errores y tus ajustes.

### 📄 Licencia

MIT

---

> Todos los detalles técnicos (arquitectura, lista completa de ajustes, API, compatibilidad) están en la documentación en inglés: [docs/](docs/README.md).

<div align="center"><sub>Boom. Sin lag. · [MIT](LICENSE)</sub></div>
