---
name: sec-recon-discovery
version: 0.1.0
description: Pasivno izviđanje i popis imovine u pisanome opsegu — OSINT, poddomeni, DNS, HTTP. Koristi za recon, attack surface, popis imovine.
author: AgentMujo (ideje: J. Haddix, tbhm — vlastita implementacija, bez verbatim sadržaja)
original_source: https://github.com/jhaddix/tbhm
license: MIT (vlastiti tekst); izvorni tbhm: licenca nepoznata
risk_level: low
category: reconnaissance
dependencies: [subfinder(MIT), dnsx(MIT), httpx(MIT), katana(MIT)]
last_verified: 2026-12-14
permissions: passive-only
activation_conditions: [recon, izviđanje, poddomeni, imovina, attack surface, OSINT]
tools: Read, Grep, Glob, Bash, Write, Edit
---

# sec-recon-discovery

## Obavezna kontrolna lista (pročitati prije svake akcije)

1. Postoji li **pisani opseg** (domene/IP u dosegu)? Bez njega: samo dokumentiranje metodologije, nikakvo sondiranje.
2. Zadani način je **pasivan**: certifikati, DNS, javni indeksi. Aktivno (permutacije, fuzzing) tek uz opseg + ograničenje brzine.
3. Svaki nalaz bilježi **izvor + datum**. Bez izvora, nalaz ne postoji.

## Tijek rada

1. **Opseg:** zapiši mete u `scope.txt` (jedna stavka po liniji). Sve kasnije čita taj fajl — pročitaj `references/methodology.md` za detalje pasivnih izvora.
2. **Certifikati i OSINT:** crt.sh i javni indeksi → sirovi popis poddomena.
3. **Wildcard-provjera:** nasumični nepostojeći zapis; ako wildcard postoji, filtriraj lažne pozitive prije daljnjeg rada.
4. **DNS:** `dnsx` nad filtriranim popisom (A/AAAA/CNAME). Dvostruka rezolucija za sporne zapise.
5. **HTTP:** `httpx` (status, naslov, tehnologija, IP). Nema intruzivnih putanja — samo zaglavlje odgovora.
6. **Tehnologija:** verzija je hipoteza, ne nalaz — zabilježi, ne proglašavaj ranjivost.
7. **Izlaz:** `assets.md` — tablica: imovina | tip | izvor | datum | napomena.

## Primjer

```bash
subfinder -dL scope.txt -silent > subs.raw
dnsx -l subs.raw -a -cname -resp -o subs.resolved
httpx -l subs.resolved -title -tech-detect -ip -o http.map
./scripts/inventory.sh subs.resolved http.map  # generira assets.md kostur
```

## Verifikacija

- `assets.md` postoji; svaki red ima izvor i datum; wildcard-filtriranje dokumentirano.
- Nijedna naredba nije gađala izvan `scope.txt` (provjeri povijest komandi).
