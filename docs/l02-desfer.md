# L2 · Desfer errors

!!! abstract "En 1 minut"
    Una sola pregunta decideix l'ordre: **ho he pujat?** Si no, pots reescriure el que vulguis. Si sí, no canviïs la història dels altres: afegeix un commit que ho desfaci.

## Quina ordre em toca?

| Què ha passat | Encara no ho has pujat | Ja ho has pujat |
| --- | --- | --- |
| He canviat un fitxer i me'n penedeixo | `git restore fitxer` ⚠️ | — |
| L'he preparat amb `add` | `git restore --staged fitxer` | — |
| El missatge és dolent, o hi falta un fitxer | `git commit --amend` | Un commit nou |
| El commit era un error | `git reset HEAD~1` | `git revert <commit>` |
| He fusionat el que no tocava | `git reset --merge ORIG_HEAD` | `git revert -m 1 <commit>` |
| Hi ha una **contrasenya** | [L5](l05-secrets.md) | **Anul·la-la primer**, i després [L5](l05-secrets.md) |

⚠️ `git restore fitxer` i `git reset --hard` són de les poques ordres que perden feina **sense confirmar**. No n'hi ha cap còpia enlloc.

## `reset` i `revert`

[![reset treu el commit de la branca; revert n'afegeix un que fa el contrari](assets/images/reset-i-revert.svg){ width="800" loading=lazy }](assets/images/reset-i-revert.svg)

`revert` és el camí a les branques compartides: no trenca la còpia de ningú i deixa constància. `reset` amb `push --force` obliga els altres a arreglar-ho.

!!! danger "🔒 `--force` esborra la feina dels altres"
    Si de debò has de reescriure la **teva** branca, fes `git push --force-with-lease`: s'atura si algú hi ha pujat alguna cosa que no has vist. I protegeix `main` perquè ningú no ho pugui fer ([L3](l03-equip.md)).

## «Ho he perdut tot»: el reflog

Git apunta cada lloc on ha estat la teva branca. Després d'un `reset --hard`:

```bash
git reflog
```

```text
7cb32ee HEAD@{0}: reset: moving to HEAD~1
5daa241 HEAD@{1}: revert: Revert "Fusiona port"
7cb32ee HEAD@{2}: commit (merge): Fusiona port
908745e HEAD@{3}: commit: Canvia el port
```

```bash
git switch -c rescat 5daa241
```

Un commit que ha existit es pot recuperar durant setmanes: per defecte, unes quatre si ja no hi arriba cap branca. Només al **teu** equip: el reflog no es puja.

!!! warning "La mateixa raó per la qual una clau no desapareix"
    El que et salva la feina és el que manté viva la contrasenya que has «esborrat». Git està fet per **no perdre res**.

## Prova-ho

1. Fes tres commits en un repositori de prova.
2. `git reset --hard HEAD~2`. Mira `git log`: en falten dos.
3. Recupera'ls amb el reflog.
4. Ara edita un fitxer, no el confirmis i fes `git restore .`. Intenta recuperar-lo.

El pas 4 no té solució. Per això es confirma sovint.

## Comprova què has après

??? question "Un company ha fet `git push --force` a una branca compartida i la teva feina ja no hi és. On és?"
    Al teu equip: la teva branca local encara la té, i si no, el teu reflog. Torna-la a pujar en una branca nova i parleu-ne.

??? question "Per què `revert` d'una fusió necessita `-m 1`?"
    Perquè un commit de fusió té dos pares i Git ha de saber quin era el camí principal. `-m 1` vol dir «torna a com era `main`».
