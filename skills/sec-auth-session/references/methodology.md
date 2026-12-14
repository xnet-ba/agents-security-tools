# Metodologija — sec-auth-session

Matrica: resurs × (anoniman | user A | user B | admin). Usporedba: status + sadržaj + duljina.
Puni tijek kategorija H–J: `research/METHODOLOGY_ANALYSIS.md`.

## Redoslijed

1. Autentikacija (registracija/prijava/oporavak/MFA/zaključavanje/istek).
2. Sesija (atributi kolačića, fiksacija, odjava — server-side?).
3. Autorizacija (prisilno pregledavanje, zamjena ID-eva/uloga).
4. IDOR (tuđi objekt **testnog** računa B kao dokaz).

## Tvrde zabrane

Tuđi računi · krađa vjerodajnica · zaključavanje tuđih računa · DoS ·
izmjena produkcijskih podataka.
