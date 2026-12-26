# L4 · Qui ets

!!! abstract "En 1 minut"
    Hi ha tres preguntes diferents: qui entra al **web** (passkey), qui **puja** codi (clau SSH) i qui **ha escrit** un commit (signatura). La tercera, sense signatura, no la respon ningú: el nom d'un commit és un text que hi posa cadascú.

## Entrar al web

Qui t'agafa el compte té tots els teus repositoris. GitHub exigeix el segon factor a qui hi puja codi. Per ordre:

1. **Passkey** o clau de seguretat: no es pot escriure en una pàgina falsa.
2. Aplicació de codis.
3. SMS, només si no hi ha res més: GitHub mateix el considera poc segur.

Desa els **codis de recuperació** fora del mòbil. Sense ells i sense el mòbil, pots perdre el compte.

## Pujar codi: SSH

```bash
ssh-keygen -t ed25519 -C "nora@portatil"      # posa-hi una frase de pas
ssh-add ~/.ssh/id_ed25519                     # l'agent la recorda fins que tanques la sessió
cat ~/.ssh/id_ed25519.pub                     # aquesta, i només aquesta, va al web
ssh -T git@github.com
```

Una clau **per equip**. Si perds el portàtil, en treus una i la resta continua. La primera vegada, compara l'empremta del servidor amb la que publica (GitHub la té a la documentació; al teu `git01`, `ssh-keygen -lf`).

!!! example "Un detall que protegeix de debò"
    A les proves del lab 3, afegir una clau SSH amb un **token** dona `401`: Forgejo hi demana la contrasenya. Així, qui roba un token no es pot quedar una clau per tornar-hi després.

## Tokens: el mínim i amb data

Un token és una contrasenya per a programes. Val el que valen els seus permisos.

| | Dolent | Bo |
| --- | --- | --- |
| Abast | Tots els repositoris | Un |
| Permís | Tot | Llegir contingut |
| Caducitat | Mai | 30 o 90 dies |
| On viu | A l'adreça del remot | Al gestor de credencials del sistema |

A GitHub, tria els *fine-grained*. A Forgejo, des de la 15, també es poden limitar a repositoris concrets.

!!! danger "🔒 El token dins de l'adreça"
    `https://nora:TOKEN@servidor/web.git` funciona, i deixa el token **en text pla** a `.git/config`, a l'historial de l'intèrpret d'ordres i als registres. `credential.helper store` fa el mateix a `~/.git-credentials`. Fes servir SSH.

## Signar commits

Qualsevol pot escriure això:

```bash
git -c user.name="La direcció" -c user.email=direccio@empresa.lab \
    commit --allow-empty -m "Autoritza la compra"
git log --format='%G? %an <%ae> %s'
```

```text
N La direcció <direccio@empresa.lab> Autoritza la compra
G Nora Vila <nora@empresa.lab> Primer commit
```

`G` és una signatura bona; `N`, que no n'hi ha. Sense mirar aquesta columna, els dos commits semblen igual de legítims.

Signa amb la mateixa clau SSH:

```bash
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/id_ed25519.pub
git config --global commit.gpgsign true
```

Per comprovar-ho al teu equip, digues a Git de qui et refies:

```bash
echo "nora@empresa.lab $(cat ~/.ssh/id_ed25519.pub)" >> ~/.ssh/signants
git config --global gpg.ssh.allowedSignersFile ~/.ssh/signants
git verify-commit HEAD
```

```text
Good "git" signature for nora@empresa.lab with ED25519 key SHA256:AG+PDHbx62gtObsm…
```

Al web, afegeix la clau **una altra vegada** com a clau de signatura perquè hi surti «Verified».

| Què diu una signatura | Què no diu |
| --- | --- |
| Aquest commit l'ha fet qui té aquesta clau | Que el codi sigui bo |
| Ningú no l'ha tocat després | Que a aquesta persona no li hagin robat la clau |

## Comprova què has après

??? question "Un commit surt al web amb la foto de la directora. L'ha fet ella?"
    No necessàriament. El web posa la foto pel **correu**, i el correu l'escriu qui fa el commit. Mira si hi diu «Verified».

??? question "Per què una clau per equip i no la mateixa a tot arreu?"
    Perquè quan en perds un has de poder anul·lar només aquella, i perquè als registres es vegi des d'on s'ha entrat.

## Repte

Activa *Require signed commits* al repositori de prova i intenta pujar un commit sense signar. Després mira què passa amb els commits que fa el web mateix quan fusiones una proposta.
