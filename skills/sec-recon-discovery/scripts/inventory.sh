#!/usr/bin/env bash
# inventory.sh — kostur assets.md iz popisa riješenih hostova i http mape. DRY-RUN: samo čita fajlove.
set -euo pipefail
subs="${1:?uporaba: inventory.sh subs.resolved http.map}"
httpmap="${2:?uporaba: inventory.sh subs.resolved http.map}"
today=$(date +%F)
{ echo "| Imovina | Tip | Izvor | Datum |"; echo "|---|---|---|---|";
  while read -r h; do [ -n "$h" ] && echo "| $h | host | dnsx | $today |"; done < "$subs";
} > assets.md
echo "assets.md generiran ($(wc -l < assets.md) linija). Dopuni iz http mape: $httpmap"
