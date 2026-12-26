#!/usr/bin/env bash
# Testet und baut die Simulationen in diesen Ordner. Die Projekte selbst bleiben unverändert.
# Aufruf: ./aktualisieren.sh [ordner ...]   ohne Angabe: alle
set -euo pipefail

ziel=$(cd "$(dirname "$0")" && pwd)
quellen=${SIMULATIONEN:-$(dirname "$ziel")}

declare -A projekte=(
    [element-labor]=element-labor-3d
    [bienenstaat]=bienenstaat-3d
    [netzwerk-des-lebens]=netzwerk-des-lebens
    [samsara]=samsara
    [wolfsrudel]=wolfsrudel-3d
)

[ $# -gt 0 ] || set -- "${!projekte[@]}"

for ordner in "$@"; do
    if [ -z "${projekte[$ordner]:-}" ]; then
        echo "Unbekannt: $ordner. Möglich: ${!projekte[*]}" >&2
        exit 1
    fi
done

for ordner in "$@"; do
    echo "== $ordner"
    cd "$quellen/${projekte[$ordner]}"
    npm test --silent
    npm run build --silent -- --outDir "$ziel/$ordner" --emptyOutDir --logLevel warn
done
echo "Fertig. Jetzt im Browser prüfen, dann committen."
