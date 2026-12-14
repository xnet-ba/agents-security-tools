---
name: sec-app-mapping
version: 0.1.0
description: Mapiranje web aplikacije — rute, parametri, tehnologije, ulazi. Koristi za mapiranje aplikacije, kartu parametara, fingerprinting.
author: AgentMujo (ideje: J. Haddix, tbhm — vlastita implementacija)
original_source: https://github.com/jhaddix/tbhm
license: MIT (vlastiti tekst); izvorni tbhm: licenca nepoznata
risk_level: low
category: reconnaissance
dependencies: [katana(MIT), httpx(MIT)]
last_verified: 2026-12-14
permissions: passive-only
activation_conditions: [mapiranje, karta aplikacije, rute, parametri, fingerprinting, tehnologija]
tools: Read, Grep, Glob, Bash, Write, Edit
---

# sec-app-mapping

## Obavezna kontrolna lista

1. Opseg iz S1 (`scope.txt`) vrijedi i ovdje — bez njega nema puzanja.
2. Puzanje je **plitko i sporo** (dubina ≤ 3, kašnjenje između zahtjeva).
3. Autenticirane zone mapiraš samo testnim računom iz opsega — nikad tuđim.

## Tijek rada

1. Pročitaj `references/methodology.md` (redoslijed: spider → ručno → parametri).
2. **Spider:** `katana -list scope.txt -d 3 -o crawl.txt` — prikupi rute, forme, JS krajnje točke.
3. **Ručno:** prođi kritične tijekove (prijava, kupnja, upload) i dopiši što spider ne vidi (SPA stanja, višefazne forme).
4. **Registar parametara:** svaki parametar svrstaj u HUNT-klase: SQLi, LFI/traversal, SSRF/open-redirect, OS-naredbe, IDOR, SSTI, logički/debug, XSS, XXE, upload. Klasa je **hipoteza za testiranje, ne nalaz**.
5. **Izlaz:** `map.md` — rute | parametri (klasa) | uloga | napomena.

## Primjer

```bash
katana -list scope.txt -d 3 -silent -o crawl.txt
grep -Eo '[?&][a-zA-Z_]+=' crawl.txt | sort -u > params.txt
```

## Verifikacija

- `map.md` pokriva sve rute iz `crawl.txt` + ručne tijekove; svaki parametar ima klasu; nijedna klasa nije proglašena nalazom.
