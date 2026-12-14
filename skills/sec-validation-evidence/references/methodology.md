# Metodologija — sec-validation-evidence

Kriterij prihvaćanja po klasi (sve mora biti ispunjeno):

- **IDOR/autorizacija:** tuđi objekt testnog računa pročitan/pisan dvaput.
- **XSS:** izvršenje u kontekstu (ne sama refleksija).
- **SQLi:** diferencijal sadržaja ili vremena, ponovljiv.
- **SSRF:** collaborator pogodak povezan s tvojim zahtjevom (token u putanji).
- **Logika:** cijeli tijek ponovljiv s testnim vrijednostima.
- **Odbijanje:** svako neispunjenje → `rejected.md` s razlogom.

Maskiranje: `session|token|secret|password|api[_-]?key` → `***MASKED***`.
