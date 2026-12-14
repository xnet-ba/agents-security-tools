# Alati — sec-validation-evidence

Bez vanjskih ovisnosti: `scripts/evidence.sh`, `grep`, `diff`, `jq`.
Provjera maskiranja prije svakog pakiranja:

```bash
grep -rEi 'session=|token:|password|api[_-]?key' evidence/ | grep -v MASKED && echo "TAJNE PRISUTNE — STOP"
```
