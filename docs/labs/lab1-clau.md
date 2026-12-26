# Lab 1 · La clau filtrada

| Camp | Valor |
| --- | --- |
| **Objectiu** | Treure un token de tot arreu, i saber on no arribes |
| **Lliçons** | L1, L2 i L5 |
| **Durada** | 1 h 15 min |
| **Cal** | Un sol equip, sense Internet |

La Nora va pujar un token el 2 de novembre. El 5 se'n va adonar i el va esborrar. En Pau ja s'havia baixat el repositori.

```bash
exemples/lab1-clau/prepara.sh          # crea ~/lab1-clau
cd ~/lab1-clau && ls
```

`servidor.git` fa de GitHub; `nora` i `pau` són els seus equips. El token s'inventa cada vegada i no obre res.

## 1. Prediu

Escriu-ho abans de tocar res: després de l'últim commit de la Nora, a quants llocs és encara el token?

## 2. Busca'l

```bash
cd nora
cat config.env                         # ja no hi és
gitleaks dir . --redact                # la carpeta
gitleaks git . --redact -v             # la història
```

Anota els commits, els fitxers i **les branques**. N'hi ha un en un lloc que la Nora ni recorda.

```bash
~/Git-Segur/exemples/lab1-clau/comprova.sh
```

```text
Repositori     Commits que el citen   Objectes que el contenen
nora           3                      2
servidor.git   3                      2
pau            3                      2
ENCARA HI ÉS.
```

## 3. El primer pas

Quin és? Escriu-lo amb l'hora. **Si has escrit una ordre de Git, torna a la [L5](../l05-secrets.md#ja-lhe-pujada).**

## 4. Neteja la còpia de la Nora

Escriu les regles **fora** del repositori: aquest fitxer porta el token.

```bash
printf '%s==>***TRET***\n' "$(cat ../.token)" > /tmp/regles.txt
git log --oneline --all > /tmp/abans.txt
git filter-repo --sensitive-data-removal --no-fetch --replace-text /tmp/regles.txt --force
git log --oneline --all | diff /tmp/abans.txt -
```

Quins números de commit han canviat, i quin no? Per què?

## 5. Puja-ho i torna a mirar

```bash
git -C ../servidor.git rev-parse main          # apunta aquest número
git push --force --mirror origin
~/Git-Segur/exemples/lab1-clau/comprova.sh
```

```text
Repositori     Commits que el citen   Objectes que el contenen
nora           0                      0
servidor.git   0                      2
pau            3                      2
ENCARA HI ÉS.
```

El servidor ja no té cap branca amb el token, però conserva els objectes. Amb el número que has apuntat:

```bash
git -C ../servidor.git show NUMERO~2:config.env
```

**Surt el token.** A GitHub passa el mateix amb l'adreça del commit, i allà la neteja no la pots fer tu.

## 6. En Pau, sense saber-ho

Fes una còpia per poder tornar enrere, i deixa que en Pau treballi com sempre:

```bash
cp -r ~/lab1-clau /tmp/abans-de-pau
cd ~/lab1-clau/pau
git pull --no-rebase --ff --no-edit && git push
~/Git-Segur/exemples/lab1-clau/comprova.sh
```

El token torna a ser a la branca `main` del servidor. En Pau no ha fet res malament: ningú no l'havia avisat.

```bash
cd ~ && rm -rf ~/lab1-clau && mv /tmp/abans-de-pau ~/lab1-clau
```

## 7. Acaba-ho bé

En aquest ordre: purga el servidor i, **després**, que en Pau torni a clonar.

```bash
cd ~/lab1-clau
git -C servidor.git reflog expire --expire=now --all
git -C servidor.git gc --prune=now
rm -rf pau && git clone "file://$PWD/servidor.git" pau
~/Git-Segur/exemples/lab1-clau/comprova.sh        # NET
rm /tmp/regles.txt
```

??? example "La solució, en un guió"
    ```bash title="proves/solucio-lab1.sh"
    --8<-- "proves/solucio-lab1.sh"
    ```

## 8. Que no torni a passar

Instal·la el ganxo de la [L5](../l05-secrets.md#el-ganxo) a `nora`, intenta confirmar el token i, després, salta-te'l amb `--no-verify`. Què més caldria?

## Lliurament

1. La predicció i on era de debò.
2. Una **cronologia** de l'incident, amb el pas 3 al seu lloc.
3. Un missatge de cinc línies per a en Pau: què ha passat, què ha de fer i què **no** ha de fer.
4. La clau ja està anul·lada. Valia la pena reescriure la història? Defensa un sí o un no.
