# Git segur

**🌐 Web: <https://diegogonzalez48.github.io/Git-Segur/>**

Git des de zero, en equip i amb servidor propi, des de la ciberseguretat: secrets a la història, commits signats, automatització que no es pot girar en contra i Forgejo. Amb GitHub com a pràctica principal i GitLab a la comparativa. CFGS ASIX, perfil professional en ciberseguretat (material de suport per a 0374, 0376, 0378, C037, C038 i 0379).

| Part | Contingut |
| --- | --- |
| [Teoria T1–T6](docs/teoria/index.md) | Què és i què pot sortir malament, sense instal·lar res i per a dos nivells |
| [L0–L2](docs/l00-que-es.md) | Git: commits, branques, conflictes i desfer errors |
| [L3–L5](docs/l03-equip.md) | Propostes i revisió, identitat i secrets |
| [L6–L8](docs/l06-automatitzar.md) | Workflows segurs, Forgejo i comparativa amb GitHub i GitLab |
| [Labs 1–4](docs/labs/lab1-clau.md) | La clau filtrada, el repositori heretat, perdre i recuperar el servidor, i la injecció en un workflow |

## Els guions

| Carpeta | Què fa |
| --- | --- |
| `exemples/eines` | gitleaks amb l'empremta fixada, i el ganxo que atura secrets |
| `exemples/lab1-clau`, `exemples/lab2-heretat` | Creen repositoris **amb errors a propòsit** i comproven si s'han arreglat. Els secrets s'inventen cada vegada |
| `exemples/lab3-forgejo` | Instal·la Forgejo tancat, crea comptes, copia i restaura |
| `exemples/lab4-flux` | Un workflow vulnerable, un de segur, un simulador i un runner |

`vulnerable.yml` està **mal fet a propòsit**: no el facis servir de model.

## Proves

```bash
proves/prova.sh                       # labs 1, 2 i 4 (simulador), sense root
sudo proves/prova-forgejo.sh --sí     # labs 3 i 4 de debò, en un Ubuntu 26.04 d'un sol ús
```

**Provat el 26/12/2026** a GitHub amb Ubuntu 26.04: les solucions dels labs 1 i 2, el ganxo, les signatures, la instal·lació de Forgejo 15.0.15, permisos, branca protegida, aprovacions, còpia, pèrdua i restauració, i la injecció en un runner real.

**No provat:** `git01` i `runner01` en dues màquines separades amb tallafocs, el Proxmox de l'aula, Windows amb WSL, els passos fets al web de GitHub i de GitLab, i els laboratoris amb alumnat.

## Web i manteniment

Es genera amb [Zensical](https://zensical.org/) i es publica a GitHub Pages amb cada `push` a `main` (Settings → Pages → Source: GitHub Actions).

| Component | Versió | On es canvia |
| --- | --- | --- |
| Forgejo | 15.0.15 LTS | `exemples/lab3-forgejo/installa.sh`: versió i empremta, **a mà** |
| Forgejo Runner | 13.3.0 | `exemples/lab4-flux/runner.sh`: versió i empremta, **a mà** |
| gitleaks | 8.30.1 | `exemples/eines/installa-gitleaks.sh`, **a mà** |
| zizmor | 1.33.1 | `exemples.yml`, `auditoria.yml` i la portada, **a mà** |
| Zensical | 0.1.8 (beta, MIT) | Dependabot |

- `exemples.yml`: totes les proves, quan canvien els guions i l'1 de cada mes. `auditoria.yml`: `pip-audit`, ShellCheck, zizmor i enllaços. Dependabot, cada dilluns.
- **Forgejo té pedaços de seguretat sovint.** Subscriu-te als avisos: Dependabot no els vigila.

Els dibuixos són a `docs/assets/images/` i es generen amb `python3 eines/dibuixos/genera.py` (només biblioteca estàndard). No es retoquen a mà.

Contingut: [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.ca).
