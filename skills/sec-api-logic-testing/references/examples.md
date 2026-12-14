# Primjeri — sec-api-logic-testing (sintetički)

```http
PATCH /api/v1/users/me
{"name":"Test","role":"admin"}     # masovna dodjela? očekivano: polje ignorirano
```

```http
POST /api/v1/coupon/apply
{"code":"DOBRODOSLI10"}             # ponovi 2× → dvostruki popust? (testne vrijednosti)
```

Svaki pozitivan ishod: opis tijeka + dokaz → S6.
