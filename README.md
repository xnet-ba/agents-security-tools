<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:00FF41,100:003300&height=200&section=header&text=agents-security-tools&fontSize=65&fontColor=ffffff" alt="agents-security-tools" width="100%"/>

<img src="assets/header.svg" alt="security pipeline terminal" width="85%"/>

[![skill](https://img.shields.io/badge/skill-7_modula-00FF41?style=for-the-badge&logo=opencode&logoColor=white)](./SKILL.md)
[![methodology](https://img.shields.io/badge/metodologija-TBHM-blue?style=for-the-badge)](https://github.com/jhaddix/tbhm)
[![governance](https://img.shields.io/badge/DRY--RUN-default-red?style=for-the-badge)](./SKILL.md)
[![license](https://img.shields.io/badge/license-MIT-green?style=for-the-badge)](./LICENSE)
![views](https://komarev.com/ghpvc/?username=xnet-ba&label=views&color=00FF41&style=for-the-badge)

**7 modularnih skillova za sigurnosno testiranje.** 🛡️ Recon → mapping → auth/IDOR → injekcije → API/logika → dokazi → izvještaj. DRY-RUN po zadanom, opseg obavezan.

[🗺️ Tijek](#️-tijek-rada) •
[📦 Skillovi](#-7-skillova) •
[🧰 Alati](#-alati-samo-verificirani) •
[📦 Instalacija](#-instalacija)

</div>

---

## 💡 Prijedlozi — od istraživanja do paketa

| # | Prijedlog | Status |
|---|-----------|--------|
| 1 | 🔍 sec-recon-discovery (recon+imovina+poddomeni+DNS+HTTP) | ✅ u paketu |
| 2 | 🗺️ sec-app-mapping (rute+parametri+HUNT-klase) | ✅ u paketu |
| 3 | 🔐 sec-auth-session (prijava+sesija+uloge+IDOR) | ✅ u paketu |
| 4 | 💉 sec-injection-testing (XSS+SQLi+SSRF+SSTI+upload) | ✅ u paketu |
| 5 | 🔌 sec-api-logic-testing (API+GraphQL+BOLA+logika) | ✅ u paketu |
| 6 | 🧪 sec-validation-evidence (validacija+dokazi) | ✅ u paketu |
| 7 | 📝 sec-report-writing (izvještaji+CVSS) | ✅ u paketu |
| — | meta-skill `security-testing-methodology` | ❌ odbačen — duplicirao bi sadržaj |
| — | 18 mikro-skillova | ❌ spojeno u 7 — manje duplikata |

> Istraživačka podloga (faze 1–5): verificirano **8 originalnih** resursa J. Haddixa — okosnica `tbhm` (4.4k⭐). `HUNT` i `SecLists` kod jhaddix su **forkovi** (bugcrowd, danielmiessler), ne originali. `tbhm` nema LICENSE → metodologija je **parafrazirana**, ništa verbatim.

---

## 🗺️ Tijek rada

<div align="center">
<img src="https://img.shields.io/badge/S1-recon-blue?style=for-the-badge" alt="S1"/>
<img src="https://img.shields.io/badge/S2-mapping-cyan?style=for-the-badge" alt="S2"/>
<img src="https://img.shields.io/badge/S3-auth-orange?style=for-the-badge" alt="S3"/>
<img src="https://img.shields.io/badge/S4-injection-red?style=for-the-badge" alt="S4"/>
<img src="https://img.shields.io/badge/S5-api-purple?style=for-the-badge" alt="S5"/>
<img src="https://img.shields.io/badge/S6-dokazi-yellow?style=for-the-badge" alt="S6"/>
<img src="https://img.shields.io/badge/S7-izvještaj-green?style=for-the-badge" alt="S7"/>
</div>

```text
S1 recon ──→ S2 mapping ──→ ┌─→ S3 auth/IDOR ──┐
(opseg!)      (karte)        ├─→ S4 injekcije ─┼──→ S6 dokazi ──→ S7 izvještaj
                             └─→ S5 API/logika ┘      (svaki nalaz)
```

## 📦 7 skillova

| Skill | Rizik | Dopuštenje | Okidači |
|-------|-------|------------|---------|
| [sec-recon-discovery](./skills/sec-recon-discovery/SKILL.md) 🔍 | nizak | pasivno | recon, poddomeni, attack surface |
| [sec-app-mapping](./skills/sec-app-mapping/SKILL.md) 🗺️ | nizak | pasivno | mapiranje, parametri, tehnologija |
| [sec-auth-session](./skills/sec-auth-session/SKILL.md) 🔐 | **visok** | uz opseg | prijava, sesija, uloge, IDOR |
| [sec-injection-testing](./skills/sec-injection-testing/SKILL.md) 💉 | **visok** | uz opseg | XSS, SQLi, SSRF, upload |
| [sec-api-logic-testing](./skills/sec-api-logic-testing/SKILL.md) 🔌 | **visok** | uz opseg | API, GraphQL, BOLA, logika |
| [sec-validation-evidence](./skills/sec-validation-evidence/SKILL.md) 🧪 | nizak | bez dodira | validacija, lažni pozitiv, dokaz |
| [sec-report-writing](./skills/sec-report-writing/SKILL.md) 📝 | nikakav | — | izvještaj, CVSS, nalaz |

Svaki skill: `SKILL.md` (checklist na vrhu, tijek u prvih 150 linija) + `references/{methodology,tools,examples}.md` + opcionalne skripte.

## 🧰 Alati (samo verificirani, aktivni, s licencama)

| Alat | Licenca | Uloga |
|------|---------|-------|
| subfinder · httpx · nuclei · katana · dnsx | MIT | recon lanac |
| ffuf | MIT | fuzzing (rate-limit!) |
| gitleaks | MIT | procurjele tajne |
| zaproxy | Apache-2.0 | proxy + pasivni sken |
| semgrep | LGPL-2.1 | samo kao CLI, bez ugradnje |
| amass | ⚠️ NOASSERTION | do razjašnjenja **samo pasivno** |

## 📦 Instalacija

```bash
# cijeli paket kao skill
mkdir -p ~/.config/opencode/skills/xnet-agents-security
cp SKILL.md registry.json ~/.config/opencode/skills/xnet-agents-security/
cp -r skills ~/.config/opencode/skills/xnet-agents-security/
# pojedinačno: kopiraj samo skills/sec-injection-testing itd.
```

QA faze 7: 7/7 frontmattera ✅ · reference kompletne ✅ · skripte `bash -n` ✅ · bez tajni ✅ · JSON ✅

<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:003300,100:00FF41&height=120&section=footer" width="100%"/>

*ideje: [tbhm](https://github.com/jhaddix/tbhm) (J. Haddix) · HUNT-klase: [bugcrowd/HUNT](https://github.com/bugcrowd/HUNT) · upstream liste: [SecLists](https://github.com/danielmiessler/SecLists)*

</div>
