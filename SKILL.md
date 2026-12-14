---
name: xnet-agents-security
description: Ujedinjeni sigurnosni paket — 7 modularnih skillova (recon, mapping, auth/IDOR, injekcije, API/logika, validacija, izvještaji) po metodologiji TBHM. Koristi za bug bounty, sigurnosno testiranje, IDOR, XSS, SQLi, SSRF, API.
tools: Read, Grep, Glob, Bash, Write, Edit
---

# xnet-agents-security (unified index)

Jedan ulaz → 7 skillova u `skills/`. Ideje prema `jhaddix/tbhm` (licenca nepoznata —
samo parafrazirano, bez verbatim sadržaja); implementacija vlastita (MIT).
Puna istraživačka podloga: `~/security-research/jason-haddix/` (faze 1–8).

## Upravljanje (vrijedi za sve)

Zadani način: **DRY-RUN**. Aktivno testiranje (S3/S4/S5) tek uz: potvrdu mete,
potvrdu ovlaštenja, valjan opseg, ograničenje brzine, dopuštene metode, bilježenje.
Zabranjeno uvijek: neovlašteno skeniranje, destrukcija, DoS, krađa vjerodajnica,
perzistencija, treći sustavi, automatske prijave, izmjena produkcijskih podataka.

## Usmjeravanje

| Tražiš… | Otvori |
|---|---|
| recon, poddomeni, attack surface, OSINT | `skills/sec-recon-discovery/SKILL.md` |
| mapiranje aplikacije, parametri, tehnologija | `skills/sec-app-mapping/SKILL.md` |
| prijava, sesija, uloge, IDOR, eskalacija | `skills/sec-auth-session/SKILL.md` |
| XSS, SQLi, SSRF, injekcije, upload | `skills/sec-injection-testing/SKILL.md` |
| API, GraphQL, BOLA, poslovna logika | `skills/sec-api-logic-testing/SKILL.md` |
| validacija, lažni pozitiv, dokazi | `skills/sec-validation-evidence/SKILL.md` |
| izvještaj, CVSS, nalaz | `skills/sec-report-writing/SKILL.md` |

## Redoslijed izvedbe

S1 → S2 → (S3, S4, S5 paralelno po opsegu) → S6 (svaki nalaz) → S7 (izvještaj).
`registry.json` nosi metapodatke za Skills Hub (Faza 8: uvoz bez izmjena Huba,
obavezna polja `original_source` + `license`, tromjesečna obnova `last_verified`).
