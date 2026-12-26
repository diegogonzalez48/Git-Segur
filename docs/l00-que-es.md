# L0 · Què és Git

!!! abstract "En 1 minut"
    **Git** és un programa que guarda la història d'una carpeta. **GitHub**, **GitLab** i **Forgejo** són llocs on es comparteix aquesta història. Pots fer servir Git tota la vida sense cap dels tres.

## Dues coses que es confonen

| | Git | GitHub, GitLab, Forgejo |
| --- | --- | --- |
| **Què és** | Un programa al teu equip | Un servidor amb web |
| **Què fa** | Guarda versions, branques i diferències | Comptes, permisos, revisions i automatització |
| **Sense Internet** | Funciona | No |
| **Si desapareix** | — | Continues tenint tota la història al teu equip |

Cada còpia (*clone*) porta **tota** la història. És una virtut quan crema el servidor i un problema quan hi ha una contrasenya: cada company en té un exemplar.

## Les quatre estacions

```text
 carpeta  ──git add──►  preparat  ──git commit──►  història local  ──git push──►  servidor
 (hi treballes)         (tria què hi va)           (ja és per sempre)              (ho veu tothom)
```

- **Commit**: una foto de tota la carpeta, amb autor, data i missatge.
- **Branca**: una etiqueta que apunta a un commit i avança amb tu.
- **Etiqueta (*tag*)**: una marca que, en principi, no es mou. «En principi» serà important a la [L6](l06-automatitzar.md).

## El número és el contingut

Cada cosa que Git desa rep un número calculat **a partir del que conté**. Ho pots fer a mà:

```bash
printf 'hola\n' | git hash-object --stdin
printf 'blob 5\0hola\n' | sha1sum
printf 'Hola\n' | git hash-object --stdin
```

```text
5c1b14949828006ed75a3e8858957f86a2f7e2eb
5c1b14949828006ed75a3e8858957f86a2f7e2eb  -
a19abfea0f29b668c91c58c834b8965e6c37804f
```

Les dues primeres coincideixen: el número és el resum SHA-1 del contingut. Una majúscula el canvia tot. I com que cada commit inclou el número de l'anterior, **no es pot canviar un commit antic sense canviar tots els que venen darrere**.

!!! warning "Integritat no és autoria"
    El número diu que el contingut **no ha canviat**. No diu **qui** l'ha escrit: el nom i el correu els posa cadascú. Això ho arregla la signatura, a la [L4](l04-identitat.md).

## Git 3.0

La 2.98 va sortir el 21/12/2026 i només falta la 2.99 abans de la 3.0. Encara no hi ha data. Els canvis que notaràs en crear repositoris **nous**:

| | Fins ara | A la 3.0 |
| --- | --- | --- |
| Branca inicial | `master` | `main` |
| Resum | SHA-1 | SHA-256 |
| Com es desen les branques | Un fitxer per branca | *reftable* |

Els repositoris que ja tens continuen igual. Abans de crear-ne amb SHA-256, comprova que el servidor on els pujaràs ho admet.

## Prova-ho

```bash
git config --global user.name  "El teu nom"
git config --global user.email "tu@empresa.lab"
git config --global init.defaultBranch main
git config --global pull.ff only          # si les històries s'han separat, atura't i avisa'm
mkdir prova && cd prova && git init
echo "# Notes" > README.md
git add README.md && git commit -m "Primera nota"
git log
```

!!! tip "🔒 El teu correu serà públic"
    Si puges un repositori públic, el correu de cada commit el llegirà tothom, també els robots. GitHub ofereix una adreça `@users.noreply.github.com`: fes-la servir. Forgejo també pot amagar el correu.

## Comprova què has après

??? question "Si GitHub cau una hora, pots continuar treballant?"
    Sí. Commits, branques i història són al teu equip. No podràs pujar ni revisar propostes.

??? question "Un company diu que Git és una còpia de seguretat. Té raó?"
    A mitges. Cada clon porta la història, però només del que s'ha **confirmat i pujat**. No hi ha les incidències, ni els permisos, ni els secrets del servidor, i algú amb permís pot esborrar branques. Mira [Còpies segures](https://diegogonzalez48.github.io/Copies-Segures/).
