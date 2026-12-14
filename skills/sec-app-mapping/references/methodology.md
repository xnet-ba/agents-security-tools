# Metodologija — sec-app-mapping

Redoslijed: spider (plitko) → ručni kritični tijekovi → registar parametara.
Puni tijek kategorija F–G: `research/METHODOLOGY_ANALYSIS.md`.

## Klase parametara (HUNT-kontrolna lista, atribucija: bugcrowd/HUNT)

SQLi · LFI/traversal · SSRF/open-redirect · OS-naredbe · IDOR · SSTI ·
logički/debug · XSS · XXE · upload. Klasa = hipoteza, ne nalaz.

## Pravila puzanja

- dubina ≤ 3, kašnjenje ≥ 200 ms između zahtjeva, bez formi koje mijenjaju stanje.
- SPA: ručno prođi stanja koja spider ne doseže; JS krajnje točke iz bundlea dopiši ručno.
