#!/bin/bash
# Uso: bash empaquetar.sh v0.1.1  -> dist/frontierscum-es.zip (solo lo que necesita Foundry)
set -euo pipefail
v="${1#v}"
[ "$(jq -r .version system.json)" = "$v" ] || { echo "system.json no es la versión $v"; exit 1; }
jq -r .download system.json | grep -q "/v$v/" || { echo "download no apunta a v$v"; exit 1; }
grep -qx "## $v" CHANGELOG.md || { echo "Falta $v en CHANGELOG.md"; exit 1; }
for f in $(find module -name '*.js'); do node --input-type=module --check < "$f"; done
for f in $(find . -name '*.json' -not -path './dist/*'); do jq empty "$f"; done
rm -f dist/frontierscum-es.zip; mkdir -p dist
zip -qr dist/frontierscum-es.zip system.json template.json module css lang assets templates README.md CHANGELOG.md LICENSE.mit LICENSE.fs3p -x '*.DS_Store'
unzip -l dist/frontierscum-es.zip | tail -1
