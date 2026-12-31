#!/usr/bin/env bash
# Her release'te en az bir .jar var mı? Yoksa derlenmiş jar'ları elle yükler; yine yoksa hata verir.
# Kullanım: tools/verify-release.sh <sürüm>      (GH_TOKEN ve GITHUB_REPOSITORY gerekir)
set -uo pipefail
V="${1:?sürüm gerekli}"
RC=0
check() {
  local tag="$1"; shift
  local n
  n=$(gh release view "$tag" -R "$GITHUB_REPOSITORY" --json assets --jq '[.assets[] | select(.name | endswith(".jar"))] | length' 2>/dev/null || echo -1)
  if [ "$n" = "-1" ]; then echo "::notice::$tag release'i yok, atlandı"; return; fi
  if [ "$n" -gt 0 ]; then echo "✅ $tag: $n jar ekli"; return; fi
  echo "::warning title=$tag jar'sız::Release oluştu ama jar eklenmemişti, elle yükleniyor"
  local files=() g f
  for g in "$@"; do for f in $g; do [ -f "$f" ] && files+=("$f"); done; done
  if [ "${#files[@]}" -eq 0 ]; then
    echo "::error title=$tag jar'sız::Yüklenecek jar bulunamadı (derleme çıktısı eksik)"; RC=1; return
  fi
  gh release upload "$tag" "${files[@]}" --clobber -R "$GITHUB_REPOSITORY" && echo "⬆️ $tag: ${#files[@]} jar yüklendi" || { echo "::error::$tag yükleme başarısız"; RC=1; }
}
check "paper-v$V"  "dist/Kaboomless-Paper-*.jar" "paper121/build/libs/Kaboomless-Paper-*.jar" "paperfolia/build/libs/Kaboomless-Folia-*.jar" "paperintegrations/build/libs/Kaboomless-Integrations-*.jar"
check "fabric-v$V" "fabric/build/libs/Kaboomless-Fabric-*.jar" "fabric121/build/libs/Kaboomless-Fabric-*.jar"
check "neoforge-v$V" "neoforge/build/libs/Kaboomless-NeoForge-*.jar"
check "forge-v$V" "forge/build/libs/Kaboomless-Forge-*.jar"
exit $RC
