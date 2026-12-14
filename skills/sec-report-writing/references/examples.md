# Primjer nalaza — sec-report-writing

## IDOR na /obj/{id} — visoka

**Zašto visoka:** čitanje tuđih zapisa bez prepreka, testni računi A/B.
**Reprodukcija:** 1. prijava kao A … 2. GET /obj/1002 … 3. 200 s tuđim sadržajem.
**Dokaz:** `evidence/idor-obj-1002/` (reproducirano 2×).
**Preporuka:** provjera vlasništva na serveru za svaki pristup objektu; testirati matricom S3.
