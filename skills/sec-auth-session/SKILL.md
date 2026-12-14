---
name: sec-auth-session
version: 0.1.0
description: Testiranje autentikacije, sesija, autorizacije i IDOR-a dvama testnim računima. Koristi za prijava/sesija/uloge/IDOR/eskalacija.
author: AgentMujo (ideje: J. Haddix, tbhm — vlastita implementacija)
original_source: https://github.com/jhaddix/tbhm
license: MIT (vlastiti tekst); izvorni tbhm: licenca nepoznata
risk_level: high
category: testing
dependencies: []
last_verified: 2026-12-14
permissions: scoped-active
activation_conditions: [autentikacija, autorizacija, IDOR, eskalacija, sesija, uloge, prijava]
tools: Read, Grep, Glob, Bash, Write, Edit
---

# sec-auth-session

## Obavezna kontrolna lista (AKTIVAN skill — strogo)

1. Pisani opseg + **dva vlastita testna računa** (npr. user + admin). Bez njih: STOP, samo dokumentacija.
2. Zabranjeno: tuđi računi, krađa vjerodajnica, zaključavanje tuđih računa, DoS prijavom, izmjena produkcijskih podataka.
3. Ograničenje brzine na sve ponovljene zahtjeve; svaki test bilježi vrijeme i račun.

## Tijek rada

1. Pročitaj `references/methodology.md` (matrica uloga × resursa).
2. **Autentikacija:** registracija, prijava, oporavak lozinke, MFA, zaključavanje, istek sesije — očekivano ponašanje prvo, anomalije drugo.
3. **Sesija:** kolačići/tokeni (HttpOnly/Secure/SameSite), fiksacija, istovremene sesije, odjava (server-side poništenje?).
4. **Autorizacija:** matricu popuni zamjenom identiteta: resurs × (bez prijave | user A | user B | admin). Uspoređuj **status + sadržaj + duljinu** odgovora, ne samo status.
5. **IDOR:** predvidljivi ID → tuđi objekt testnog računa B. Dokaz = čitanje/pisanje **testnog** objekta; predvidljiv ID sam nije nalaz.
6. **Izlaz:** `auth-matrix.md` + svaki pozitivan nalaz u S6 (validacija/dokazi).

## Primjer (koncept, curl uz opseg)

```bash
# user A traži vlastiti objekt, zatim objekt korisnika B — usporedi odgovore
curl -s -H "Cookie: session=$SESS_A" https://meta.example/obj/1001 | tee a.json
curl -s -H "Cookie: session=$SESS_A" https://meta.example/obj/1002 | tee b.json
diff <(jq -S . a.json) <(jq -S . b.json)
```

## Verifikacija

- Matrica potpuna (sve ćelije popunjene); svaki IDOR reproduciran dvaput; tajne maskirane prije spremanja.
