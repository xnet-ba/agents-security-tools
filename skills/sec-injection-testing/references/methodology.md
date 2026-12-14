# Metodologija — sec-injection-testing

Protokol: benigni kanarinac → minimalni dokaz → STOP → S6.
Puni tijek kategorija K–M: `research/METHODOLOGY_ANALYSIS.md`.

## Kanarinci po klasi

- XSS: jedinstveni string `zxq<9digits>`; tek po potvrdi refleksije bez kodiranja razmatraj izvršenje (uz odobrenje).
- SQLi: `'` → greška? `' AND '1'='1` vs `' AND '1'='2` → diferencijal; vrijeme: `SLEEP(5)` jednom.
- SSRF: collaborator URL; pogodak = dokaz. Bez internog čitanja izvan opsega.
- SSTI: `{{7*7}}`/`#{7*7}` prema motoru; benigna evaluacija, bez RCE lanaca.
- LFI: `/etc/hostname`-ekvivalent samo čitanje uz opseg; traversal bez null-byte trikova izvan plana.
- Upload: benigni `.txt` + preimenovana ekstenzija; bez webshella.

## Lažni pozitivi

Refleksija s kodiranjem · WAF-blok kao "dokaz" · greška bez kontrole toka.
