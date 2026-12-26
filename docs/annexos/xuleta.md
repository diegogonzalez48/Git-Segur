# A · Full de referència

## Cada dia

| Vull… | Ordre |
| --- | --- |
| Saber on soc | `git status` |
| Veure què he canviat | `git diff`, i `git diff --staged` abans de confirmar |
| Començar una feina | `git switch -c nom` |
| Triar tros a tros | `git add -p` |
| Confirmar | `git commit -m "Què i per què"` |
| Pujar per primer cop | `git push -u origin nom` |
| Posar-me al dia | `git pull` |
| Veure el dibuix | `git log --oneline --graph --all` |

## Desfer

| Vull… | Ordre |
| --- | --- |
| Treure un fitxer del que és preparat | `git restore --staged fitxer` |
| Llençar canvis sense confirmar ⚠️ | `git restore fitxer` |
| Arreglar l'últim commit, sense pujar | `git commit --amend` |
| Desfer un commit ja pujat | `git revert commit` |
| Abandonar una fusió | `git merge --abort` |
| Recuperar el que he perdut | `git reflog`, i `git switch -c rescat commit` |

## Buscar

| Vull… | Ordre |
| --- | --- |
| Qui va canviar aquesta línia | `git blame fitxer` |
| Quan va aparèixer un text | `git log --all -S 'text'` |
| Quin commit ho va espatllar | `git bisect start`, `bad`, `good commit` |
| Un fitxer tal com era | `git show commit:fitxer` |

## Seguretat

| Vull… | Ordre |
| --- | --- |
| Buscar secrets a la història | `gitleaks git . --redact -v` |
| Buscar-ne a la carpeta | `gitleaks dir . --redact` |
| Revisar workflows | `zizmor --offline .github/workflows` |
| Signar amb SSH | `git config --global gpg.format ssh` i `user.signingkey` |
| Veure signatures | `git log --format='%h %G? %an %s'` |
| Trobar el commit d'una etiqueta | `git ls-remote https://github.com/algú/eina 'v2^{}' v2` |
| Endur-m'ho tot | `git clone --mirror adreça` |

`%G?`: `G` bona, `B` dolenta, `U` bona però de validesa desconeguda, `E` no es pot comprovar, `N` sense signatura.

!!! tip "El commit d'una etiqueta"
    Si surten dues línies, la bona és la que acaba en `^{}`: l'altra és l'objecte de l'etiqueta, no el commit.

## Forgejo

| Vull… | Ordre |
| --- | --- |
| Estat i registres | `systemctl status forgejo`, `journalctl -u forgejo -f` |
| Crear un compte | `sudo ./usuari.sh nom correu` |
| Còpia | `sudo forgejo-copia` |
| Versió | `forgejo --version` |
| Revisió interna | `sudo -u git forgejo --config /etc/forgejo/app.ini doctor check` |

## Configuració recomanada

```bash
git config --global init.defaultBranch main
git config --global pull.ff only
git config --global push.autoSetupRemote true
git config --global commit.gpgsign true          # amb la clau de la L4
git config --global transfer.fsckObjects true    # comprova el que baixes
```
