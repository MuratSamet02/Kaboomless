<div align="center">

<img src="docs/assets/banner.svg" alt="Kaboomless — Patlasın. Lag olmadan." width="100%">

<a href="../../releases"><img alt="Release" src="https://img.shields.io/github/v/release/MuratSamet02/Kaboomless?include_prereleases&label=release&color=ff6a2b"></a>
<a href="../../actions/workflows/build.yml"><img alt="Build" src="https://img.shields.io/github/actions/workflow/status/MuratSamet02/Kaboomless/build.yml?branch=main&label=build"></a>
<a href="../../actions/workflows/checks.yml"><img alt="Checks" src="https://img.shields.io/github/actions/workflow/status/MuratSamet02/Kaboomless/checks.yml?branch=main&label=checks"></a>
<img alt="Minecraft" src="https://img.shields.io/badge/Minecraft-26.1.2-62b47a">
<img alt="Java" src="https://img.shields.io/badge/Java-25-f89820">
<img alt="Platforms" src="https://img.shields.io/badge/Paper%20%C2%B7%20Fabric-ff2e7e">
<a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/license-MIT-blue"></a>
<a href="../../stargazers"><img alt="Stars" src="https://img.shields.io/github/stars/MuratSamet02/Kaboomless?style=flat&color=ffb02e"></a>

**Paper ve Fabric için hızlı TNT patlama motoru. Aynı kraterler, iptal edilen patlama yok.**

