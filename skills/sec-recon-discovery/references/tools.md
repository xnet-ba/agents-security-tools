# Alati — sec-recon-discovery (samo verificirani)

| Alat | Licenca | Instalacija | Provjera |
|------|---------|-------------|----------|
| subfinder | MIT | `go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest` | `subfinder -version` |
| dnsx | MIT | `go install github.com/projectdiscovery/dnsx/cmd/dnsx@latest` | `dnsx -version` |
| httpx | MIT | `go install github.com/projectdiscovery/httpx/cmd/httpx@latest` | `httpx -version` |
| katana (samo `-list`, bez dubine) | MIT | `go install github.com/projectdiscovery/katana/cmd/katana@latest` | `katana -h` |

Alati se ne instaliraju tijekom istraživanja bez izričitog odobrenja — dokumentiraj
očekivane komande u planu pa instaliraj tek u izvedbi.
