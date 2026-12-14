---
name: sec-report-writing
version: 0.1.0
description: Pisanje sigurnosnih izvještaja — sažetak, ozbiljnost, reprodukcija, preporuke. Koristi za izvještaj/report/nalaz/CVSS.
author: AgentMujo (vlastita implementacija)
original_source: https://github.com/jhaddix/tbhm
license: MIT
risk_level: none
category: reporting
dependencies: []
last_verified: 2026-12-14
permissions: passive-only
activation_conditions: [izvještaj, report, nalaz, CVSS, preporuka, sažetak]
tools: Read, Grep, Glob, Bash, Write, Edit
---

# sec-report-writing

## Obavezna kontrolna lista

1. Činjenice, ne pridjevi — bez senzacionalizma ("kritično" samo uz dokazani utjecaj).
2. Svaki nalaz ima: ozbiljnost s obrazloženjem, reprodukciju, dokaz, preporuku.
3. Izvještaj ne sadrži nemaskirane tajne (provjeri prije slanja).

## Tijek rada

1. Pročitaj `references/methodology.md` (struktura + ljestvica ozbiljnosti).
2. **Struktura:** sažetak (3–5 rečenica) → opseg i metoda → nalazi (po ozbiljnosti) → zaključak → prilozi.
3. **Nalaz:** naslov → ozbiljnost (visoka/srednja/niska/informativna + zašto) → koraci reprodukcije → dokaz (iz S6) → preporuka za sanaciju.
4. **Jezik:** bosanska ijekavica za tekst; engleski za tehničke identifikatore i kod.
5. **Izlaz:** `report.md` (+ `report.html` ako se traži formatirani ispis).

## Verifikacija

- Svi nalazi iz `evidence/` preneseni ili eksplicitno odbijeni s razlogom; nema tajni; ton stručan i miran.