[**⬇ İndir**](../../releases) · [**🧪 Patlama Laboratuvarı**](https://MuratSamet02.github.io/Kaboomless/) · [**📚 Dokümanlar**](docs/README.md) · [**🐞 Hata bildir**](../../issues/new/choose) · [**💬 Tartışmalar**](../../discussions)

[English](README.md) · **Türkçe** · [Deutsch](README.de.md) · [Español](README.es.md) · [Русский](README.ru.md)

</div>

---


**Dev TNT patlamaları için hızlı patlama motoru — Paper eklentisi ve Fabric modu**

### ✨ Özellikler

- ⚡ **Hızlı patlama hesabı:** Vanilla'nın 1352 ışınlı hesabı yerine çok daha az blok okuyan algoritmalar kullanır.
- 💣 **Hiçbir patlama iptal edilmez:** Tüm TNT'ler patlar. İstersen (Paper) aşırı yük ertelenir, silinmez.
- 🧱 **Özdeş TNT birleştirme:** Konumu, hızı ve fitili aynı olan TNT'ler tek entity olur (birebir sonuç).
- 📚 **Yığın patlama:** k özdeş patlama tek seferde hesaplanır; k ayrı patlamayla aynı krateri verir (WAVEFRONT).
- 🌋 **Yoğun patlama gruplama (Paper):** Aynı tick'te çok patlama olunca yakın olanlar gruplanıp birlikte hesaplanır.
- 🤖 **Otomatik uyum:** TPS düşünce sertleşir, sunucu toparlanınca gevşer.
- ⏱️ **Zaman bütçesi:** Dev patlamalar birkaç tick'e yayılır, ana thread takılmaz.
- 🖥️ **Oyun içi ayarlar:** Paper'da `/tntopt` menüsü, Fabric'te **Mod Menu** ekranı.
- 🎮 **İstemci FPS desteği (Fabric):** Patlama partiküllerini ve çizilen TNT'yi sınırlar.
- 🧩 Fabric API **gerekmez**. Mod Menu isteğe bağlıdır.
- 🌍 **Çok dilli:** English, Türkçe, Deutsch, Español, Русский. Paper/Folia: `language` ayarı (veya `auto` = her oyuncunun istemci dili); modlar Minecraft dilini izler.

### 📦 İndirme

[Sürümler](../../releases) sayfasında iki ayrı sürüm bulunur:

| Sürüm | Dosya | Nereye |
|---|---|---|
| **Paper** | `Kaboomless-Paper-x.y.z.jar` | sunucunun `plugins/` klasörü |
| **Fabric** | `Kaboomless-Fabric-x.y.z.jar` | `mods/` klasörü (sunucu veya istemci) |

> Deneysel derlemeler (Paper/Fabric 1.21.x, Folia, NeoForge ve Forge 26.1.2) release'lere eklenebilir; henüz doğrulanmadı. Folia sürümü sadedir: GUI, gruplama, birleştirme ve uyum yok.

### 🔧 Kurulum

**Paper**
1. Jar'ı `plugins/` klasörüne at, sunucuyu başlat.
2. Oyunda `/tntopt` yaz, ayar menüsü açılır.

**Fabric**
1. Fabric Loader (0.18.4+) kur, jar'ı `mods/` klasörüne at.
2. İstemcide ayar ekranı için [Mod Menu](https://modrinth.com/mod/modmenu) kur.
3. Dedicated sunucuda `config/tntoptimizer.json` dosyasını düzenle.

> Paper sürümü yalnızca **Paper** için yazılmıştır. Spigot/Bukkit desteklenmez.

### 🧠 Nasıl çalışır?

| Algoritma | Açıklama |
|---|---|
| **AUTO** | Güç ≤ 5 ise WAVEFRONT, daha büyükse RAY_CACHE kullanır *(varsayılan)* |
| **WAVEFRONT** | Enerji bloktan bloğa yayılır, her blok bir kez okunur. Küçük patlamada en hızlısı; krater vanilla'ya benzer ama birebir aynı değildir |
| **RAY_CACHE** | Vanilla ile aynı ışın mantığı, tekrar eden okumalar atlanır. Krater **birebir vanilla** |
| **VANILLA** | Hiçbir şeye dokunmaz |

İç testte (düz arazi, güç 4) dünya okuması yaklaşık **10.000'den 610'a** düşmüştür. Gerçek sunucu sonuçları donanıma, haritaya ve TNT sayısına göre değişir; [spark](https://spark.lucko.me/) ile önce/sonra karşılaştırmanı öneririz.

**Sadece Paper:** blok kaldırma zaman bütçeli olup tick'lere yayılır, droplar birleştirilir, ses ve partikül sınırlanır, yoğun patlamalar gruplanır.
**Sadece Fabric:** vanilla patlama kodu çalışır, yalnızca "hangi bloklar etkilenecek" hesabı (ve özdeş TNT birleştirme) değişir. Hata olursa mod vanilla'ya döner.

### ⚙️ Ayarlar

#### Paper — `/tntopt`

| Komut | Açıklama |
|---|---|
| `/tntopt` | Ayar menüsünü açar |
| `/tntopt reload` | `config.yml` dosyasını yeniden yükler |
| `/tntopt stats` | İstatistikleri gösterir |
| `/tntopt debug` | Teşhis: tick süreleri, kuyruklar, TPS |
| `/tntopt preset <name>` | Ön ayar uygular: `vanilla`, `balanced`, `performance`, `lowend` |
| `/tntopt bench [power] [runs]` (console: `bench <world> <x> <y> <z> [power] [runs]`) | Bulunduğun yerde (dünyayı değiştirmeden) kıyaslama: vanilla tarzı ve bizim algoritmalar (süre, okuma, krater) |
| `/tntopt lang <code>` | Dili ayarlar (auto/en/tr/de/es/ru) |

Yetki: `tntoptimizer.admin` (varsayılan: op)

| Ayar | Varsayılan | Açıklama |
|---|---|---|
| `enabled` | `true` | Genel açma/kapama |
| `tnt-only` | `true` | Sadece TNT ve TNT'li vagon |
| `engine` | `true` | Hızlı motor. Kapalıysa vanilla çalışır |
| `algorithm` | `AUTO` | AUTO / WAVEFRONT / RAY_CACHE / VANILLA |
| `auto-wavefront-max-power` | `5.0` | AUTO'da WAVEFRONT sınırı |
| `blocks-per-tick` | `20000` | Tick başına kaldırılan blok sayısı |
| `drop-percent` | `100` | Drop oranı (%) |
| `merge-drops` | `true` | Droplar tek yığında düşer |
| `explosions-per-tick` | `0` | Tick başına patlama bütçesi (0 = sınırsız). Fazlası ertelenir |
| `effects-per-tick` | `6` | Tick başına ses/partikül sayısı |
| `adaptive` | `true` | TPS düşünce gruplamayı ve bütçeleri sertleştirir |
| `dense-grouping` | `true` | Bir tick'te çok patlama olunca yakın olanları gruplar |
| `dense-threshold` | `12` | Gruplamanın başladığı patlama sayısı (tick başına) |
| `group-cell` | `1.5` | Gruplama hücresi (blok). Büyük = daha sert |
| `merge-tnt` | `true` | Özdeş TNT'leri tek entity'de birleştirir |
| `merge-min` | `24` | Bu kadar TNT takip edilince taramaya başlar |
| `tick-time-budget-ms` | `12` | Eklentinin tick başına en fazla harcayacağı süre (ms) |
| `max-velocity` | `10.0` | Patlamanın bir entity'ye verebileceği en yüksek hız (0 = kapalı) |
| `metrics-plugin-id` | `0` | bStats eklenti kimliği (0 = kapalı, hiçbir şey gönderilmez). Yalnızca bStats'lı derlemede etkindir; sunucu sahibi plugins/bStats/config.yml ile kapatabilir |
| `language` | `auto` | `auto` (her oyuncunun istemci dili), `en`, `tr`, `de`, `es` veya `ru` |

#### Fabric — Mod Menu veya `config/tntoptimizer.json`

Algoritma, kapsam (sadece TNT / tüm patlamalar), AUTO sınırı, direnç çarpanı, adaptif ışın, otomatik uyum, özdeş TNT birleştirme, istemci partikül sınırı ve mesafesi, TNT çizim sınırı, bütçesi ve mesafesi.

### ⚠️ Bilinen farklar

- **WAVEFRONT** krateri vanilla'dan biraz farklıdır; sert bloklarda (taş gibi) daha küçük çıkabilir. Birebir vanilla için `RAY_CACHE` seç.
- **Paper'da** hasar ve itme vanilla formülünün yaklaşığıdır (zırh/büyü etkisi yok). TNT topu yapılarını önce kendi sunucunda dene.
- **Fabric'te** blok kaldırma vanilla koduyla yapılır; çok büyük patlamalarda bu kısım hızlandırılmamıştır.
- **Gruplama (Paper)** yoğun patlamaları sonraki tick'in başında hesaplar; eşiğin altında vanilla yolu aynen çalışır.
- **Fabric'te birleştirme**, birleşen TNT başına en fazla 128 patlama uygular (ve tick başına yaklaşık 30 ms).
- **Oyun kuralları (Paper):** motor blok düşürme kuralını (`doTileDrops`/`blockDrops`) ve `tntExplosionDropDecay`'i dikkate alır (`respect-gamerules: true`); yansımayla okunur, API farklıysa vanilla varsayılanına döner.
- **Entegrasyonlar (deneysel):** geliştirici API'si (`ServicesManager` ile `TntOptimizerApi`), PlaceholderAPI yer tutucuları (`%tntopt_scale%`, `_tps`, `_fast`, …) ve WorldGuard bayrağı `tnt-optimizer` içeren isteğe bağlı ek eklenti jar'ı; bkz. `docs/API.md`.
- Patlama kodunu değiştiren diğer eklenti/modlarla uyumsuzluk olabilir.

### ❓ Sık sorulanlar

**Patlamalar iptal ediliyor mu?** Hayır. Paper'daki bütçe ayarı fazla patlamayı silmez, sonraki tick'e erteler.

**Krater vanilla'dan farklı, ne yapmalıyım?** `algorithm` değerini `RAY_CACHE` yap.

**İstemciye de kurmam gerekir mi?** Fabric sunucu için hayır. Partikül sınırı ve ayar ekranı için istemciye kurabilirsin.

### 🛠️ Derleme

JDK 25 ve Gradle gerekir.

```bash
gradle :paper:build     # paper/build/libs/
gradle :fabric:build    # fabric/build/libs/
```

```
common/   ortak hızlı patlama çekirdeği (Minecraft'tan bağımsız)
paper/    Paper eklentisi
fabric/   Fabric modu + Mod Menu ekranı
```

GitHub Actions, `main` dalına her yüklemede **Paper** ve **Fabric** için ayrı release oluşturur.

### 🐞 Sorun bildirme

[Issues](../../issues) sayfasında Minecraft/Paper/Fabric sürümünü, hata logunu ve ayarlarını paylaş.

### 📄 Lisans

MIT

---

> Tüm teknik ayrıntılar (mimari, tam ayar listesi, API, uyumluluk) İngilizce dokümanlarda: [docs/](docs/README.md).

<div align="center"><sub>Patlasın. Lag olmadan. · [MIT](LICENSE)</sub></div>
