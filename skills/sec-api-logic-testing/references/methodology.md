# Metodologija — sec-api-logic-testing

Redoslijed: inventar → autorizacija → masovna dodjela → brzina/logika → transport.
Puni tijek kategorija N–O: `research/METHODOLOGY_ANALYSIS.md`.

## Kontrolne točke API-ja

Verzije (stara slabija) · introspekcija (uz opseg) · BOLA po objektu i funkciji ·
neočekivana polja · pagine/filteri kao IDOR-vektor · greške koje otkrivaju shemu.

## Kontrolne točke logike

Cijene/količine (negativne, nula) · preskakanje koraka · ponovna uporaba
tokena/kupona · utrke (ograničeno, nadzirano) · CSRF na promjenama stanja.

## Načelo

Svaka logička zlouporaba opisuje se kao priča tijeka (korak 1→2→3), ne kao payload.
