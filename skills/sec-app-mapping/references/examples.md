# Primjeri — sec-app-mapping (sintetička meta)

```bash
katana -u https://app.meta.example -d 3 -silent -o crawl.txt
grep -Eo '[?&][a-zA-Z_]+=' crawl.txt | sort -u   # ?id= → IDOR-klasa, ?url= → SSRF-klasa…
```

Upis u `map.md`: ruta `/obj?id=` → klasa IDOR (hipoteza) → testira S3.
