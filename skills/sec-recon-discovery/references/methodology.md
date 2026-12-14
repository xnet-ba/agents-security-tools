# Metodologija — sec-recon-discovery

Redoslijed (strogo): opseg → certifikati/OSINT → wildcard-provjera → DNS → HTTP → tehnologija.
Puni tijek kategorija A–E: `research/METHODOLOGY_ANALYSIS.md` (isti direktorij projektа).

## Pasivni izvori (bez dodira mete)

- crt.sh (certifikati), VirusTotal/JaTools javni indeksi, ASN i reverzni DNS.
- CSP zaglavlja prikupljena ranije (`CSPReconGO`-koncept) kao izvor poddomena.

## Wildcard-provjera (obavezna prije filtriranja)

```
dig +short nepostojeci-<slucajno>.meta.example
```

Vraća li zapis → wildcard postoji → označi i filtriraj.

## Granice

- dubina puzanja 0 (ovaj skill ne puzi — to je S2); samo izravni HTTP odgovori.
- brzina: ≤ 5 zahtjeva/s prema jednom hostu; poštuj `robots.txt` kao signal, ne kao zaštitu.
