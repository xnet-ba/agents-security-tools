---
name: sec-api-logic-testing
version: 0.1.0
description: Sigurnost API-ja (REST/GraphQL) i poslovne logike — BOLA, masovna dodjela, rate limit, zlouporaba tijekova. Koristi za API/GraphQL/BOLA/logika/cijene.
author: AgentMujo (ideje: J. Haddix, tbhm — vlastita implementacija)
original_source: https://github.com/jhaddix/tbhm
license: MIT (vlastiti tekst); izvorni tbhm: licenca nepoznata
risk_level: high
category: testing
dependencies: []
last_verified: 2026-12-14
permissions: scoped-active
activation_conditions: [API, GraphQL, BOLA, poslovna logika, rate limit, masovna dodjela, tijek]
tools: Read, Grep, Glob, Bash, Write, Edit
---

# sec-api-logic-testing

## Obavezna kontrolna lista (AKTIVAN skill — strogo)

1. Pisani opseg + testni računi (iz S3). Bez njih: STOP.
2. Poslovna logika testira se **ručno s razumijevanjem domene** — automatizacija ovdje daje najviše lažnih pozitiva.
3. Rate-limit testovi: blagi, s pauzama; nikad DoS. Financijske akcije: samo testne vrijednosti.

## Tijek rada

1. Pročitaj `references/methodology.md` (kontrolne točke API-ja i logike).
2. **Inventar:** OpenAPI/spec, verzije (`/v1` vs `/v2` — stara verzija često slabija), introspekcija GraphQL-a (samo uz opseg).
3. **Autorizacija:** svaka krajnja točka × uloga (oslanja se na S3 matricu); BOLA = objekt druge strane testnog računa.
4. **Masovna dodjela:** neočekivana polja (`role`, `isAdmin`, `price`) u tijelu zahtjeva.
5. **Brzina i logika:** granice, negativne količine, preskakanje koraka, ponovljena uporaba tokena/kupona, utrke (ograničeno, uz nadzor).
6. **Transport/CSRF:** HTTPS, HSTS, SameSite/CSRF-tokeni na promjenama stanja.
7. Pozitivno → S6.

## Verifikacija

- Pokrivene sve krajnje točke iz inventara; logički nalazi imaju opis zlouporabe tijeka korak-po-korak; bez učinka na stvarne korisnike/podatke.
