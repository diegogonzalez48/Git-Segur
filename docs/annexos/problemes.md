# B · Resolució de problemes

## Git

| Símptoma | Causa i solució |
| --- | --- |
| `Permission denied (publickey)` | La clau no és al web, o SSH n'ofereix una altra. `ssh -vT git@servidor` ensenya quina prova |
| `rejected … (fetch first)` | Algú ha pujat abans. `git pull`, i no `--force` |
| `Not possible to fast-forward` | Les històries s'han separat. Mira-les amb `git log --graph --all` i decideix: `git pull --rebase` si els commits són només teus |
| `refusing to merge unrelated histories` | Són dos projectes diferents, o algú ha reescrit la història. **Pregunta** abans de forçar-ho |
| `detected dubious ownership` | La carpeta és d'un altre usuari. Canvia'n el propietari en lloc d'afegir excepcions |
| El fitxer continua pujant tot i ser a `.gitignore` | Ja se seguia: `git rm --cached fitxer` |
| Tot el fitxer surt com a canviat | Finals de línia de Windows. Posa `* text=auto eol=lf` a `.gitattributes` |

## Signatures

| Símptoma | Causa |
| --- | --- |
| `gpg.ssh.allowedSignersFile needs to be configured` | Falta dir de qui et refies ([L4](../l04-identitat.md#signar-commits)) |
| Al web surt «Unverified» | La clau no hi és com a clau de **signatura**, o el correu del commit no és el del compte |

## gitleaks i zizmor

| Símptoma | Causa |
| --- | --- |
| `unknown command "git"` | Tens el gitleaks 8.16 dels repositoris d'Ubuntu. Fes servir `installa-gitleaks.sh` |
| `no inputs collected` | zizmor s'ha d'executar on hi ha `.github/workflows`, o rebre'n la ruta |
| Un avís és fals | Una excepció **concreta** a `.gitleaksignore`, amb l'empremta i el motiu. Mai una carpeta sencera |

## Forgejo

| Símptoma | Causa i solució |
| --- | --- |
| No arrenca | `journalctl -u forgejo -n 50`. Sovint, permisos a `/etc/forgejo/app.ini` (ha de ser `root:git`, 640) |
| El web va i `git clone` per SSH no | Falta obrir el port **2222**, o escriure'l: `ssh://git@git01.empresa.lab:2222/nora/web.git` |
| `401` en afegir una clau per l'API | Volgut: cal la contrasenya, no un token |
| `git clone` per HTTPS diu que el certificat no és de confiança | Afegeix la CA al sistema, o fes servir SSH. **No** posis `http.sslVerify false` |
| Una feina queda esperant | Cap runner té l'etiqueta de `runs-on`, o és d'un altre repositori |
| Una feina no apareix | Les accions són apagades al servidor o al repositori |
| Després de restaurar, SSH avisa que el servidor ha canviat | La còpia no portava `/var/lib/forgejo` sencer. No ho acceptis: revisa-la |
