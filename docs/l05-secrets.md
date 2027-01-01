# L5 · Secrets

!!! abstract "En 1 minut"
    Una clau pujada és una clau **perduda**. L'ordre correcte és: anul·lar, mirar si algú l'ha fet servir, crear-ne una de nova, i només llavors decidir si cal netejar l'historial. Abans de tot això, val més aturar-la al teu equip.

## Quant passa

GitGuardian, una empresa que ven detecció de secrets, en va comptar uns **29 milions** de nous als commits públics de GitHub durant el 2025. Dels que va confirmar vàlids el 2022, un **64 %** encara funcionaven el gener de 2026. És a dir: molta gent se n'adona, i poca anul·la la clau.

## Tres barreres

[![El ganxo, la protecció en pujar i l'escaneig, i què fer si el secret ha passat](assets/images/tres-barreres.svg){ width="800" loading=lazy }](assets/images/tres-barreres.svg)

| On | Eina | Què atura | Com es salta |
| --- | --- | --- | --- |
| Abans del commit | gitleaks, com a ganxo | El que té forma de secret | `--no-verify` |
| En pujar | *Push protection* de GitHub | Formats coneguts de proveïdors | Hi ha un botó per saltar-la |
| Després | *Secret scanning*, gitleaks al CI | Res: **avisa** | — |

### El ganxo

```bash
cp exemples/eines/pre-commit .git/hooks/ && chmod +x .git/hooks/pre-commit
```

```bash title="exemples/eines/pre-commit"
--8<-- "exemples/eines/pre-commit"
```

```text
INF 0 commits scanned.
INF scanned ~47 bytes (47 bytes) in 115ms
WRN leaks found: 1
```

El commit no es fa. Els ganxos **no es pugen**: cada persona se l'ha d'instal·lar, i per això també cal la comprovació al servidor.

!!! warning "Cap eina els troba tots"
    gitleaks reconeix formats (`ghp_…`, claus privades) i cadenes que semblen aleatòries. `Password: estiu2026` no ho sembla. Al [lab 2](labs/lab2-heretat.md), les dues eines del curs, amb les opcions de fàbrica, troben **3 dels 10** errors.

I s'equivoquen també per l'altra banda. Prova-ho amb aquest mateix repositori:

```bash
gitleaks dir . --redact -v
```

Surten **dos avisos i cap secret**: un valor inventat a `simula.py` i una línia del menú del web. Mira'ls un per un abans de dir que són falsos: el dia que n'hi hagi un de bo, s'assemblarà a aquests.

### A GitHub

Als repositoris públics, *Secret scanning* i *Push protection* són gratuïts: comprova que siguin actius a *Settings → Advanced Security*. En els privats, són de pagament i només per a organitzacions.

## On han d'anar, doncs

| Cas | On |
| --- | --- |
| Un guió al teu equip | Un fitxer `.env` ignorat, i un `.env.exemple` **sense valors** al repositori |
| Un workflow | Els secrets del repositori o de l'entorn |
| Un núvol, des d'un workflow | Cap: OIDC, credencials que duren minuts |
| Ansible, Docker, OpenTofu | [Vault](https://diegogonzalez48.github.io/Ansible-Segur/), [secrets de Compose](https://diegogonzalez48.github.io/Docker-CE-Segur/), [valors efímers](https://diegogonzalez48.github.io/OpenTofu-IaC-segura/) |

## Ja l'he pujada

!!! danger "🔒 Per aquest ordre"
    1. **Anul·la la clau.** Ara. Abans d'esborrar res.
    2. **Mira els registres** del servei: l'ha fet servir algú des que la vas pujar?
    3. **Crea'n una de nova** i posa-la on toca.
    4. **Avisa.** Amagar-ho és pitjor que haver-ho fet.
    5. **Decideix** si cal netejar l'historial.

Si la clau ja no obre res, normalment **no cal** reescriure la història: GitHub ho recomana així. Reescriure és per al que no es pot anul·lar: dades personals, documents, una clau que no depèn de tu.

### Reescriure, i el que no arregla

```bash
git filter-repo --sensitive-data-removal --replace-text regles.txt
git push --force --mirror origin
```

| Queda net | No queda net |
| --- | --- |
| La teva còpia | Les còpies dels companys |
| Les branques i etiquetes del servidor | Els *forks* |
| | Els commits vells al servidor, si saps el número, fins que es purguen |
| | Les referències de propostes ja obertes, a GitHub |

I té un preu: canvien els números de tots els commits posteriors, es perden les **signatures** i cal treure un moment la protecció contra `--force`. Al [lab 1](labs/lab1-clau.md) ho fas sencer.

## Comprova què has après

??? question "El repositori és privat. Puc deixar-hi la contrasenya?"
    No. La tindrà cada persona que el cloni, cada portàtil, cada còpia de seguretat i cada workflow. I els repositoris privats de vegades es fan públics.

??? question "L'he pujada i l'he tret al cap d'un minut. Encara compta?"
    Sí. Hi ha robots que llegeixen els commits públics contínuament. Tracta-la com a robada.

??? question "Per què `filter-repo` no el fas servir abans d'anul·lar la clau?"
    Perquè triga, pot sortir malament i no arriba a totes les còpies. Mentrestant, la clau continuaria oberta.
