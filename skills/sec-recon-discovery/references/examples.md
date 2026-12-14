# Primjeri — sec-recon-discovery (sintetička meta `meta.example`)

```bash
echo "meta.example" > scope.txt
subfinder -dL scope.txt -silent > subs.raw          # pasivno
dnsx -l subs.raw -a -resp -o subs.resolved          # dvostruka rezolucija spornih
httpx -l subs.resolved -title -tech-detect -o http.map
```

Očekivani `assets.md`:

| Imovina | Tip | Izvor | Datum |
|---------|-----|-------|-------|
| app.meta.example | poddomena | crt.sh | 2026-12-14 |
