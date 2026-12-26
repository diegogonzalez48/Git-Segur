# Lab 2 · El repositori heretat

| Camp | Valor |
| --- | --- |
| **Objectiu** | Trobar i arreglar deu errors en un repositori que «funciona» |
| **Lliçons** | L3 a L6 |
| **Durada** | 1 h 15 min |
| **Cal** | Un sol equip, sense Internet |

L'informàtic anterior ha plegat. T'ha deixat el repositori de la web i un missatge: «ho tens tot allà, funciona perfecte».

```bash
exemples/lab2-heretat/prepara.sh       # crea ~/lab2-heretat
cd ~/lab2-heretat && git log --stat
```

!!! warning "No obris `comprova.sh`"
    És el guió que diu quants en portes. Llegir-lo és llegir les respostes.

## 1. Mira sense eines (25 min)

Omple la taula. N'hi ha **deu**. No tots són als fitxers: Git també té configuració.

| # | Què has trobat | On | Què hi podria fer algú | Gravetat |
| --- | --- | --- | --- | --- |
| 1 | | | | |

??? tip "Si t'encalles, mira aquí"
    - `git ls-files` contra `.gitignore`
    - `cat .git/config`
    - `.gitmodules`
    - `git log --format='%an <%ae>'`
    - Cada línia de `desplega/` i de `.github/`

## 2. Mira amb eines (10 min)

```bash
gitleaks git . --redact -v
zizmor --offline .github/workflows
```

Marca a la taula quins han trobat. A les proves, amb les opcions de fàbrica, **tres dels deu**: el `.env`, la clau SSH i l'acció sense fixar. Quins no podria trobar mai una eina, i per què?

## 3. Arregla-ho (30 min)

Decideix **l'ordre** abans de començar. Un avís: `git filter-repo` treu el remot de la configuració, i no és cap error.

```bash
~/Git-Segur/exemples/lab2-heretat/comprova.sh
```

??? success "Els deu errors"
    | # | Error | Arreglat |
    | --- | --- | --- |
    | 1 | `.env` seguit, tot i ser a `.gitignore` | Fora de l'índex i de la història, i contrasenya nova |
    | 2 | Clau SSH privada al repositori | Fora de la història, i **treta de `web01`** |
    | 3 | Dades d'un client en un `.sql` | Fora de la història. És una dada personal: avisa qui porta la protecció de dades |
    | 4 | Token a l'adreça del remot | SSH, i token anul·lat |
    | 5 | `credential.helper store` | Treure'l, i esborrar `~/.git-credentials` |
    | 6 | Submòdul per `http://` | HTTPS o SSH |
    | 7 | `permissions: write-all` | `{}` i només el que cal |
    | 8 | Accions a `@main` i `@v7` | Fixades amb 40 xifres |
    | 9 | `curl -k … \| sudo bash` | Fora |
    | 10 | Commits fets per `root@localhost` | Cadascú amb el seu nom, i signats |

    ```bash title="proves/solucio-lab2.sh"
    --8<-- "proves/solucio-lab2.sh"
    ```

!!! danger "Deu de deu no vol dir resolt"
    El guió mira el repositori. No pot saber si has **anul·lat** la contrasenya de la base de dades, la clau SSH i el token. Si no ho has fet, qui tingui una còpia vella encara hi pot entrar.

## Lliurament

1. La taula, amb els que ha trobat cada eina.
2. L'ordre en què ho has arreglat, i per què.
3. La llista del que s'ha de canviar **fora** del repositori.
4. Tres mesures perquè el repositori següent no acabi igual.
