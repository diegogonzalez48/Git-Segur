# L1 · Commits, branques i conflictes

!!! abstract "En 1 minut"
    El dia a dia són sis ordres: `status`, `diff`, `add`, `commit`, `pull` i `push`. Fes commits petits, mira què hi va **abans** de confirmar, i treballa en una branca. Un conflicte no és un error: és Git que et demana que triïs.

## El cicle de cada dia

```bash
git switch -c arregla-port        # una branca per a cada feina
# … edites …
git status                        # què ha canviat
git diff                          # quines línies
git add app.conf                  # tria fitxers concrets
git diff --staged                 # el que hi anirà de debò
git commit -m "Passa el servei al port 8443"
git push -u origin arregla-port
```

!!! danger "🔒 L'ordre que filtra secrets: `git add .`"
    Afegeix **tot** el que hi ha a la carpeta: el `.env`, la clau que hi vas deixar un moment, el bolcat de proves. Afegeix pel nom, o fes `git add -p` i decideix tros a tros. I mira **sempre** `git diff --staged`.

## Un bon commit

| Malament | Bé |
| --- | --- |
| `canvis` | `Tanca el port 23 al tallafocs` |
| `ara si` | `Corregeix la ruta de la còpia nocturna` |
| Vint fitxers de cinc temes | Un tema per commit |

El dia que el servidor falli, algú llegirà aquests missatges per saber què va canviar. Sovint, tu.

## El que Git no ha de veure

Un `.gitignore` des del primer dia:

```text title=".gitignore"
.env
*.key
*.pem
id_*
*.sql
*.dump
```

!!! warning "`.gitignore` no treu res"
    Només evita que s'afegeixin fitxers **nous**. Si `.env` ja se segueix, continuarà pujant. Cal `git rm --cached .env`, i encara quedarà a la història ([L5](l05-secrets.md)).

## Un conflicte, sencer

La Nora i en Pau canvien la **mateixa línia**. En fusionar:

```bash
git switch main
git merge port
```

```text
Auto-merging app.conf
CONFLICT (content): Merge conflict in app.conf
Automatic merge failed; fix conflicts and then commit the result.
```

```text title="app.conf"
<<<<<<< HEAD
PORT=9000
=======
PORT=8443
>>>>>>> port
HOST=web01
```

A dalt, el que hi havia a la teva branca. A baix, el que arriba. Deixa-hi **el que ha de quedar**, sense les marques:

```bash
git add app.conf
git commit
git log --oneline --graph
```

```text
*   7cb32ee Fusiona port
|\
| * 2193df5 Passa a HTTPS
* | 908745e Canvia el port
|/
* 9b722f2 Configuració inicial
```

Si t'has embolicat, `git merge --abort` et torna on eres.

!!! warning "Resoldre no és «triar la meva»"
    Aquí cap de les dues opcions és segur que sigui la bona: pregunta. Triar sense mirar esborra la feina d'algú, i de vegades és un pedaç de seguretat.

## `pull` sense sorpreses

`git pull` baixa i fusiona. Amb `pull.ff only`, si la teva història i la del servidor s'han separat, **s'atura** en lloc de barrejar-les. Molesta de tant en tant, i al [lab 1](labs/lab1-clau.md) veuràs un cas en què barrejar-les torna a pujar un secret.

## Errors típics

| Símptoma | Causa |
| --- | --- |
| `rejected … (fetch first)` | Algú ha pujat abans. Fes `git pull` i torna-hi. **No** facis `--force` |
| `detached HEAD` | Estàs mirant un commit antic. `git switch main` per tornar |
| `Not possible to fast-forward` | Les històries s'han separat. Mira-ho amb `git log --oneline --graph --all` |

## Comprova què has après

??? question "Per què `git diff` de vegades no ensenya res si has canviat un fitxer?"
    Perquè ja l'has preparat amb `git add`. `git diff` compara la carpeta amb el que és preparat. Per veure el que és preparat, `git diff --staged`.

??? question "Tens dos canvis al mateix fitxer: un de bo i una prova. Com en confirmes només un?"
    `git add -p fitxer`: et pregunta per cada tros.

## Repte

Provoca el conflicte d'aquesta lliçó, resol-lo malament a propòsit (deixa-hi una marca `=======`) i confirma'l. T'ha avisat, Git? Prova després `git diff --check HEAD~1`.
