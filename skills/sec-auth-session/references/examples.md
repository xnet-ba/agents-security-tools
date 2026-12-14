# Primjeri — sec-auth-session (sintetička meta, testni računi A i B)

```bash
# 1. A čita vlastiti objekt 1001 (očekivano 200)
# 2. A čita objekt 1002 korisnika B → 200 s tuđim sadržajem = IDOR (uz opseg)
# 3. ista matrica za admin-putanje s računom A (očekivano 403)
```

Svaki korak: vrijeme, račun, zahtjev, status, hash tijela → u S6 paket.
