# Primjeri — sec-injection-testing (sintetička meta)

```bash
# XSS kontekst: ?q=zxq123456789 → pogledaj izlaz: HTML, atribut ili JS?
# SQLi diferencijal: ?id=1' AND '1'='1  vs  ?id=1' AND '1'='2
# SSRF: ?url=https://<collaborator>/ping  → pogledaj DNS/HTTP pogodak
```

Nakon dokaza: STOP, parametar se više ne dira → nalaz u S6.
