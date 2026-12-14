---
name: sec-injection-testing
version: 0.1.0
description: Testiranje injekcija — XSS, SQLi, SSRF, SSTI, OS-naredbe, LFI, upload. Koristi za injekcija/XSS/SQLi/SSRF/upload kanarinac.
author: AgentMujo (ideje: J. Haddix, tbhm — vlastita implementacija)
original_source: https://github.com/jhaddix/tbhm
license: MIT (vlastiti tekst); izvorni tbhm: licenca nepoznata
risk_level: high
category: testing
dependencies: [ffuf(MIT)]
last_verified: 2026-12-14
permissions: scoped-active
activation_conditions: [XSS, SQLi, SSRF, SSTI, injekcija, upload, LFI, kanarinac]
tools: Read, Grep, Glob, Bash, Write, Edit
---

# sec-injection-testing

## Obavezna kontrolna lista (AKTIVAN skill — strogo)

1. Pisani opseg; parametri iz S2 (`map.md`) kao ulaz — bez karte, bez testiranja.
2. Dokazni protokol: **benigni kanarinac → minimalni dokaz → STOP**. Bez dumpa baza, bez pisanja u bazu, bez čitanja osjetljivih datoteka.
3. SSRF: samo collaborator DNS/HTTP pogodak; metadata-IP (169.254.169.254) samo uz izričit opseg, samo čitanje.
4. Upload: benigna datoteka + provjera izvršenja/pravila tipa; bez webshella.

## Tijek rada

1. Pročitaj `references/methodology.md` (redoslijed klasa + kanarinci).
2. **XSS:** ulaz → kontekst izlaza (HTML/atribut/JS) → benigni kanarinac → tek uz odobrenje `alert(document.domain)`; pohranjeni i DOM oblici obavezno.
3. **SQLi:** sintaksne probe → boolean/vremenske tehnike (`SLEEP` diferencijal) → minimalni dokaz → prijava.
4. **SSRF/open-redirect:** URL-parametri → collaborator → DNS/HTTP pogodak kao dokaz.
5. **SSTI/naredbe/LFI:** prepoznavanje motora po greškama → benigna evaluacija → dokaz bez eksfiltracije.
6. **Upload:** tip, veličina, izvršenje, pohrana izvan web-korijena?
7. Svaki pozitivan nalaz → S6 (validacija/dokazi). Refleksija s kodiranjem = lažni pozitiv dok se ne dokaže izvršenje.

## Verifikacija

- Svaki nalaz reproduciran; dokaz minimalan; nema tragova pisanja po meti; tajne maskirane.
