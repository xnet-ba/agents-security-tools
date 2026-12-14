#!/usr/bin/env bash
# evidence.sh — paket dokaza: koraci.md, dokaz.http, meta.txt. DRY-RUN: samo stvara kostur.
set -euo pipefail
name="${1:?uporaba: evidence.sh <naziv-nalaza>}"
d="evidence/$name"; mkdir -p "$d"
[ -e "$d/koraci.md" ] || cat > "$d/koraci.md" <<'EOF'
# Koraci reprodukcije
1. Meta:
2. Uloga/račun:
3. Ulaz:
4. Očekivano:
5. Dobiveno:
6. Dokaz (fajl):
7. Utjecaj (1 rečenica):
EOF
[ -e "$d/dokaz.http" ] || echo "# sanitizirani zahtjev/odgovor (tajne = ***MASKED***)" > "$d/dokaz.http"
echo "meta: $name | $(date -u +%FT%TZ) | opseg: scope.txt" > "$d/meta.txt"
echo "paket: $d"
