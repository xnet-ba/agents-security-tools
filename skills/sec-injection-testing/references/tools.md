# Alati — sec-injection-testing

| Alat | Licenca | Uloga i ograničenje |
|------|---------|---------------------|
| ffuf | MIT | fuzzing parametara; `-rate 50`, `-t 10`; samo uz opseg |
| nuclei (odabrani predlošci) | MIT | provjera poznatih obrazaca; `-severity low,medium` prvo; bez `-e intrusive` bez odobrenja |
| collaborator (Burp Pro / interactsh) | vlasničko / OSS | SSRF-dokaz; vlastita instanca ako je moguće |

