---
name: sec-validation-evidence
version: 0.1.0
description: Validacija nalaza i prikupljanje dokaza — reprodukcija, lažni pozitivi, sanitizirani paketi. Koristi za validacija/dokaz/reprodukcija/lažni pozitiv.
author: AgentMujo (vlastita implementacija)
original_source: https://github.com/jhaddix/tbhm
license: MIT
risk_level: low
category: validation
dependencies: []
last_verified: 2026-12-14
permissions: passive-only
activation_conditions: [validacija, dokaz, reprodukcija, lažni pozitiv, evidencija, trijaža]
tools: Read, Grep, Glob, Bash, Write, Edit
---

# sec-validation-evidence

## Obavezna kontrolna lista

1. **Bez validacije nema nalaza.** Svaki kandidat prolazi: reprodukcija → minimalni dokaz → utjecaj → isključenje lažnog pozitiva.
2. Tajne (tokeni, kolačići, ključevi) **maskiraju se prije spremanja** — sirovi secrets nikad u fajl.
3. Ne diraš metu izvan onoga što je već odobreno u S3/S4/S5.

## Tijek rada

1. Pročitaj `references/methodology.md` (kriteriji prihvaćanja po klasi).
2. **Reprodukcija:** ponovi točno iste korake dvaput; zabilježi vrijeme, ulogu, ulaz.
3. **Lažni pozitivi:** refleksija≠izvršenje; verzija≠ranjivost; greška≠curenje; predvidljiv ID≠IDOR. Svaku jednakost dokazati, ne pretpostaviti.
4. **Dokaz:** sanitizirani zahtjev/odgovor, koraci, utjecaj jednom rečenicom.
5. **Paket:** `./scripts/evidence.sh <naziv-nalaza>` generira `evidence/<naziv>/` (koraci.md, dokaz.http, meta.txt).
6. Odbijeno ide u `rejected.md` s razlogom — trijaža je također rezultat.

## Verifikacija

- `evidence/` sadrži samo maskirane podatke (grep na `token|secret|password|session` mora biti prazan ili maskiran); svaki paket ima reprodukciju.
