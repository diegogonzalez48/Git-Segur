# Git segur

Has pujat una contrasenya per error. L'esborres, fas un altre commit i respires. **Continua allà.** CFGS ASIX, perfil professional en ciberseguretat. Curs 2026-27.

!!! abstract "En 1 minut"
    Els guions, la configuració dels servidors i les webs d'una empresa viuen a Git. Qui hi entra, entra a tot. En aquest curs aprens Git des de zero, el fas servir en equip a GitHub, muntes un servidor propi amb Forgejo i ataques
    les teves pròpies automatitzacions **abans que ho faci algú altre**.

## La sorpresa del curs

Al [lab 1](labs/lab1-clau.md), la Nora puja un token, se n'adona i l'esborra. A les proves, això és el que veia un cercador de secrets:

| On mira | Secrets trobats |
| --- | --- |
| La carpeta, després d'esborrar-lo | **0** |
| L'historial del mateix repositori | **3 avisos** |
| El servidor, després de **reescriure** l'historial i pujar-lo | Cap branca el cita, però **encara es pot llegir** si saps el número del commit |

I un company que fa `pull` i `push` des d'una còpia vella **el torna a pujar**. Per això el primer pas no és esborrar: és **anul·lar la clau**.

## Primer, entendre-ho

Si no ets d'informàtica, o vols les idees abans que les ordres, comença per la [**Teoria**](teoria/index.md): sis pàgines que es llegeixen soles, amb exemples de cada dia i el detall tècnic en desplegables. Unes 3 hores.

## Ruta d'aprenentatge

| Bloc | Lliçó | Aprendràs a… | Temps |
| --- | --- | --- | --- |
| 1 · Git | [L0 · Què és Git](l00-que-es.md) | Distingir Git, GitHub, GitLab i Forgejo | 45 min |
| | [L1 · Commits, branques i conflictes](l01-commits.md) | Treballar cada dia sense por | 90 min |
| | [L2 · Desfer errors](l02-desfer.md) | Triar l'ordre que no fa mal a ningú | 60 min |
| 2 · En equip | [L3 · Propostes i revisió](l03-equip.md) | Que cap canvi important el faci una sola persona | 60 min |
| | [L4 · Qui ets](l04-identitat.md) | SSH, passkeys, tokens i commits signats | 75 min |
| | [L5 · Secrets](l05-secrets.md) | Que no hi arribin, i què fer si hi arriben | 60 min |
| 3 · Màquines | [L6 · Automatitzar sense obrir la porta](l06-automatitzar.md) | Escriure workflows que no es poden girar contra tu | 75 min |
| | [L7 · Un servidor propi](l07-forgejo.md) | Instal·lar, tancar i mantenir Forgejo | 90 min |
| | [L8 · GitHub, GitLab o Forgejo](l08-comparativa.md) | Triar amb dades, no per costum | 45 min |
| 4 · Laboratoris | [Lab 1 · La clau filtrada](labs/lab1-clau.md) | Fer net de veritat, i saber quan no n'hi ha prou | 75 min |
| | [Lab 2 · El repositori heretat](labs/lab2-heretat.md) | Trobar deu errors en un repositori que «funciona» | 75 min |
| | [Lab 3 · git01, i si crema](labs/lab3-forgejo.md) | Muntar el servidor, perdre'l i recuperar-lo | 90 min |
| | [Lab 4 · El títol que executa ordres](labs/lab4-flux.md) | Atacar i arreglar una automatització | 75 min |

Unes **15 hores**, a banda de la teoria. Curs curt, de 6 hores: L0, L1, L4, L5 i lab 1.

## Què necessites

| Màquina | Sistema | Memòria | Adreça | Per a |
| --- | --- | --- | --- | --- |
| El teu equip | Ubuntu 26.04, o Windows amb WSL | — | — | L0–L6, labs 1 i 2, i el simulador del lab 4 |
| `git01` | Ubuntu Server 26.04 | 1 GB | 10.10.10.70 | L7 i lab 3 |
| `runner01` | Ubuntu Server 26.04 | 2 GB | 10.10.10.71 | La segona part del lab 4 |

```bash
sudo apt install git git-filter-repo python3-yaml openssh-client pipx
git clone https://github.com/diegogonzalez48/Git-Segur.git && cd Git-Segur
sudo exemples/eines/installa-gitleaks.sh        # versió i empremta fixades
pipx install zizmor==1.33.1
```

!!! tip "No cal cap compte per començar"
    Els labs 1 i 2 i el simulador funcionen **sense Internet i sense GitHub**. El compte només cal per a la L3 i la L4.

## Versió de referència (desembre de 2026)

| Component | Versió | Suport |
| --- | --- | --- |
| Git | 2.53, el d'Ubuntu 26.04 | Pedaços d'Ubuntu. La 3.0 s'acosta: [què canviarà](l00-que-es.md#git-30) |
| **Forgejo** | **15.0.15 LTS** (23/12/2026) | Fins al 15/7/2027. **No en facis servir cap d'anterior**: [per què](l07-forgejo.md#el-cas-del-desembre-de-2026) |
| Forgejo Runner | 13.3.0 | Només les últimes |
| gitleaks | 8.30.1 | Estable, sense funcions noves. El seu autor continua a Betterleaks |
| zizmor | 1.33.1 | Només l'última |

!!! note "Llicència i autoria"
    Material docent de Diego González (curs 2026-27), amb llicència [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.ca). Les marques són dels seus propietaris; aquest curs no hi té cap relació.
